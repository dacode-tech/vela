# P-LIVE-050 Phase 5b — .vlmeta consumer test rule.
#
# Three-step test:
#   (a) Compile `lib_src` with --emit-meta-dir to produce a .vlmeta sidecar.
#   (b) Compile `main_src` with --dep-meta <sidecar> to produce main.ll.
#   (c) Grep main.ll for `expect_ir` (must match) and `forbid_ir` (must NOT match).
#
# Establishes that .vlmeta entries propagate cross-file typed signatures.
#
# EM2 addition: `expect_main_fail = True` + `expect_main_stderr = "..."` flips
# step (b)/(c) into a negative assertion -- main must be REJECTED and its
# stderr must contain the substring. That is the only way to test a
# cross-module diagnostic that depends on a type detail carried by the
# sidecar (a slice's mutability), because the sidecar has to exist before
# main is compiled and no other rule sequences those two steps.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_dep_meta_test_impl(ctx):
    compiler = ctx.file.compiler
    lib_src = ctx.file.lib_src
    main_src = ctx.file.main_src
    expect_ir = ctx.attr.expect_ir
    forbid_ir = ctx.attr.forbid_ir

    script = ctx.actions.declare_file(ctx.attr.name + "_dep_meta.sh")

    # Compute mangled basename used by make_meta_path: path/to/foo.vl -> path_to_foo.vlmeta
    lib_short = lib_src.short_path
    lib_meta = lib_short.replace("/", "_")
    if lib_meta.endswith(".vl"):
        lib_meta = lib_meta[:-3] + ".vlmeta"

    # Write expect/forbid patterns to sidecar files to avoid shell-quoting fragility
    # (the patterns may legitimately contain double-quotes for LLVM identifier escaping).
    expect_file = ctx.actions.declare_file(ctx.attr.name + "_expect.txt")
    forbid_file = ctx.actions.declare_file(ctx.attr.name + "_forbid.txt")
    ctx.actions.write(expect_file, expect_ir)
    ctx.actions.write(forbid_file, forbid_ir)

    if ctx.attr.expect_main_fail:
        if not ctx.attr.expect_main_stderr:
            fail("vela_dep_meta_test: expect_main_fail=True requires expect_main_stderr")
        stderr_file = ctx.actions.declare_file(ctx.attr.name + "_main_stderr_pat.txt")
        ctx.actions.write(stderr_file, ctx.attr.expect_main_stderr)
        neg = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
LIB="{lib}"
MAIN="{main}"
EXPECT_STDERR="$(cat {stderr_file})"
WORK="${{TEST_TMPDIR:-./_dep_meta_work}}"
mkdir -p "$WORK"

$_VELA_TMOUT "$VELAC2" "$LIB" --emit-meta-dir "$WORK" -o "$WORK/lib.ll" \\
    > "$WORK/lib_stdout.log" 2> "$WORK/lib_stderr.log" || {{
    echo "FAIL: lib compile exited non-zero" >&2
    cat "$WORK/lib_stderr.log" >&2
    exit 1
}}
META="$WORK/{lib_meta}"
if [ ! -f "$META" ]; then
    echo "FAIL: expected sidecar not produced: $META" >&2
    ls -la "$WORK" >&2
    exit 1
fi

set +e
$_VELA_TMOUT "$VELAC2" "$MAIN" --dep-meta "$META" -o "$WORK/main.ll" \\
    > "$WORK/main_stdout.log" 2> "$WORK/main_stderr.log"
RC=$?
set -e
if [ "$RC" = "0" ]; then
    echo "FAIL: main compile succeeded but was expected to be rejected" >&2
    echo "--- sidecar ---" >&2
    cat "$META" >&2
    exit 1
fi
if ! grep -F -- "$EXPECT_STDERR" "$WORK/main_stderr.log" >/dev/null 2>&1; then
    echo "FAIL: main rejected (rc=$RC) but stderr lacks: $EXPECT_STDERR" >&2
    cat "$WORK/main_stderr.log" >&2
    exit 1
fi
echo "PASS: --dep-meta cross-module rejection for {name}"
exit 0
""".format(
            tmout_resolve = TEST_TIMEOUT_RESOLVE,
            compiler = compiler.short_path,
            lib = lib_src.short_path,
            main = main_src.short_path,
            lib_meta = lib_meta,
            stderr_file = stderr_file.short_path,
            name = ctx.attr.name,
        )
        ctx.actions.write(script, neg, is_executable = True)
        runfiles = ctx.runfiles(files = [compiler, lib_src, main_src, stderr_file])
        return [DefaultInfo(executable = script, runfiles = runfiles)]

    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
LIB="{lib}"
MAIN="{main}"
EXPECT_IR="$(cat {expect_file})"
FORBID_IR="$(cat {forbid_file})"
WORK="${{TEST_TMPDIR:-./_dep_meta_work}}"
mkdir -p "$WORK"

# Step (a): produce lib.vlmeta sidecar.
$_VELA_TMOUT "$VELAC2" "$LIB" --emit-meta-dir "$WORK" -o "$WORK/lib.ll" \\
    > "$WORK/lib_stdout.log" 2> "$WORK/lib_stderr.log" || {{
    echo "FAIL: lib compile exited non-zero" >&2
    cat "$WORK/lib_stderr.log" >&2
    exit 1
}}
META="$WORK/{lib_meta}"
if [ ! -f "$META" ]; then
    echo "FAIL: expected sidecar not produced: $META" >&2
    ls -la "$WORK" >&2
    exit 1
fi

# Step (b): compile main with --dep-meta.
$_VELA_TMOUT "$VELAC2" "$MAIN" --dep-meta "$META" -o "$WORK/main.ll" \\
    > "$WORK/main_stdout.log" 2> "$WORK/main_stderr.log" || {{
    echo "FAIL: main compile (with --dep-meta) exited non-zero" >&2
    cat "$WORK/main_stderr.log" >&2
    exit 1
}}

# Step (c): grep IR for expected/forbidden patterns.
if [ -n "$EXPECT_IR" ]; then
    if ! grep -F -- "$EXPECT_IR" "$WORK/main.ll" >/dev/null 2>&1; then
        echo "FAIL: expected IR substring not found: $EXPECT_IR" >&2
        echo "--- main.ll (head) ---" >&2
        head -80 "$WORK/main.ll" >&2
        exit 1
    fi
fi
if [ -n "$FORBID_IR" ]; then
    if grep -F -- "$FORBID_IR" "$WORK/main.ll" >/dev/null 2>&1; then
        echo "FAIL: forbidden IR substring present: $FORBID_IR" >&2
        echo "--- main.ll (head) ---" >&2
        head -80 "$WORK/main.ll" >&2
        exit 1
    fi
fi

echo "PASS: --dep-meta produced expected IR for {name}"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        lib = lib_src.short_path,
        main = main_src.short_path,
        lib_meta = lib_meta,
        expect_file = expect_file.short_path,
        forbid_file = forbid_file.short_path,
        name = ctx.attr.name,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, lib_src, main_src, expect_file, forbid_file])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_dep_meta_test = rule(
    implementation = _vela_dep_meta_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "lib_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "main_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "expect_ir": attr.string(default = "", doc = "Substring that must appear in main.ll."),
        "forbid_ir": attr.string(default = "", doc = "Substring that must NOT appear in main.ll."),
        "expect_main_fail": attr.bool(default = False, doc = "main must be REJECTED (see expect_main_stderr)."),
        "expect_main_stderr": attr.string(default = "", doc = "Substring required in main's stderr when expect_main_fail."),
    },
)

# P-LIVE-050 Phase 5e (vlmeta-coverage-gaps): multi-file --dep-meta
# variant of vela_dep_meta_test. Builds N lib sidecars, then compiles
# main with N --dep-meta flags in lib_srcs declaration order.
# Exercises: (a) repeatable --dep-meta in one invocation;
# (b) same-fn-in-two-sidecars first-loaded-wins resolution
# (manifest_meta.vl::load_fn_record:228-237 skips duplicates).
def _vela_dep_meta_multi_test_impl(ctx):
    compiler = ctx.file.compiler
    lib_srcs = ctx.files.lib_srcs
    main_src = ctx.file.main_src
    expect_ir = ctx.attr.expect_ir
    forbid_ir = ctx.attr.forbid_ir

    if len(lib_srcs) < 1:
        fail("vela_dep_meta_multi_test requires at least one lib_src")

    # Pre-compute mangled names for each lib so the test script knows
    # which sidecar paths to expect.
    lib_metas = []
    for lib in lib_srcs:
        m = lib.short_path.replace("/", "_")
        if m.endswith(".vl"):
            m = m[:-3] + ".vlmeta"
        lib_metas.append(m)

    expect_file = ctx.actions.declare_file(ctx.attr.name + "_expect.txt")
    forbid_file = ctx.actions.declare_file(ctx.attr.name + "_forbid.txt")
    ctx.actions.write(expect_file, expect_ir)
    ctx.actions.write(forbid_file, forbid_ir)

    # Build the lib-compile + --dep-meta segments programmatically.
    lib_compile_lines = []
    dep_meta_args = []
    for i, lib in enumerate(lib_srcs):
        meta = lib_metas[i]
        lib_compile_lines.append(
            '$_VELA_TMOUT "$VELAC2" "{lib}" --emit-meta-dir "$WORK" -o "$WORK/lib{i}.ll" '.format(
                lib = lib.short_path,
                i = i,
            ) + r'> "$WORK/lib' + str(i) + r'_stdout.log" 2> "$WORK/lib' + str(i) + r'_stderr.log" || { ' +
            r'echo "FAIL: lib' + str(i) + r' compile exited non-zero" >&2; ' +
            r'cat "$WORK/lib' + str(i) + r'_stderr.log" >&2; exit 1; }',
        )
        lib_compile_lines.append(
            'if [ ! -f "$WORK/{meta}" ]; then echo "FAIL: expected sidecar not produced: $WORK/{meta}" >&2; ls -la "$WORK" >&2; exit 1; fi'.format(
                meta = meta,
            ),
        )
        dep_meta_args.append('--dep-meta "$WORK/{meta}"'.format(meta = meta))

    script = ctx.actions.declare_file(ctx.attr.name + "_dep_meta_multi.sh")
    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
MAIN="{main}"
EXPECT_IR="$(cat {expect_file})"
FORBID_IR="$(cat {forbid_file})"
WORK="${{TEST_TMPDIR:-./_dep_meta_multi_work}}"
mkdir -p "$WORK"

# Step (a): build each lib sidecar in declaration order.
{lib_compiles}

# Step (b): compile main with all --dep-meta flags in order.
$_VELA_TMOUT "$VELAC2" "$MAIN" {dep_meta_flags} -o "$WORK/main.ll" \\
    > "$WORK/main_stdout.log" 2> "$WORK/main_stderr.log" || {{
    echo "FAIL: main compile (with multi --dep-meta) exited non-zero" >&2
    cat "$WORK/main_stderr.log" >&2
    exit 1
}}

# Step (c): grep IR for expected/forbidden patterns.
if [ -n "$EXPECT_IR" ]; then
    if ! grep -F -- "$EXPECT_IR" "$WORK/main.ll" >/dev/null 2>&1; then
        echo "FAIL: expected IR substring not found: $EXPECT_IR" >&2
        echo "--- main.ll (head) ---" >&2
        head -80 "$WORK/main.ll" >&2
        exit 1
    fi
fi
if [ -n "$FORBID_IR" ]; then
    if grep -F -- "$FORBID_IR" "$WORK/main.ll" >/dev/null 2>&1; then
        echo "FAIL: forbidden IR substring present: $FORBID_IR" >&2
        echo "--- main.ll (head) ---" >&2
        head -80 "$WORK/main.ll" >&2
        exit 1
    fi
fi

echo "PASS: multi --dep-meta produced expected IR for {name}"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        main = main_src.short_path,
        expect_file = expect_file.short_path,
        forbid_file = forbid_file.short_path,
        lib_compiles = "\n".join(lib_compile_lines),
        dep_meta_flags = " ".join(dep_meta_args),
        name = ctx.attr.name,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, main_src, expect_file, forbid_file] + lib_srcs)
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_dep_meta_multi_test = rule(
    implementation = _vela_dep_meta_multi_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "lib_srcs": attr.label_list(mandatory = True, allow_files = [".vl"]),
        "main_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "expect_ir": attr.string(default = ""),
        "forbid_ir": attr.string(default = ""),
    },
)

# P-LIVE-050 Phase 5e (vlmeta-coverage-gaps): non-existent --dep-meta
# path must be a non-fatal warn-and-continue. Rule verifies the
# compile succeeds and emits a "could not read" hint to stderr.
def _vela_dep_meta_missing_test_impl(ctx):
    compiler = ctx.file.compiler
    main_src = ctx.file.main_src

    script = ctx.actions.declare_file(ctx.attr.name + "_dep_meta_missing.sh")
    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
MAIN="{main}"
WORK="${{TEST_TMPDIR:-./_dep_meta_missing_work}}"
mkdir -p "$WORK"
BAD="$WORK/this_path_does_not_exist.vlmeta"
[ -e "$BAD" ] && rm -f "$BAD"

# Compile must succeed despite the bogus --dep-meta path. Use `||`
# instead of `RC=$?` because `set -e` would already have aborted.
$_VELA_TMOUT "$VELAC2" "$MAIN" --dep-meta "$BAD" -o "$WORK/main.ll" \\
    > "$WORK/stdout.log" 2> "$WORK/stderr.log" || {{
    echo "FAIL: compile exited non-zero for missing --dep-meta path (must be non-fatal)" >&2
    cat "$WORK/stderr.log" >&2
    exit 1
}}
if [ ! -s "$WORK/main.ll" ]; then
    echo "FAIL: main.ll not produced" >&2
    cat "$WORK/stderr.log" >&2
    exit 1
fi
# Loader must print a warning so silent regressions don't slip past.
# read_dep_meta_file at bootstrap/stage2/src/manifest_meta.vl:60-63
# emits exactly: `vela: warning: could not open --dep-meta <path>`.
if ! grep -F "could not open --dep-meta" "$WORK/stderr.log" >/dev/null 2>&1; then
    echo "FAIL: expected loader warning 'could not open --dep-meta' missing from stderr" >&2
    echo "--- stderr ---" >&2
    cat "$WORK/stderr.log" >&2
    exit 1
fi
echo "PASS: missing --dep-meta path is non-fatal and warned for {name}"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        main = main_src.short_path,
        name = ctx.attr.name,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, main_src])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_dep_meta_missing_test = rule(
    implementation = _vela_dep_meta_missing_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "main_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
    },
)
