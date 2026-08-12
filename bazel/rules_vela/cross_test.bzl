# Cross-compilation test rule — verify compiler can target multiple architectures
#
# Tests --emit obj and --emit asm with various target triples.
# Checks that output files are non-empty and contain target-specific markers.

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_bootstrap_compiler_for_cross_target")

def _vela_cross_test_impl(ctx):
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    # TD-OPT-05e phase 2b: this rule passes `--target` to the compiler, which
    # the velac1-built bridge compiler must never receive -- its Pass 1c table
    # declares host runtime signatures unconditionally. See
    # bazel/rules_vela/bootstrap_target_isolation.bzl.
    reject_bootstrap_compiler_for_cross_target(ctx.label.name, ctx.attr.compiler.label)

    script = ctx.actions.declare_file(basename + "_test.sh")
    script_content = """#!/bin/bash
set -eu
VELAC2="{compiler}"
TMPDIR="${{TEST_TMPDIR:-/tmp}}/{basename}"
mkdir -p "$TMPDIR"

PASS=0
FAIL=0

cat > "$TMPDIR/cross.vl" << 'VELA'
fn add(a: i64, b: i64) i64 {{
    return a + b
}}
fn main() void {{
    const x = add(1, 2)
}}
fn println(s: string) void
VELA

run_test() {{
    local name="$1" target="$2" emit="$3" check="$4"
    local out="$TMPDIR/out_${{name}}"
    if "$VELAC2" --target "$target" --emit "$emit" -o "$out" "$TMPDIR/cross.vl" 2>/dev/null; then
        if [ -s "$out" ]; then
            if grep -q "$check" "$out" 2>/dev/null || file "$out" 2>/dev/null | grep -q "$check"; then
                echo "  PASS: $name"
                PASS=$((PASS + 1))
                return
            fi
        fi
    fi
    echo "  FAIL: $name"
    FAIL=$((FAIL + 1))
}}

echo "=== velac2 cross-compilation tests ==="

# ARM64 object
run_test "arm64_obj" "arm64-apple-macosx14.0.0" "obj" "arm64"

# ARM64 assembly
run_test "arm64_asm" "arm64-apple-macosx14.0.0" "asm" "stp"

# x86-64 assembly
run_test "x86_asm" "x86_64-unknown-linux-gnu" "asm" "pushq"

# WASM32 assembly
run_test "wasm32_asm" "wasm32-unknown-wasi" "asm" "functype"

# AVR assembly
run_test "avr_asm" "avr-atmel-none" "asm" "push"

# RISC-V 64 assembly
run_test "riscv64_asm" "riscv64-unknown-elf" "asm" "addi"

# Negative: invalid target should fail with non-zero exit
if "$VELAC2" --target mips-unknown-linux --emit asm -o "$TMPDIR/out_bad" "$TMPDIR/cross.vl" 2>/dev/null; then
    echo "  FAIL: bad_target (expected failure, got exit 0)"
    FAIL=$((FAIL + 1))
else
    echo "  PASS: bad_target"
    PASS=$((PASS + 1))
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] || exit 1
echo "ALL PASS"
""".format(compiler = compiler.short_path, basename = basename)

    ctx.actions.write(script, script_content, is_executable = True)

    runfiles = ctx.runfiles(files = [compiler])
    return [DefaultInfo(
        executable = script,
        runfiles = runfiles,
    )]

vela_cross_test = rule(
    implementation = _vela_cross_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
        ),
    },
)
