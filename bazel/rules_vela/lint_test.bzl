"""Bazel test rule for vela lint subcommand."""

def _vela_lint_test_impl(ctx):
    compiler = ctx.attr.compiler.files.to_list()[0]
    script = ctx.actions.declare_file(ctx.label.name + "_test.sh")
    script_content = """#!/bin/bash
set -euo pipefail

VELAC2="{compiler}"
VELAC2="$(cd "$(dirname "$VELAC2")" && pwd)/$(basename "$VELAC2")"

PASS=0
FAIL=0

ok() {{ echo "  PASS: $1"; PASS=$((PASS+1)); }}
ng() {{ echo "  FAIL: $1"; FAIL=$((FAIL+1)); }}

cd "$TEST_TMPDIR"

# --- Test 1: lint clean file produces no output ---
cat > clean.vl << 'VL'
fn main() void {{
    const x = 42
    println(x)
}}
VL
rc=0
output=$($VELAC2 lint clean.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "clean file produces no diagnostics"
else
    ng "clean file should pass lint (got rc=$rc, output=$output)"
fi

# --- Test 2: TODO comment triggers I001 ---
cat > todo.vl << 'VL'
fn main() void {{
    // TODO: fix this later
    const x = 42
}}
VL
rc=0
output=$($VELAC2 lint --profile strict todo.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'I001'; then
        ok "I001: TODO comment detected"
    else
        ng "I001 should appear in output: $output"
    fi
else
    ng "TODO file should trigger lint (got rc=$rc)"
fi

# --- Test 3: FIXME comment triggers I001 ---
cat > fixme.vl << 'VL'
fn main() void {{
    // FIXME: broken
    const x = 42
}}
VL
rc=0
output=$($VELAC2 lint --profile strict fixme.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'I001'; then
        ok "I001: FIXME comment detected"
    else
        ng "I001 should appear for FIXME: $output"
    fi
else
    ng "FIXME file should trigger lint (got rc=$rc)"
fi

# --- Test 4: dead code after return triggers W003 ---
cat > dead.vl << 'VL'
fn foo() i32 {{
    return 42
    const x = 1
}}
VL
rc=0
output=$($VELAC2 lint dead.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'W003'; then
        ok "W003: dead code after return detected"
    else
        ng "W003 should appear in output: $output"
    fi
else
    ng "dead code should trigger lint (got rc=$rc)"
fi

# --- Test 5: trailing whitespace triggers W006 ---
# Use printf to ensure trailing space is preserved
printf 'fn main() void {{\\n    const x = 42   \\n}}\\n' > trail.vl
rc=0
output=$($VELAC2 lint trail.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'W006'; then
        ok "W006: trailing whitespace detected"
    else
        ng "W006 should appear in output: $output"
    fi
else
    ng "trailing whitespace should trigger lint (got rc=$rc)"
fi

# --- Test 6: file too long triggers I003 (strict profile) ---
# Generate a 510-line file
{{
    echo 'fn main() void {{'
    for i in $(seq 1 508); do
        echo "    const x$i = $i"
    done
    echo '}}'
}} > long.vl
rc=0
output=$($VELAC2 lint --profile strict long.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'I003'; then
        ok "I003: file too long detected"
    else
        ng "I003 should appear for 510-line file: $output"
    fi
else
    ng "long file should trigger lint under strict profile (got rc=$rc)"
fi

# --- Test 7: I003 not triggered under default profile ---
rc=0
output=$($VELAC2 lint long.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "I003: not triggered under default profile (info-level)"
else
    # Might trigger for other reasons, check no I003
    if echo "$output" | grep -q 'I003'; then
        ng "I003 should not trigger under default profile"
    else
        ok "I003: not triggered under default profile"
    fi
fi

# --- Test 8: --format json produces JSON output ---
cat > jtest.vl << 'VL'
fn main() void {{
    // TODO: test json
    const x = 42
}}
VL
rc=0
output=$($VELAC2 lint --profile strict --format json jtest.vl 2>&1) || rc=$?
if echo "$output" | grep -q '"rule"'; then
    if echo "$output" | grep -q '"I001"'; then
        ok "JSON format output works"
    else
        ng "JSON output should contain I001: $output"
    fi
else
    ng "JSON output should contain rule field: $output"
fi

# --- Test 9: --list-rules shows rules ---
rc=0
output=$($VELAC2 lint --list-rules 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    if echo "$output" | grep -q 'E001'; then
        ok "--list-rules shows rules"
    else
        ng "--list-rules should include E001: $output"
    fi
else
    ng "--list-rules should exit 0 (got rc=$rc)"
fi

# --- Test 10: --help works ---
rc=0
$VELAC2 lint --help 2>/dev/null 1>/dev/null || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "--help exits cleanly"
else
    ng "--help should exit 0 (got $rc)"
fi

# --- Test 11: no input file gives error ---
rc=0
$VELAC2 lint 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "no input file gives error"
else
    ng "no input file should exit non-zero (got $rc)"
fi

# --- Test 12: dead code not triggered after return + close brace ---
cat > nodead.vl << 'VL'
fn foo() i32 {{
    if true {{
        return 1
    }}
    return 0
}}
VL
rc=0
output=$($VELAC2 lint nodead.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "W003: not triggered after return + close brace"
else
    if echo "$output" | grep -q 'W003'; then
        ng "W003 should not trigger on close brace after return: $output"
    else
        ok "W003: not triggered after return + close brace"
    fi
fi

# --- Test 13: minimal profile only shows errors ---
cat > multi.vl << 'VL'
fn main() void {{
    // TODO: something
    return
    const dead = 1
}}
VL
rc=0
output=$($VELAC2 lint --profile minimal multi.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'I001'; then
    ng "minimal profile should not show I001 (info)"
else
    if echo "$output" | grep -q 'W003'; then
        ng "minimal profile should not show W003 (warning)"
    else
        ok "minimal profile filters out non-error rules"
    fi
fi

# --- Test 14: safety profile only shows correctness/safety/security ---
rc=0
output=$($VELAC2 lint --profile safety multi.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'W003'; then
    # W003 is correctness category — should be enabled
    ok "safety profile shows W003 (correctness)"
else
    # If TODO is only finding, that's style — shouldn't show
    if echo "$output" | grep -q 'I001'; then
        ng "safety profile should not show I001 (style)"
    else
        ok "safety profile filters correctly"
    fi
fi

# --- Test 15: empty file is valid (no read error) ---
touch empty.vl
rc=0
output=$($VELAC2 lint empty.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "empty file produces no diagnostics"
else
    ng "empty file should pass lint (got rc=$rc, output=$output)"
fi

# --- Test 16: W003 not triggered on block comment after return ---
cat > blockcomment.vl << 'VL'
fn foo() i32 {{
    return 42
    /* this is a comment */
    const dead = 1
}}
VL
rc=0
output=$($VELAC2 lint blockcomment.vl 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    if echo "$output" | grep -q 'W003'; then
        # Should only fire for "const dead = 1", not the comment
        count=$(echo "$output" | grep -c 'W003' || true)
        if [ "$count" -eq 1 ]; then
            ok "W003: fires for dead code, not block comment"
        else
            ng "W003: should fire once, got $count times"
        fi
    else
        ng "W003: should detect dead code after block comment"
    fi
else
    ng "block comment test should trigger lint"
fi

# --- Test 17: single-line block comment with TODO detected ---
cat > singleblock.vl << 'VL'
fn foo() i32 {{
    /* TODO: fix this later */
    return 42
}}
VL
rc=0
output=$($VELAC2 lint --profile strict singleblock.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'I001'; then
    ok "I001: detected in single-line block comment"
else
    ng "I001: missed single-line /* TODO */ (output=$output)"
fi

# --- Test 18: closing */ after return doesn't trigger W003 ---
cat > closeblockretn.vl << 'VL'
fn bar() i32 {{
    return 1
    */
}}
VL
rc=0
output=$($VELAC2 lint closeblockretn.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'W003'; then
    ng "W003: should not fire on */ line"
else
    ok "W003: */ line after return not flagged"
fi

# --- Test 19: directory as input gives error ---
mkdir -p testdir
rc=0
output=$($VELAC2 lint testdir 2>&1) || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "directory input gives error (rc=$rc)"
else
    ng "directory input should fail (got rc=$rc)"
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] || exit 1
echo "ALL PASS"
""".format(compiler = compiler.short_path)

    ctx.actions.write(script, script_content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler])
    return [DefaultInfo(
        executable = script,
        runfiles = runfiles,
    )]

vela_lint_test = rule(
    implementation = _vela_lint_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
