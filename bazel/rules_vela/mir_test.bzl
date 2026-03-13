# MIR test rule — verify --emit mir and --dump-mir output
#
# Runs the compiler with --emit mir on test .vl files and checks output.

def _vela_mir_test_impl(ctx):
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

echo "=== MIR test: {basename} ==="

# Run --emit mir --dump-mir and capture both stdout and stderr
OUT=$($VELAC2 --emit mir --dump-mir "$SRC" 2>&1) || {{
    ng "compiler exit" "non-zero exit code"
}}

# Check expected patterns from // MIR-EXPECT: comments
while IFS= read -r line; do
    pattern="${{line#*MIR-EXPECT: }}"
    if echo "$OUT" | grep -qF "$pattern"; then
        ok "pattern: $pattern"
    else
        ng "pattern: $pattern" "not found in output"
    fi
done < <(grep '// MIR-EXPECT:' "$SRC" || true)

# Check expected counts from // MIR-COUNT: fn=N comments
while IFS= read -r line; do
    spec="${{line#*MIR-COUNT: }}"
    key="${{spec%%=*}}"
    val="${{spec##*=}}"
    if [ "$key" = "fn" ]; then
        actual=$(echo "$OUT" | grep 'functions:' | awk '{{print $NF}}')
        if [ "$actual" = "$val" ]; then
            ok "fn count = $val"
        else
            ng "fn count" "expected $val, got $actual"
        fi
    elif [ "$key" = "blocks" ]; then
        actual=$(echo "$OUT" | grep 'total blocks:' | awk '{{print $NF}}')
        if [ "$actual" = "$val" ]; then
            ok "block count = $val"
        else
            ng "block count" "expected $val, got $actual"
        fi
    elif [ "$key" = "stmts" ]; then
        actual=$(echo "$OUT" | grep 'total statements:' | awk '{{print $NF}}')
        if [ "$actual" = "$val" ]; then
            ok "stmt count = $val"
        else
            ng "stmt count" "expected $val, got $actual"
        fi
    fi
done < <(grep '// MIR-COUNT:' "$SRC" || true)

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

vela_mir_test = rule(
    implementation = _vela_mir_test_impl,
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
