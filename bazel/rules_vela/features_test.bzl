"""Bazel test rule for vela features subcommand."""

def _vela_features_test_impl(ctx):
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

# --- Test 1: text output with features ---
cat > feat1.vl << 'VL'
@feature("networking", default = false, desc = "Enable networking")
@feature("logging", default = true, desc = "Enable logging")
fn main() void {{
    println("hello")
}}
VL
rc=0
output=$($VELAC2 features feat1.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    if echo "$output" | grep -q 'networking'; then
        if echo "$output" | grep -q 'logging'; then
            if echo "$output" | grep -q '2 features found'; then
                ok "text output shows features and count"
            else
                ng "expected '2 features found' in output: $output"
            fi
        else
            ng "missing 'logging' in output: $output"
        fi
    else
        ng "missing 'networking' in output: $output"
    fi
else
    ng "features command failed (rc=$rc, output=$output)"
fi

# --- Test 2: default values displayed correctly ---
if echo "$output" | grep -q 'networking.*default: false'; then
    ok "networking default=false shown"
else
    ng "networking default not shown correctly: $output"
fi
if echo "$output" | grep -q 'logging.*default: true'; then
    ok "logging default=true shown"
else
    ng "logging default not shown correctly: $output"
fi

# --- Test 3: descriptions displayed ---
if echo "$output" | grep -q 'Enable networking'; then
    ok "networking description shown"
else
    ng "networking description missing: $output"
fi

# --- Test 4: JSON output ---
rc=0
output=$($VELAC2 features --json feat1.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    if echo "$output" | grep -q '"name"'; then
        if echo "$output" | grep -q '"networking"'; then
            ok "JSON output contains feature names"
        else
            ng "JSON missing networking: $output"
        fi
    else
        ng "JSON output missing name field: $output"
    fi
else
    ng "features --json failed (rc=$rc)"
fi

# --- Test 5: JSON has default field ---
if echo "$output" | grep -q '"default": false'; then
    ok "JSON has default: false"
else
    ng "JSON missing default field: $output"
fi

# --- Test 6: JSON has requires field ---
if echo "$output" | grep -q '"requires"'; then
    ok "JSON has requires field"
else
    ng "JSON missing requires field: $output"
fi

# --- Test 7: requires list ---
cat > feat2.vl << 'VL'
@feature("tls", default = false, desc = "TLS support", requires = ["networking", "crypto"])
fn main() void {{
    println("hello")
}}
VL
rc=0
output=$($VELAC2 features feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'requires: networking, crypto'; then
    ok "requires list displayed"
else
    ng "requires list not shown correctly: $output"
fi

# --- Test 8: JSON requires list ---
rc=0
output=$($VELAC2 features --json feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q '"networking"'; then
    if echo "$output" | grep -q '"crypto"'; then
        ok "JSON requires list correct"
    else
        ng "JSON missing crypto in requires: $output"
    fi
else
    ng "JSON missing networking in requires: $output"
fi

# --- Test 9: no features in file ---
cat > nofeat.vl << 'VL'
fn main() void {{
    println("hello")
}}
VL
rc=0
output=$($VELAC2 features nofeat.vl 2>&1) || rc=$?
if echo "$output" | grep -q '0 features found'; then
    ok "no features reports 0 count"
else
    ng "expected 0 features found: $output"
fi

# --- Test 10: --help works ---
rc=0
output=$($VELAC2 features --help 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    if echo "$output" | grep -q 'Usage'; then
        ok "--help shows usage"
    else
        ng "--help output missing Usage: $output"
    fi
else
    ng "--help should exit 0 (got $rc)"
fi

# --- Test 11: no input file gives error ---
rc=0
$VELAC2 features 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "no input file gives error"
else
    ng "no input file should exit non-zero (got $rc)"
fi

# --- Test 12: multiple files ---
rc=0
output=$($VELAC2 features feat1.vl feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q '3 features found'; then
    if echo "$output" | grep -q '2 files'; then
        ok "multiple files: correct count and file count"
    else
        ng "expected '2 files' in output: $output"
    fi
else
    ng "expected '3 features found' with multiple files: $output"
fi

# --- Test 13: file path shown in text output ---
if echo "$output" | grep -q 'feat1.vl'; then
    ok "file path shown in text output"
else
    ng "file path missing in text output: $output"
fi

# --- Test 14: @feature inside line comment is skipped ---
cat > feat_comment.vl << 'VL'
// @feature("commented_out", default = true, desc = "Should not appear")
@feature("real_feature", default = false, desc = "This is real")
fn main() void {{
    println("hello")
}}
VL
rc=0
output=$($VELAC2 features feat_comment.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'real_feature'; then
    if echo "$output" | grep -q 'commented_out'; then
        ng "commented-out @feature should be skipped: $output"
    else
        if echo "$output" | grep -q '1 features found'; then
            ok "line-comment @feature correctly skipped"
        else
            ng "expected 1 feature, got: $output"
        fi
    fi
else
    ng "real_feature missing: $output"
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

vela_features_test = rule(
    implementation = _vela_features_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
