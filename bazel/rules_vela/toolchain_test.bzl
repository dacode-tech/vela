# Toolchain propagation test for Vela build rules
#
# vela_toolchain_test: verifies that LLVM toolchain attributes are
# correctly wired through the Vela build rules. Ensures that
# toolchain changes (LLVM version, paths) propagate to rebuild
# dependent targets.
#
# This does NOT test actual toolchain switching (that requires
# multiple LLVM installs). Instead it validates:
# 1. Toolchain is resolvable from vela rules context
# 2. LLC and clang paths are valid executables
# 3. Compiler attribute is a proper dependency (Bazel tracks it)
# 4. The full compile → llc → link chain works end-to-end

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LLC_TIMEOUT")

def _vela_toolchain_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info

    # Step 1: Compile .vl → .ll via velac
    ll_out = ctx.actions.declare_file(ctx.attr.name + ".ll")
    compile_cmd = "{compiler} {src} > {out}".format(
        compiler = compiler.path,
        src = src.path,
        out = ll_out.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd + " 2>/dev/null || $_VELA_TMOUT " + compile_cmd,
        inputs = [src, compiler],
        outputs = [ll_out],
        mnemonic = "ToolchainTestCompile",
        progress_message = "Toolchain test: compile %s" % src.short_path,
    )

    # Step 2: Compile .ll → .o via llc (tests toolchain LLC path)
    obj_out = ctx.actions.declare_file(ctx.attr.name + ".o")
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    llc_cmd = "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
        llc = llvm.llc,
        triple = triple_flag,
        out = obj_out.path,
        input = ll_out.path,
    )
    ctx.actions.run_shell(
        command = LLC_TIMEOUT + llc_cmd,
        inputs = [ll_out],
        outputs = [obj_out],
        mnemonic = "ToolchainTestLlc",
        progress_message = "Toolchain test: LLC %s" % ctx.attr.name,
    )

    # Step 3: Generate test runner that validates the chain
    runner = ctx.actions.declare_file(ctx.attr.name + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

PASS=true

# Validate toolchain info
LLC="{llc}"
CLANG="{clang}"
LLVM_VERSION="{version}"
OBJ="{obj}"

echo "=== Vela Toolchain Propagation Test ==="
echo "LLC: $LLC"
echo "Clang: $CLANG"
echo "LLVM version: $LLVM_VERSION"

# Check 1: LLC is a valid executable
if [ ! -x "$LLC" ]; then
    echo "FAIL: LLC not executable at $LLC"
    PASS=false
else
    echo "PASS: LLC executable"
fi

# Check 2: Clang is a valid executable
if [ ! -x "$CLANG" ]; then
    echo "FAIL: Clang not executable at $CLANG"
    PASS=false
else
    echo "PASS: Clang executable"
fi

# Check 3: LLVM version is non-empty
if [ -z "$LLVM_VERSION" ]; then
    echo "FAIL: LLVM version is empty"
    PASS=false
else
    echo "PASS: LLVM version detected ($LLVM_VERSION)"
fi

# Check 4: Object file was produced (proves full chain works)
if [ ! -f "$OBJ" ] || [ ! -s "$OBJ" ]; then
    echo "FAIL: Object file not produced or empty"
    PASS=false
else
    SIZE=$(wc -c < "$OBJ" | tr -d ' ')
    echo "PASS: Object file produced ($SIZE bytes)"
fi

if [ "$PASS" = true ]; then
    echo "=== ALL CHECKS PASSED ==="
    exit 0
else
    echo "=== SOME CHECKS FAILED ==="
    exit 1
fi
""".format(
            llc = llvm.llc,
            clang = llvm.clang,
            version = llvm.version,
            obj = obj_out.short_path,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [obj_out])

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_toolchain_test = rule(
    implementation = _vela_toolchain_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file for end-to-end toolchain test",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary to test with",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)
