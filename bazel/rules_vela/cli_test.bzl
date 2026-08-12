# CLI test rule — verify compiler command-line flag behavior
#
# Runs the compiler with various flags and checks exit codes/output.

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_bootstrap_compiler_for_cross_target")

def _vela_cli_test_impl(ctx):
    # TD-OPT-05e phase 2b: this rule's generated script runs the compiler with
    # `--target x86_64-unknown-linux-gnu` (see the "--target changes triple"
    # check below), which the velac1-built bridge compiler must never receive.
    # It has no compiler_flags attribute, so the flag guard does not apply and
    # this is the right half of the pair. See
    # bazel/rules_vela/bootstrap_target_isolation.bzl.
    reject_bootstrap_compiler_for_cross_target(
        ctx.label.name,
        ctx.attr.compiler.label if ctx.attr.compiler else None,
    )
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    # Write test script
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

# Run command, assert exit 0 AND output matches pattern
check_ok() {{
    local desc="$1"; shift
    local pattern="$1"; shift
    local out rc=0
    out=$("$@" 2>&1) || rc=$?
    if [ "$rc" -ne 0 ]; then
        ng "$desc (exit $rc, expected 0)"
    elif echo "$out" | grep -q "$pattern"; then
        ok "$desc"
    else
        ng "$desc (pattern '$pattern' not found)"
    fi
}}

# Run command, assert exit non-zero AND NOT a signal (< 128)
check_err() {{
    local desc="$1"; shift
    local rc=0
    "$@" 2>/dev/null >/dev/null || rc=$?
    if [ "$rc" -eq 0 ]; then
        ng "$desc (exit 0, expected non-zero)"
    elif [ "$rc" -ge 128 ]; then
        ng "$desc (signal $((rc - 128)), expected clean error)"
    else
        ok "$desc"
    fi
}}

echo "=== vela CLI tests ==="

# --version
check_ok "--version" "vela" $VELAC2 --version

# --help
check_ok "--help" "Usage:" $VELAC2 --help

# -h alias
check_ok "-h" "Usage:" $VELAC2 -h

# no args → error exit
check_err "no-args exits non-zero" $VELAC2

# compile to stdout
cat > "$TMPDIR/cli_test.vl" << 'VELA'
fn main() void {{
    println("hello")
}}
VELA

check_ok "stdout output" "ModuleID" $VELAC2 "$TMPDIR/cli_test.vl"

# -o writes to file
$VELAC2 -o "$TMPDIR/cli_out.ll" "$TMPDIR/cli_test.vl" 2>/dev/null && \\
    grep -q 'ModuleID' "$TMPDIR/cli_out.ll" && ok "-o file output" || ng "-o file output"

# -o to unwritable path → clean error (not segfault)
check_err "-o bad path rejected" $VELAC2 -o "/nonexistent/path/out.ll" "$TMPDIR/cli_test.vl"

# --target changes triple
check_ok "--target" "x86_64-unknown-linux-gnu" $VELAC2 --target x86_64-unknown-linux-gnu "$TMPDIR/cli_test.vl"

# --emit llvm-ir (explicit, should work)
check_ok "--emit llvm-ir" "ModuleID" $VELAC2 --emit llvm-ir "$TMPDIR/cli_test.vl"

# --emit invalid → clean error
check_err "--emit invalid rejected" $VELAC2 --emit obj "$TMPDIR/cli_test.vl"

# unknown flag → clean error
check_err "unknown flag rejected" $VELAC2 --bogus "$TMPDIR/cli_test.vl"

# -o without arg → clean error
check_err "-o missing arg rejected" $VELAC2 -o

# --target without arg → clean error
check_err "--target missing arg rejected" $VELAC2 --target

# --emit without arg → clean error
check_err "--emit missing arg rejected" $VELAC2 --emit

# --typed-abi flag accepted and produces valid IR
check_ok "--typed-abi" "ModuleID" $VELAC2 --typed-abi "$TMPDIR/cli_test.vl"

# --typed-abi with --help shows flag in usage
check_ok "--typed-abi in help" "typed-abi" $VELAC2 --help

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

vela_cli_test = rule(
    implementation = _vela_cli_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
