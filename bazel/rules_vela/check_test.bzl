# Check-mode test rule — verify --check type checking behavior
#
# expect_pass: compiler --check exits 0 and prints "type check passed"
# expect_fail: compiler --check exits non-zero and output contains expected pattern

def _vela_check_test_impl(ctx):
    compiler = ctx.file.compiler
    src = ctx.file.src
    basename = ctx.attr.name
    expect_pass = ctx.attr.expect_pass
    expect_pattern = ctx.attr.expect_pattern

    script = ctx.actions.declare_file(basename + "_check_test.sh")

    if expect_pass:
        if expect_pattern and expect_pattern != "type check failed":
            # Pass mode with pattern: check exits 0 AND output contains pattern
            script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
SRC="{src}"
PATTERN="{pattern}"
out=$("$VELAC2" --check "$SRC" 2>&1) || {{
    echo "FAIL: --check exited non-zero (expected pass)"
    echo "$out"
    exit 1
}}
if ! echo "$out" | grep -q "type check passed"; then
    echo "FAIL: expected 'type check passed' in output"
    echo "$out"
    exit 1
fi
if ! echo "$out" | grep -q "$PATTERN"; then
    echo "FAIL: expected pattern '$PATTERN' in output"
    echo "$out"
    exit 1
fi
echo "PASS: type check passed with expected pattern"
""".format(compiler = compiler.short_path, src = src.short_path, pattern = expect_pattern)
        else:
            script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
SRC="{src}"
out=$("$VELAC2" --check "$SRC" 2>&1) || {{
    echo "FAIL: --check exited non-zero (expected pass)"
    echo "$out"
    exit 1
}}
if echo "$out" | grep -q "type check passed"; then
    echo "PASS: type check passed"
    exit 0
else
    echo "FAIL: expected 'type check passed' in output"
    echo "$out"
    exit 1
fi
""".format(compiler = compiler.short_path, src = src.short_path)
    else:
        script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
SRC="{src}"
PATTERN="{pattern}"
rc=0
out=$("$VELAC2" --check "$SRC" 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    echo "FAIL: --check exited 0 (expected failure)"
    echo "$out"
    exit 1
fi
if [ "$rc" -ge 128 ]; then
    echo "FAIL: --check crashed with signal $((rc - 128))"
    echo "$out"
    exit 1
fi
if echo "$out" | grep -q "$PATTERN"; then
    echo "PASS: type check correctly failed with: $PATTERN"
    exit 0
else
    echo "FAIL: expected pattern '$PATTERN' in output"
    echo "$out"
    exit 1
fi
""".format(
            compiler = compiler.short_path,
            src = src.short_path,
            pattern = expect_pattern,
        )

    ctx.actions.write(script, script_content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, src])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_check_test = rule(
    implementation = _vela_check_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
        "src": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
        "expect_pass": attr.bool(default = True),
        "expect_pattern": attr.string(default = "type check failed"),
    },
)
