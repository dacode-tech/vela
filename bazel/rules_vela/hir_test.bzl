# HIR test rule — verify --emit hir and --dump-hir output
#
# Runs the compiler with --emit hir on test .vl files and checks output.

def _vela_hir_test_impl(ctx):
    compiler = ctx.file.compiler
    src = ctx.file.src
    basename = ctx.attr.name

    # Write test script
    script = ctx.actions.declare_file(basename + "_test.sh")
    script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
SRC="{src}"
PASS=0
FAIL=0

ok() {{
    echo "  PASS: $1"
    PASS=$((PASS + 1))
}}
ng() {{
    echo "  FAIL: $1 — $2"
    FAIL=$((FAIL + 1))
}}

echo "=== HIR test: {basename} ==="

# Run --emit hir and capture both stdout and stderr
OUT=$($VELAC2 --emit hir "$SRC" 2>&1) || {{
    ng "compiler exit" "non-zero exit code"
}}

# Check expected patterns from // HIR-EXPECT: comments
while IFS= read -r line; do
    pattern="${{line#*HIR-EXPECT: }}"
    if echo "$OUT" | grep -qF "$pattern"; then
        ok "pattern: $pattern"
    else
        ng "pattern: $pattern" "not found in output"
    fi
done < <(grep '// HIR-EXPECT:' "$SRC" || true)

# Check expected counts from // HIR-COUNT: decl=N comments
while IFS= read -r line; do
    spec="${{line#*HIR-COUNT: }}"
    key="${{spec%%=*}}"
    val="${{spec##*=}}"
    if [ "$key" = "decl" ]; then
        actual=$(echo "$OUT" | grep 'declarations:' | awk '{{print $NF}}')
        if [ "$actual" = "$val" ]; then
            ok "decl count = $val"
        else
            ng "decl count" "expected $val, got $actual"
        fi
    fi
done < <(grep '// HIR-COUNT:' "$SRC" || true)

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] || exit 1
echo "ALL PASS"
""".format(
        compiler = compiler.short_path,
        src = src.short_path,
        basename = basename,
    )

    ctx.actions.write(script, script_content, is_executable = True)

    runfiles = ctx.runfiles(files = [compiler, src])
    return [DefaultInfo(
        executable = script,
        runfiles = runfiles,
    )]

vela_hir_test = rule(
    implementation = _vela_hir_test_impl,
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
    },
)

def _vela_hir_dump_test_impl(ctx):
    compiler = ctx.file.compiler
    src = ctx.file.src
    basename = ctx.attr.name

    script = ctx.actions.declare_file(basename + "_test.sh")
    script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
SRC="{src}"
PASS=0
FAIL=0

ok() {{
    echo "  PASS: $1"
    PASS=$((PASS + 1))
}}
ng() {{
    echo "  FAIL: $1 — $2"
    FAIL=$((FAIL + 1))
}}

echo "=== HIR dump test: {basename} ==="

# Run --emit hir --dump-hir and capture both stdout and stderr
OUT=$($VELAC2 --emit hir --dump-hir "$SRC" 2>&1) || {{
    ng "compiler exit" "non-zero exit code"
}}

# Check expected dump lines from // HIR-DUMP: comments
while IFS= read -r line; do
    pattern="${{line#*HIR-DUMP: }}"
    if echo "$OUT" | grep -qF "$pattern"; then
        ok "dump: $pattern"
    else
        ng "dump: $pattern" "not found in output"
    fi
done < <(grep '// HIR-DUMP:' "$SRC" || true)

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] || exit 1
echo "ALL PASS"
""".format(
        compiler = compiler.short_path,
        src = src.short_path,
        basename = basename,
    )

    ctx.actions.write(script, script_content, is_executable = True)

    runfiles = ctx.runfiles(files = [compiler, src])
    return [DefaultInfo(
        executable = script,
        runfiles = runfiles,
    )]

vela_hir_dump_test = rule(
    implementation = _vela_hir_dump_test_impl,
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
    },
)
