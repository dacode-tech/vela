"""Bazel test rule for vela configure subcommand (non-interactive mode)."""

def _vela_configure_test_impl(ctx):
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

# --- Create test source files ---
cat > feat1.vl << 'VL'
@feature("networking", default = false, desc = "Enable networking")
@feature("logging", default = true, desc = "Enable logging")
fn main() void {{
    println("hello")
}}
VL

cat > feat2.vl << 'VL'
@feature("tls", default = false, desc = "TLS support", requires = ["networking"])
@feature("http2", default = false, desc = "HTTP/2", requires = ["tls","networking"])
fn main() void {{
    println("hello")
}}
VL

cat > nofeat.vl << 'VL'
fn main() void {{
    println("hello")
}}
VL

# --- Test 1: --help works ---
rc=0
output=$($VELAC2 configure --help 2>&1) || rc=$?
if [ "$rc" -eq 0 ] && echo "$output" | grep -q 'Usage'; then
    ok "--help shows usage"
else
    ng "--help failed (rc=$rc, output=$output)"
fi

# --- Test 2: --list shows features ---
rc=0
output=$($VELAC2 configure --list feat1.vl 2>&1) || rc=$?
if [ "$rc" -eq 0 ]; then
    if echo "$output" | grep -q 'networking'; then
        if echo "$output" | grep -q 'logging'; then
            ok "--list shows feature names"
        else
            ng "--list missing logging: $output"
        fi
    else
        ng "--list missing networking: $output"
    fi
else
    ng "--list failed (rc=$rc, output=$output)"
fi

# --- Test 3: --list shows defaults ---
if echo "$output" | grep -q '\\[ \\] networking'; then
    ok "networking default false shown as [ ]"
else
    ng "networking default not shown correctly: $output"
fi
if echo "$output" | grep -q '\\[X\\] logging'; then
    ok "logging default true shown as [X]"
else
    ng "logging default not shown correctly: $output"
fi

# --- Test 4: --list shows descriptions ---
if echo "$output" | grep -q 'Enable networking'; then
    ok "--list shows descriptions"
else
    ng "--list missing descriptions: $output"
fi

# --- Test 5: --list shows requires ---
rc=0
output=$($VELAC2 configure --list feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q 'requires: networking'; then
    ok "--list shows requires"
else
    ng "--list missing requires: $output"
fi

# --- Test 6: --enable enables feature ---
rc=0
output=$($VELAC2 configure --list --enable networking feat1.vl 2>&1) || rc=$?
if echo "$output" | grep -q '\\[X\\] networking'; then
    ok "--enable sets feature on"
else
    ng "--enable didn't enable: $output"
fi

# --- Test 7: --disable disables feature ---
rc=0
output=$($VELAC2 configure --list --disable logging feat1.vl 2>&1) || rc=$?
if echo "$output" | grep -q '\\[ \\] logging'; then
    ok "--disable sets feature off"
else
    ng "--disable didn't disable: $output"
fi

# --- Test 8: --enable auto-resolves dependencies ---
rc=0
output=$($VELAC2 configure --list --enable tls feat1.vl feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q '\\[X\\] tls'; then
    if echo "$output" | grep -q '\\[X\\] networking'; then
        ok "dependency auto-resolution works"
    else
        ng "enabling tls should auto-enable networking: $output"
    fi
else
    ng "--enable tls failed: $output"
fi

# --- Test 9: --save writes config file ---
rm -f test_config
rc=0
$VELAC2 configure --enable networking --save test_config feat1.vl 2>&1 || rc=$?
if [ -f test_config ]; then
    if grep -q '\\[features\\]' test_config; then
        if grep -q 'networking = true' test_config; then
            ok "--save writes .velaconfig"
        else
            ng "config missing networking = true: $(cat test_config)"
        fi
    else
        ng "config missing [features] header: $(cat test_config)"
    fi
else
    ng "--save didn't create file (rc=$rc)"
fi

# --- Test 10: --load reads config file ---
cat > test_load_config << 'CONF'
[features]
networking = true
logging = false
CONF
rc=0
output=$($VELAC2 configure --list --load test_load_config feat1.vl 2>&1) || rc=$?
if echo "$output" | grep -q '\\[X\\] networking'; then
    if echo "$output" | grep -q '\\[ \\] logging'; then
        ok "--load reads config correctly"
    else
        ng "--load didn't set logging=false: $output"
    fi
else
    ng "--load didn't set networking=true: $output"
fi

# --- Test 11: multiple files ---
rc=0
output=$($VELAC2 configure --list feat1.vl feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q '4 features'; then
    ok "multiple files: correct count"
else
    ng "expected 4 features from two files: $output"
fi

# --- Test 12: no files gives error ---
rc=0
$VELAC2 configure --list 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "no files gives error"
else
    ng "no files should exit non-zero (got $rc)"
fi

# --- Test 13: no features gives error ---
rc=0
$VELAC2 configure --list nofeat.vl 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "no features gives error"
else
    ng "no features should exit non-zero (got $rc)"
fi

# --- Test 14: chain enable deps ---
rc=0
output=$($VELAC2 configure --list --enable http2 feat1.vl feat2.vl 2>&1) || rc=$?
if echo "$output" | grep -q '\\[X\\] http2'; then
    if echo "$output" | grep -q '\\[X\\] tls'; then
        if echo "$output" | grep -q '\\[X\\] networking'; then
            ok "transitive dependency resolution"
        else
            ng "http2 should auto-enable networking: $output"
        fi
    else
        ng "http2 should auto-enable tls: $output"
    fi
else
    ng "--enable http2 failed: $output"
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

vela_configure_test = rule(
    implementation = _vela_configure_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
