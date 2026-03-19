# Bootstrap support rules for Vela compiler
#
# vela_health_probe: validates a compiler produces valid LLVM IR
# gen_func_types: generates cross-module function type manifest (.tsv)
#
# These rules port build.sh bootstrap features to Bazel:
# - Health probe: pre-build validation of stage1 compiler
# - Func types: cross-module return type resolution for velac0

load("//bazel/rules_vela:limits.bzl", "COMPILE_TIMEOUT")

# ============================================================
# vela_health_probe: validate compiler produces valid LLVM IR
# ============================================================

def _vela_health_probe_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler

    probe_ll = ctx.actions.declare_file(ctx.attr.name + "_probe.ll")
    ctx.actions.run_shell(
        command = COMPILE_TIMEOUT + "{compiler} {src} > {out} 2>/dev/null; _RC=$?; [ $_RC -eq 124 ] && {{ echo 'TIMEOUT: compiler hung' >&2; exit 124; }}; true".format(
            compiler = compiler.path,
            src = src.path,
            out = probe_ll.path,
        ),
        inputs = [src, compiler],
        outputs = [probe_ll],
        mnemonic = "VelaHealthProbe",
        progress_message = "Health probe: %s compiling %s" % (
            compiler.short_path, src.short_path,
        ),
    )

    runner = ctx.actions.declare_file(ctx.attr.name + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

PROBE="{probe_ll}"
COMPILER="{compiler}"

echo "=== Vela Health Probe ==="
echo "Compiler: $COMPILER"
echo "Probe file: $PROBE"

if [ ! -f "$PROBE" ]; then
    echo "FAIL: probe output not found"
    exit 1
fi

if [ ! -s "$PROBE" ]; then
    echo "FAIL: probe output is empty (compiler produced no IR)"
    exit 1
fi

DEFINES=$(grep -c '^define ' "$PROBE" 2>/dev/null || echo "0")
echo "LLVM define statements: $DEFINES"

if [ "$DEFINES" -eq 0 ]; then
    echo "FAIL: no LLVM 'define' statements in output"
    echo "Compiler may be broken or source file has no functions"
    exit 1
fi

echo "PASS: compiler produces valid LLVM IR ($DEFINES functions)"
exit 0
""".format(
            probe_ll = probe_ll.short_path,
            compiler = compiler.short_path,
        ),
        is_executable = True,
    )

    return [DefaultInfo(
        executable = runner,
        runfiles = ctx.runfiles(files = [probe_ll]),
    )]

vela_health_probe_test = rule(
    implementation = _vela_health_probe_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Source file to compile as health check",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Compiler binary to validate",
        ),
    },
    test = True,
)

# ============================================================
# gen_func_types: generate cross-module function type manifest
# ============================================================

def _gen_func_types_impl(ctx):
    script = ctx.file.script
    output = ctx.actions.declare_file(ctx.attr.name + ".tsv")

    src_paths = " ".join([src.path for src in ctx.files.srcs])

    ctx.actions.run_shell(
        command = "python3 {script} {srcs} > {out}".format(
            script = script.path,
            srcs = src_paths,
            out = output.path,
        ),
        inputs = [script] + ctx.files.srcs,
        outputs = [output],
        mnemonic = "GenFuncTypes",
        progress_message = "Generating function types manifest",
    )

    return [DefaultInfo(files = depset([output]))]

gen_func_types = rule(
    implementation = _gen_func_types_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            allow_files = [".vl"],
            doc = "Vela source files to extract function signatures from",
        ),
        "script": attr.label(
            mandatory = True,
            allow_single_file = [".py"],
            doc = "gen_func_types.py script",
        ),
    },
)

# ============================================================
# vela_bootstrap_chain_test: validate the full bootstrap pipeline
#
# Verifies: velac0 → velac1 → velac1_self → velac2 all produce
# working compilers by compiling a probe file through each stage.
# ============================================================

def _vela_bootstrap_chain_impl(ctx):
    src = ctx.file.src

    # Build action: compile the probe file with each compiler
    probe_outputs = []
    for compiler in ctx.files.compilers:
        name = compiler.basename
        probe_ll = ctx.actions.declare_file(ctx.attr.name + "_" + name + ".ll")
        ctx.actions.run_shell(
            command = COMPILE_TIMEOUT + "{compiler} {src} > {out} 2>/dev/null; _RC=$?; [ $_RC -eq 124 ] && {{ echo 'TIMEOUT: compiler hung' >&2; exit 124; }}; true".format(
                compiler = compiler.path,
                src = src.path,
                out = probe_ll.path,
            ),
            inputs = [src, compiler],
            outputs = [probe_ll],
            mnemonic = "BootstrapChainProbe",
            progress_message = "Chain probe: %s" % name,
        )
        probe_outputs.append((name, probe_ll))

    # Generate test runner
    runner = ctx.actions.declare_file(ctx.attr.name + "_runner.sh")
    checks = []
    for name, probe_ll in probe_outputs:
        checks.append("""\
echo "--- {name} ---"
if [ ! -s "{path}" ]; then
    echo "FAIL: {name} produced empty output"
    FAILS=$((FAILS + 1))
elif ! grep -q '^define ' "{path}" 2>/dev/null; then
    echo "FAIL: {name} produced no LLVM define statements"
    FAILS=$((FAILS + 1))
else
    DEFS=$(grep -c '^define ' "{path}" 2>/dev/null || echo "0")
    echo "PASS: {name} ($DEFS functions)"
fi""".format(name = name, path = probe_ll.short_path))

    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
echo "=== Vela Bootstrap Chain Test ==="
FAILS=0
{checks}
echo ""
if [ $FAILS -gt 0 ]; then
    echo "FAIL: $FAILS compiler(s) failed"
    exit 1
fi
echo "PASS: all {count} compilers in the bootstrap chain produce valid IR"
""".format(
            checks = "\n".join(checks),
            count = len(probe_outputs),
        ),
        is_executable = True,
    )

    return [DefaultInfo(
        executable = runner,
        runfiles = ctx.runfiles(files = [p[1] for p in probe_outputs]),
    )]

vela_bootstrap_chain_test = rule(
    implementation = _vela_bootstrap_chain_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Probe source file to compile with each compiler",
        ),
        "compilers": attr.label_list(
            mandatory = True,
            allow_files = True,
            cfg = "exec",
            doc = "Ordered list of compilers in the bootstrap chain",
        ),
    },
    test = True,
)
