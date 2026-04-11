# Reproducibility test rule for Vela compilers
#
# vela_repro_test: compiles a .vl file twice with the same compiler and
# verifies the outputs are byte-identical. Validates deterministic codegen.

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LLC_TIMEOUT")

def _vela_repro_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    # Compile twice to different output files
    ll_a = ctx.actions.declare_file(basename + "_a.ll")
    ll_b = ctx.actions.declare_file(basename + "_b.ll")

    for (label, out) in [("a", ll_a), ("b", ll_b)]:
        cmd = "{compiler} {src} > {out}".format(
            compiler = compiler.path,
            src = src.path,
            out = out.path,
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + cmd + " 2>/dev/null || $_VELA_TMOUT " + cmd,
            inputs = [src, compiler],
            outputs = [out],
            mnemonic = "VelaReproCompile" + label.upper(),
            progress_message = "Repro compile %s (%s)" % (src.short_path, label),
        )

    # Also verify LLC determinism if requested
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    obj_a = ctx.actions.declare_file(basename + "_a.o")
    obj_b = ctx.actions.declare_file(basename + "_b.o")
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""

    for (label, ll_in, obj_out) in [("a", ll_a, obj_a), ("b", ll_b, obj_b)]:
        llc_cmd = "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
            llc = llvm.llc,
            triple = triple_flag,
            out = obj_out.path,
            input = ll_in.path,
        )
        ctx.actions.run_shell(
            command = LLC_TIMEOUT + llc_cmd,
            inputs = [ll_in],
            outputs = [obj_out],
            mnemonic = "VelaReproLlc" + label.upper(),
            progress_message = "Repro LLC %s (%s)" % (basename, label),
        )

    # Test runner: diff both .ll and .o outputs
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

LL_A="{ll_a}"
LL_B="{ll_b}"
OBJ_A="{obj_a}"
OBJ_B="{obj_b}"

PASS=true

# Compare .ll (compiler determinism)
if ! diff -q "$LL_A" "$LL_B" >/dev/null 2>&1; then
    echo "FAIL: .ll outputs differ (non-deterministic codegen)"
    diff "$LL_A" "$LL_B" | head -20 || true
    PASS=false
fi

# Compare .o (LLC determinism)
if ! cmp -s "$OBJ_A" "$OBJ_B"; then
    echo "FAIL: .o outputs differ (non-deterministic LLC)"
    ls -la "$OBJ_A" "$OBJ_B"
    PASS=false
fi

if [ "$PASS" = true ]; then
    echo "PASS: {name} — identical .ll and .o across two builds"
    exit 0
else
    exit 1
fi
""".format(
            ll_a = ll_a.short_path,
            ll_b = ll_b.short_path,
            obj_a = obj_a.short_path,
            obj_b = obj_b.short_path,
            name = ctx.attr.name,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [ll_a, ll_b, obj_a, obj_b])

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_repro_test = rule(
    implementation = _vela_repro_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file to compile twice",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

# Fixed-point test: compile with two different compilers, verify identical output.
# Used to verify self-hosting: velac2 and velac2_self should produce identical IR.

def _vela_fixedpoint_test_impl(ctx):
    src = ctx.file.src
    compiler_a = ctx.file.compiler_a
    compiler_b = ctx.file.compiler_b
    basename = ctx.attr.name

    ll_a = ctx.actions.declare_file(basename + "_a.ll")
    ll_b = ctx.actions.declare_file(basename + "_b.ll")

    for (label, compiler, out) in [("a", compiler_a, ll_a), ("b", compiler_b, ll_b)]:
        cmd = "{compiler} {src} > {out}".format(
            compiler = compiler.path,
            src = src.path,
            out = out.path,
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + cmd + " 2>/dev/null || $_VELA_TMOUT " + cmd,
            inputs = [src, compiler],
            outputs = [out],
            mnemonic = "VelaFixedpoint" + label.upper(),
            progress_message = "Fixed-point compile %s (%s)" % (src.short_path, label),
        )

    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
if diff -q "{ll_a}" "{ll_b}" >/dev/null 2>&1; then
    echo "PASS: {name} — identical IR from both compilers"
    exit 0
else
    echo "FAIL: {name} — IR differs between compilers"
    diff "{ll_a}" "{ll_b}" | head -30 || true
    exit 1
fi
""".format(
            ll_a = ll_a.short_path,
            ll_b = ll_b.short_path,
            name = ctx.attr.name,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [ll_a, ll_b])
    return [DefaultInfo(executable = runner, runfiles = runfiles)]

vela_fixedpoint_test = rule(
    implementation = _vela_fixedpoint_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file to compile with both compilers",
        ),
        "compiler_a": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "First compiler (e.g., velac2)",
        ),
        "compiler_b": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Second compiler (e.g., velac2_self)",
        ),
    },
    test = True,
)

# Triple-build fixed-point test: compare .ll output from two vela_library builds.
# Used for T.4: velac2 compiles src/ → selfcompile_ll; velac2_self compiles src/ → v3_ll.
# If all .ll files are identical, the compiler is a fixed point (A→B, B→C, B==C).

def _vela_fixedpoint_build_test_impl(ctx):
    files_a = ctx.files.ll_set_a
    files_b = ctx.files.ll_set_b

    # Build map: basename → file for each set
    map_a = {f.basename: f for f in files_a}
    map_b = {f.basename: f for f in files_b}

    all_files = []
    checks = []
    missing = []

    for name in sorted(map_a.keys()):
        if name not in map_b:
            missing.append(name)
            continue
        fa = map_a[name]
        fb = map_b[name]
        all_files.extend([fa, fb])
        checks.append('diff_pair "{fa}" "{fb}" "{name}"'.format(
            fa = fa.short_path,
            fb = fb.short_path,
            name = name,
        ))

    # Check for files in B but not A
    for name in sorted(map_b.keys()):
        if name not in map_a:
            missing.append("(only in B) " + name)

    missing_block = ""
    if missing:
        missing_block = "\n".join(['echo "MISSING: {m}"'.format(m = m) for m in missing])
        missing_block += "\nFAILS=$((FAILS + {n}))\n".format(n = len(missing))

    runner = ctx.actions.declare_file(ctx.attr.name + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
echo "=== Vela Triple-Build Fixed-Point Test ==="
FAILS=0
PASS=0

diff_pair() {{
    if diff -q "$1" "$2" >/dev/null 2>&1; then
        PASS=$((PASS + 1))
    else
        echo "DIFF: $3"
        diff "$1" "$2" | head -5 || true
        FAILS=$((FAILS + 1))
    fi
}}

{missing}
{checks}

echo ""
echo "Results: $PASS identical, $FAILS different (out of {total})"
if [ $FAILS -gt 0 ]; then
    echo "FAIL: not a fixed point — IR differs between compilers"
    exit 1
fi
echo "PASS: fixed point verified — all {total} files identical"
""".format(
            missing = missing_block,
            checks = "\n".join(checks),
            total = len(checks),
        ),
        is_executable = True,
    )

    return [DefaultInfo(
        executable = runner,
        runfiles = ctx.runfiles(files = all_files),
    )]

vela_fixedpoint_build_test = rule(
    implementation = _vela_fixedpoint_build_test_impl,
    attrs = {
        "ll_set_a": attr.label(
            mandatory = True,
            doc = "First vela_library output (e.g., selfcompile_ll)",
        ),
        "ll_set_b": attr.label(
            mandatory = True,
            doc = "Second vela_library output (e.g., v3_ll)",
        ),
    },
    test = True,
)
