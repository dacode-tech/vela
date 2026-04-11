# Vela AVR bare-metal test rule for Bazel
#
# vela_avr_test: compile .vl → LLVM IR → AVR object → ELF → run in QEMU
#
# Pipeline:
#   1. velac1: .vl → .ll (LLVM IR)
#   2. llc:    .ll → .o  (AVR object, -march=avr -mcpu=atmega2560)
#   3. avr-as: crt.S → crt.o (startup code)
#   4. llc:    uart.ll → uart.o (runtime)
#   5. avr-ld: crt.o + uart.o + main.o → .elf (with linker script)
#   6. qemu-system-avr: run ELF, capture serial, check EXPECT comments
#
# NOTE: avr-binutils and qemu-system-avr must be installed on host.
# This is bare-metal — no libc, no OS, no heap. Pure Vela.

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE")

def _vela_avr_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    basename = ctx.attr.name
    mcpu = ctx.attr.mcpu

    # Step 1: .vl → .ll (velac1 compiles to host-style IR)
    ll_out = ctx.actions.declare_file(basename + ".ll")
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT {compiler} {src} > {out} 2>/dev/null || $_VELA_TMOUT {compiler} {src} > {out}".format(
            compiler = compiler.path,
            src = src.path,
            out = ll_out.path,
        ),
        inputs = [src, compiler],
        outputs = [ll_out],
        mnemonic = "VelaAvrCompile",
        progress_message = "AVR compile %s" % src.short_path,
    )

    # Step 2: Patch IR for AVR target (i64 → i16, add target triple, fix calling conventions)
    patched_ll = ctx.actions.declare_file(basename + "_avr.ll")
    patcher = ctx.file._patcher
    ctx.actions.run_shell(
        command = "python3 {patcher} {src} {out}".format(
            patcher = patcher.path,
            src = ll_out.path,
            out = patched_ll.path,
        ),
        inputs = [ll_out, patcher],
        outputs = [patched_ll],
        mnemonic = "VelaAvrPatch",
        progress_message = "AVR patch %s" % basename,
    )

    # Step 3: .ll → .o (AVR)
    obj_out = ctx.actions.declare_file(basename + ".o")
    ctx.actions.run_shell(
        command = "{llc} -march=avr -mcpu={mcpu} -filetype=obj -O2 -o {out} {input}".format(
            llc = llvm.llc,
            mcpu = mcpu,
            out = obj_out.path,
            input = patched_ll.path,
        ),
        inputs = [patched_ll],
        outputs = [obj_out],
        mnemonic = "VelaAvrLlc",
        progress_message = "AVR LLC %s" % basename,
    )

    # Step 4: Assemble CRT
    crt_src = ctx.file.crt
    crt_obj = ctx.actions.declare_file(basename + "_crt.o")
    ctx.actions.run_shell(
        command = "export PATH=$PATH:/opt/homebrew/bin:/usr/local/bin && avr-as -mmcu={mcpu} -o {out} {src}".format(
            mcpu = mcpu,
            out = crt_obj.path,
            src = crt_src.path,
        ),
        inputs = [crt_src],
        outputs = [crt_obj],
        use_default_shell_env = True,
        mnemonic = "VelaAvrCrt",
        progress_message = "AVR CRT %s" % basename,
    )

    # Step 5: Compile UART runtime .ll → .o
    uart_src = ctx.file.uart_runtime
    uart_obj = ctx.actions.declare_file(basename + "_uart.o")
    ctx.actions.run_shell(
        command = "{llc} -march=avr -mcpu={mcpu} -filetype=obj -O2 -o {out} {input}".format(
            llc = llvm.llc,
            mcpu = mcpu,
            out = uart_obj.path,
            input = uart_src.path,
        ),
        inputs = [uart_src],
        outputs = [uart_obj],
        mnemonic = "VelaAvrUartLlc",
        progress_message = "AVR UART %s" % basename,
    )

    # Step 6: Link → ELF
    elf_out = ctx.actions.declare_file(basename + ".elf")
    ld_script = ctx.file.linker_script
    ctx.actions.run_shell(
        command = "export PATH=$PATH:/opt/homebrew/bin:/usr/local/bin && avr-ld -m avr6 -T {ld} -o {out} {crt} {uart} {main}".format(
            ld = ld_script.path,
            out = elf_out.path,
            crt = crt_obj.path,
            uart = uart_obj.path,
            main = obj_out.path,
        ),
        inputs = [ld_script, crt_obj, uart_obj, obj_out],
        outputs = [elf_out],
        use_default_shell_env = True,
        mnemonic = "VelaAvrLink",
        progress_message = "AVR link %s" % basename,
    )

    # Step 7: Test runner — QEMU AVR with serial capture
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    timeout_secs = ctx.attr.qemu_timeout
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"

SRC="{src}"
ELF="{elf}"
TIMEOUT={timeout}

# Extract expected output from EXPECT comments
EXPECTED=$(grep '// EXPECT:' "$SRC" | sed 's/.*EXPECT: //' || true)

if [ -z "$EXPECTED" ]; then
    echo "FAIL: {name} — no EXPECT comments found"
    exit 1
fi

# Run in QEMU AVR with serial output capture
SERIAL_OUT=$(mktemp)
trap 'rm -f "$SERIAL_OUT"' EXIT

timeout "$TIMEOUT" qemu-system-avr \\
    -machine mega2560 \\
    -bios "$ELF" \\
    -chardev file,id=ser0,path="$SERIAL_OUT" \\
    -serial chardev:ser0 \\
    -monitor none \\
    -nographic \\
    2>/dev/null || true

# Strip trailing newlines for comparison
ACTUAL=$(cat "$SERIAL_OUT" | tr -d '\\r' | sed '/^$/d')

if [ "$EXPECTED" = "$ACTUAL" ]; then
    echo "PASS: {name} (AVR bare-metal via QEMU)"
    exit 0
else
    echo "FAIL: {name}"
    echo "Expected:"
    echo "$EXPECTED"
    echo "Actual:"
    echo "$ACTUAL"
    exit 1
fi
""".format(
            src = src.short_path,
            elf = elf_out.short_path,
            timeout = timeout_secs,
            name = ctx.attr.name,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [src, elf_out])

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_avr_test = rule(
    implementation = _vela_avr_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file with // EXPECT: comments",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary (velac1)",
        ),
        "crt": attr.label(
            mandatory = True,
            allow_single_file = [".S"],
            doc = "AVR CRT startup assembly",
        ),
        "uart_runtime": attr.label(
            mandatory = True,
            allow_single_file = [".ll"],
            doc = "AVR UART runtime LLVM IR",
        ),
        "linker_script": attr.label(
            mandatory = True,
            allow_single_file = [".ld"],
            doc = "AVR linker script",
        ),
        "_patcher": attr.label(
            default = "//bootstrap/avr:vela_avr_patch.py",
            allow_single_file = True,
            doc = "Python IR patcher for AVR target",
        ),
        "mcpu": attr.string(
            default = "atmega2560",
            doc = "AVR MCU target (default: atmega2560)",
        ),
        "qemu_timeout": attr.int(
            default = 5,
            doc = "QEMU execution timeout in seconds",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)
