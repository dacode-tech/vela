# mod test rule — verify vela mod init/add produce correct output

def _vela_mod_test_impl(ctx):
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    script = ctx.actions.declare_file(basename + "_test.sh")
    script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
TMPDIR="${{TEST_TMPDIR:-/tmp}}"
PASS=0
FAIL=0

ok() {{
    echo "  PASS: $1"
    PASS=$((PASS + 1))
}}
ng() {{
    echo "  FAIL: $1"
    FAIL=$((FAIL + 1))
}}

echo "=== velac2 mod tests ==="

# Resolve absolute path before cd
VELAC2="$(cd "$(dirname "$VELAC2")" && pwd)/$(basename "$VELAC2")"

# --- Test 1: mod init creates vela.mod ---
cd "$TMPDIR"
rm -f vela.mod
$VELAC2 mod init myapp 2>/dev/null
if [ -f vela.mod ]; then
    ok "mod init creates vela.mod"
else
    ng "mod init did not create vela.mod"
fi

# --- Test 2: init content has project name ---
if grep -q 'name.*=.*"myapp"' vela.mod 2>/dev/null; then
    ok "init has project name"
else
    ng "init missing project name"
    cat vela.mod
fi

# --- Test 3: init has version ---
if grep -q 'version.*=.*"0.1.0"' vela.mod 2>/dev/null; then
    ok "init has default version"
else
    ng "init missing default version"
fi

# --- Test 4: init has [deps] section ---
if grep -q '\\[deps\\]' vela.mod 2>/dev/null; then
    ok "init has [deps] section"
else
    ng "init missing [deps] section"
fi

# --- Test 5: init has registry ---
if grep -q 'registry.vela-lang.org' vela.mod 2>/dev/null; then
    ok "init has default registry"
else
    ng "init missing default registry"
fi

# --- Test 6: init refuses if vela.mod exists ---
rc=0
$VELAC2 mod init again 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "init refuses when vela.mod exists"
else
    ng "init should fail when vela.mod already exists (got rc=$rc)"
fi

# --- Test 7: mod add appends dependency ---
$VELAC2 mod add @vela/http@0.9.0 2>/dev/null
if grep -q '@vela/http.*=.*"0.9.0"' vela.mod 2>/dev/null; then
    ok "mod add appends dependency"
else
    ng "mod add did not append dependency"
    cat vela.mod
fi

# --- Test 8: mod add detects duplicate ---
rc=0
$VELAC2 mod add @vela/http@0.9.0 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "mod add detects duplicate"
else
    ng "mod add should reject duplicate (got rc=$rc)"
fi

# --- Test 9: mod add second dep ---
$VELAC2 mod add @vela/json@1.2.0 2>/dev/null
if grep -q '@vela/json.*=.*"1.2.0"' vela.mod 2>/dev/null; then
    ok "mod add second dependency"
else
    ng "mod add second dep failed"
    cat vela.mod
fi

# --- Test 10: mod add without version uses wildcard ---
$VELAC2 mod add @vela/crypto 2>/dev/null
if grep -q '@vela/crypto.*=.*"\\*"' vela.mod 2>/dev/null; then
    ok "mod add without version uses wildcard"
else
    ng "mod add without version should use wildcard"
    cat vela.mod
fi

# --- Test 11: mod --help works ---
rc=0
$VELAC2 mod --help 2>/dev/null 1>/dev/null || rc=$?
if [ "$rc" -eq 0 ]; then
    ok "mod --help exits cleanly"
else
    ng "mod --help should exit 0 (got $rc)"
fi

# --- Test 12: mod tidy gives not-implemented message ---
rc=0
$VELAC2 mod tidy 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "mod tidy exits with error (not implemented)"
else
    ng "mod tidy should exit non-zero (got $rc)"
fi

# --- Test 13: mod unknown command exits with error ---
rc=0
$VELAC2 mod foobar 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "unknown subcommand exits with error"
else
    ng "unknown subcommand should exit non-zero (got $rc)"
fi

# --- Test 14: add prefix dep doesn't false-positive on longer name ---
cd "$TMPDIR" && rm -rf prefix_test && mkdir prefix_test && cd prefix_test
$VELAC2 mod init testpkg 2>/dev/null
$VELAC2 mod add @vela/http-server@1.0.0 2>/dev/null
# Now adding @vela/http should succeed (it's NOT a duplicate of @vela/http-server)
rc=0
$VELAC2 mod add @vela/http@0.9.0 2>/dev/null || rc=$?
if [ "$rc" -eq 0 ]; then
    # Verify both deps are present
    if grep -q '@vela/http-server' vela.mod && grep -q '@vela/http ' vela.mod; then
        ok "prefix dep @vela/http added alongside @vela/http-server"
    else
        ng "both deps should be in vela.mod"
        cat vela.mod
    fi
else
    ng "adding @vela/http should succeed when @vela/http-server exists (got $rc)"
fi

# --- Test 15: add dep to file without trailing newline ---
cd "$TMPDIR" && rm -rf noeol_test && mkdir noeol_test && cd noeol_test
printf '[project]\\nname = "test"\\n\\n[deps]' > vela.mod
rc=0
$VELAC2 mod add @vela/core@1.0.0 2>/dev/null || rc=$?
if [ "$rc" -eq 0 ]; then
    if grep -q '@vela/core' vela.mod; then
        # Verify [deps] is on its own line (not glued to dep)
        if grep -q '\\[deps\\]@' vela.mod; then
            ng "dep glued to [deps] header (missing newline)"
            cat vela.mod
        else
            ok "dep added to file without trailing newline"
        fi
    else
        ng "dep @vela/core not found in vela.mod"
        cat vela.mod
    fi
else
    ng "mod add should succeed on file without trailing newline (got $rc)"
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

vela_mod_test = rule(
    implementation = _vela_mod_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
