# IR test rule — verify patterns exist in compiler IR output
#
# Compiles a .vl file and checks that specified patterns appear in the
# generated LLVM IR. Used for verifying debug info, metadata, etc.

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_cross_target_flag_for_bootstrap_compiler")
load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT")

def _vela_ir_test_impl(ctx):
    # TD-OPT-05e phase 2b. THIS RULE IS THE INTERSECTION OF BOTH RISKS and
    # was missed in the first cut of the guard: the only `--target`-in-
    # `compiler_flags` uses in the whole tree are six vela_ir_test targets, AND
    # //bootstrap/tests:t942_bridge_pass1b_ir is a vela_ir_test whose compiler
    # IS velac2_bootstrap -- the tree's only such compile edge outside defs.bzl.
    # The bridge's Pass 1c table declares host runtime signatures with no
    # bare-metal guard and structurally cannot have one; see
    # bazel/rules_vela/bootstrap_target_isolation.bzl.
    reject_cross_target_flag_for_bootstrap_compiler(
        ctx.label.name,
        ctx.attr.compiler.label if ctx.attr.compiler else None,
        ctx.attr.compiler_flags,
    )
    src = ctx.file.src
    compiler = ctx.file.compiler
    basename = ctx.attr.name
    patterns = ctx.attr.expect_patterns
    reject = ctx.attr.reject_patterns

    # Generate IR (capture stderr for diagnostics)
    ir_file = ctx.actions.declare_file(basename + ".ll")
    err_file = ctx.actions.declare_file(basename + ".err")
    extra_flags = " ".join(ctx.attr.compiler_flags) if ctx.attr.compiler_flags else ""
    compile_cmd = "{compiler} {flags} {src} > {out} 2>{err}".format(
        compiler = compiler.path,
        flags = extra_flags,
        src = src.path,
        out = ir_file.path,
        err = err_file.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT + compile_cmd,
        inputs = [src, compiler],
        outputs = [ir_file, err_file],
        mnemonic = "VelaIRGen",
        progress_message = "IR gen %s" % src.short_path,
    )

    # Build grep checks — write patterns to file to avoid shell quoting issues
    pat_file = ctx.actions.declare_file(basename + "_patterns.txt")
    ctx.actions.write(
        output = pat_file,
        content = "\n".join(patterns) + "\n",
    )

    # Build check commands reading from pattern file
    checks = []
    for i, pat in enumerate(patterns):
        checks.append('PAT=$(sed -n \'%dp\' "$PAT_FILE"); grep -qF "$PAT" "$IR_FILE" || { echo "FAIL: pattern not found: $PAT"; FAIL=1; }' % (i + 1))

    # Build reject checks — patterns that must NOT appear in IR
    for rpat in reject:
        checks.append('if grep -qF "%s" "$IR_FILE"; then echo "FAIL: rejected pattern found: %s"; FAIL=1; fi' % (rpat, rpat))

    # Build stderr checks — patterns that must appear in compiler stderr
    for spat in ctx.attr.expect_stderr:
        checks.append('grep -qF "%s" "$ERR_FILE" || { echo "FAIL: stderr pattern not found: %s"; FAIL=1; }' % (spat, spat))

    total_checks = len(patterns) + len(reject) + len(ctx.attr.expect_stderr)

    # Test runner script
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
IR_FILE="{ir_file}"
ERR_FILE="{err_file}"
PAT_FILE="{pat_file}"
if [ ! -s "$IR_FILE" ]; then
    echo "FAIL: compiler produced no IR output"
    echo "--- compiler stderr ---"
    cat "$ERR_FILE" 2>/dev/null || true
    exit 1
fi
FAIL=0
{checks}
if [ "$FAIL" -eq 0 ]; then
    echo "PASS: {count} IR patterns verified"
    exit 0
else
    echo "--- compiler stderr ---"
    cat "$ERR_FILE" 2>/dev/null || true
    echo "--- IR metadata ---"
    grep -E '!dbg|DISubprogram|DICompileUnit|DIFile|DILocation' "$IR_FILE" || true
    exit 1
fi
""".format(
            ir_file = ir_file.short_path,
            err_file = err_file.short_path,
            pat_file = pat_file.short_path,
            checks = "\n".join(checks),
            count = total_checks,
        ),
        is_executable = True,
    )

    return [DefaultInfo(
        executable = runner,
        runfiles = ctx.runfiles(files = [ir_file, err_file, pat_file]),
    )]

vela_ir_test = rule(
    implementation = _vela_ir_test_impl,
    test = True,
    attrs = {
        "src": attr.label(allow_single_file = [".vl"]),
        "compiler": attr.label(allow_single_file = True),
        "expect_patterns": attr.string_list(),
        "reject_patterns": attr.string_list(
            default = [],
            doc = "Patterns that must NOT appear in the IR output",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags to pass to the compiler (e.g., --typed-abi)",
        ),
        "expect_stderr": attr.string_list(
            default = [],
            doc = "Patterns that must appear in compiler stderr output",
        ),
    },
)
