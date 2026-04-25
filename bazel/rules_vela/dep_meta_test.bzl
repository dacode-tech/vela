# P-LIVE-050 Phase 5b — .vlmeta consumer test rule.
#
# Three-step test:
#   (a) Compile `lib_src` with --emit-meta-dir to produce a .vlmeta sidecar.
#   (b) Compile `main_src` with --dep-meta <sidecar> to produce main.ll.
#   (c) Grep main.ll for `expect_ir` (must match) and `forbid_ir` (must NOT match).
#
# Establishes that .vlmeta entries propagate cross-file typed signatures.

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
    },
)
