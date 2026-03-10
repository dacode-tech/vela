# Reproducibility test rule for Vela compilers
#
# vela_repro_test: compiles a .vl file twice with the same compiler and
# verifies the outputs are byte-identical. Validates deterministic codegen.

def _vela_repro_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    # Compile twice to different output files
    ll_a = ctx.actions.declare_file(basename + "_a.ll")
    ll_b = ctx.actions.declare_file(basename + "_b.ll")

    for (label, out) in [("a", ll_a), ("b", ll_b)]:
        ctx.actions.run_shell(
            command = "{compiler} {src} > {out} 2>/dev/null || {compiler} {src} > {out}".format(
                compiler = compiler.path,
                src = src.path,
                out = out.path,
            ),
            inputs = [src, compiler],
            outputs = [out],
            mnemonic = "VelaReproCompile" + label.upper(),
            progress_message = "Repro compile %s (%s)" % (src.short_path, label),
        )

    # Also verify LLC determinism if requested
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    obj_a = ctx.actions.declare_file(basename + "_a.o")
    obj_b = ctx.actions.declare_file(basename + "_b.o")

    for (label, ll_in, obj_out) in [("a", ll_a, obj_a), ("b", ll_b, obj_b)]:
        ctx.actions.run_shell(
            command = "{llc} -filetype=obj -O2 -o {out} {input}".format(
                llc = llvm.llc,
                out = obj_out.path,
                input = ll_in.path,
            ),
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
