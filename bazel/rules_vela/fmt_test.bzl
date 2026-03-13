# fmt test rule — verify vela fmt produces correct output
#
# Tests fmt --check (idempotency), write mode, edge cases.

def _vela_fmt_test_impl(ctx):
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

echo "=== velac2 fmt tests ==="

# --- Test 1: Format bad indentation ---
cat > "$TMPDIR/bad_indent.vl" << 'VELA'
fn main() void {{
      println("hello")
    println("world")
  }}
VELA
$VELAC2 fmt "$TMPDIR/bad_indent.vl" 2>/dev/null
EXPECTED='fn main() void {{
    println("hello")
    println("world")
}}'
ACTUAL=$(cat "$TMPDIR/bad_indent.vl")
# Compare without trailing newline
if echo "$ACTUAL" | head -4 | diff - <(echo "$EXPECTED") >/dev/null 2>&1; then
    ok "bad indentation fixed"
else
    ng "bad indentation not fixed"
    echo "    GOT: $(head -4 "$TMPDIR/bad_indent.vl")"
fi

# --- Test 2: Idempotency (fmt already-formatted file) ---
$VELAC2 fmt --check "$TMPDIR/bad_indent.vl" 2>/dev/null && ok "idempotent (check passes)" || ng "not idempotent"

# --- Test 3: Check mode detects unformatted ---
cat > "$TMPDIR/unformatted.vl" << 'VELA'
fn main() void {{
       println("bad")
  }}
VELA
rc=0
$VELAC2 fmt --check "$TMPDIR/unformatted.vl" 2>/dev/null || rc=$?
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ]; then
    ok "check detects unformatted"
else
    ng "check should exit non-zero for unformatted (got $rc)"
fi

# --- Test 4: Nested blocks ---
cat > "$TMPDIR/nested.vl" << 'VELA'
fn main() void {{
if true {{
if false {{
println("deep")
}}
}}
}}
VELA
$VELAC2 fmt "$TMPDIR/nested.vl" 2>/dev/null
if grep -q "^            println" "$TMPDIR/nested.vl"; then
    ok "nested blocks (3 levels = 12 spaces)"
else
    ng "nested blocks not properly indented"
    cat "$TMPDIR/nested.vl"
fi

# --- Test 5: Struct fields indented ---
cat > "$TMPDIR/struct.vl" << 'VELA'
struct Point {{
x: i32
y: i32
}}
VELA
$VELAC2 fmt "$TMPDIR/struct.vl" 2>/dev/null
if grep -q "^    x: i32" "$TMPDIR/struct.vl"; then
    ok "struct fields indented"
else
    ng "struct fields not indented"
    cat "$TMPDIR/struct.vl"
fi

# --- Test 6: Blank lines preserved (max one) ---
cat > "$TMPDIR/blanks.vl" << 'VELA'
fn a() void {{
    println("a")
}}



fn b() void {{
    println("b")
}}
VELA
$VELAC2 fmt "$TMPDIR/blanks.vl" 2>/dev/null
# Should have exactly one blank line between functions (not 3)
BLANK_COUNT=$(grep -c '^$' "$TMPDIR/blanks.vl" || true)
if [ "$BLANK_COUNT" -eq 1 ]; then
    ok "blank lines collapsed to one"
else
    ng "blank lines: expected 1, got $BLANK_COUNT"
fi

# --- Test 7: Double-format is stable ---
cp "$TMPDIR/blanks.vl" "$TMPDIR/blanks_copy.vl"
$VELAC2 fmt "$TMPDIR/blanks.vl" 2>/dev/null
if diff "$TMPDIR/blanks.vl" "$TMPDIR/blanks_copy.vl" >/dev/null 2>&1; then
    ok "double-format stable"
else
    ng "double-format changed output"
fi

# --- Test 8: Empty file gets single newline ---
: > "$TMPDIR/empty.vl"
$VELAC2 fmt "$TMPDIR/empty.vl" 2>/dev/null
ESIZE=$(wc -c < "$TMPDIR/empty.vl" | tr -d ' ')
if [ "$ESIZE" -eq 1 ]; then
    ok "empty file -> single newline"
else
    ng "empty file: expected 1 byte, got $ESIZE"
fi

# --- Test 9: Deep nesting (6 levels = 24 spaces) ---
cat > "$TMPDIR/deep.vl" << 'VELA'
fn main() void {{
if a {{
if b {{
if c {{
if d {{
if e {{
println("deep")
}}
}}
}}
}}
}}
}}
VELA
$VELAC2 fmt "$TMPDIR/deep.vl" 2>/dev/null
if grep -q "^                        println" "$TMPDIR/deep.vl"; then
    ok "deep nesting (6 levels = 24 spaces)"
else
    ng "deep nesting not properly indented"
    grep "println" "$TMPDIR/deep.vl"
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

vela_fmt_test = rule(
    implementation = _vela_fmt_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
