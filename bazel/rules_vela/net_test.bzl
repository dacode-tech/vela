# Network integration test rule — runs `velac2 net-test`
#
# Fork-based client/server tests for TCP, UDP, address parsing.
# Requires network access (loopback only — ephemeral ports).

def _vela_net_test_impl(ctx):
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    script = ctx.actions.declare_file(basename + "_test.sh")
    script_content = """#!/bin/bash
set -eu

VELAC2="{compiler}"

echo "=== velac2 net-test ==="
OUTPUT=$($VELAC2 net-test 2>&1) || true
echo "$OUTPUT"

# Check results line — anchor pattern to avoid matching "10 failed", "20 failed", etc.
if echo "$OUTPUT" | grep -qE '^Results: [0-9]+ passed, 0 failed$'; then
    echo "ALL PASS"
    exit 0
else
    echo "NETWORK TESTS FAILED"
    exit 1
fi
""".format(compiler = compiler.short_path)

    ctx.actions.write(script, script_content, is_executable = True)

    runfiles = ctx.runfiles(files = [compiler])
    return [DefaultInfo(
        executable = script,
        runfiles = runfiles,
    )]

vela_net_test = rule(
    implementation = _vela_net_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
