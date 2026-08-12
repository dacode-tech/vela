# Vela QEMU test rule for cross-compilation testing
#
# vela_qemu_test: compile .vl for a target triple, link with target runtime,
# run under QEMU (or wasmtime for WASM), check EXPECT comments.
#
# Supported targets:
#   avr     — qemu-system-avr -machine mega2560
#   riscv64 — qemu-system-riscv64 -machine virt (future)
#   wasm32  — wasmtime (future)
#
# Target toolchains (linker, QEMU) are system paths — same hermeticity
# limitation as the main build rules (deferred to D6).

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_bootstrap_compiler_for_cross_target")
load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LINK_TIMEOUT", "LLC_TIMEOUT", "TEST_MEMLIMIT", "TEST_TIMEOUT_RESOLVE")

def _vela_qemu_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler

    # TD-OPT-05e phase 2b. This rule is one of only two that link a crt0, and
    # the crt0s define @byte_at / @len with signatures the bridge compiler's
    # unguarded Pass 1c table contradicts. The bridge cannot express a
    # bare-metal guard, so the invariant is enforced here.
    reject_bootstrap_compiler_for_cross_target(ctx.label.name, ctx.attr.compiler.label)
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    target = ctx.attr.target
    basename = ctx.attr.name

    # --- Resolve target-specific parameters ---
    llc_extra_args = ""
    if target == "avr":
        triple = "avr-atmel-none"
        mcpu = "atmega2560"
        qemu_cmd = "qemu-system-avr"
        qemu_args = "-machine mega2560 -nographic -bios"
        qemu_timeout = "5"
    elif target == "riscv64":
        triple = "riscv64-unknown-elf"
        mcpu = "generic-rv64"
        llc_extra_args = " -code-model=medium"
        qemu_cmd = "qemu-system-riscv64"
        qemu_args = "-machine virt -nic none -nographic -bios"
        qemu_timeout = "5"
    elif target == "aarch64":
        triple = "aarch64-none-elf"
        mcpu = "generic"
        qemu_cmd = "qemu-system-aarch64"
        qemu_args = "-machine virt -cpu cortex-a72 -nic none -nographic -kernel"
        qemu_timeout = "5"
    elif target == "arm32":
        triple = "armv7-none-eabi"
        mcpu = "cortex-a15"
        qemu_cmd = "qemu-system-arm"
        qemu_args = "-machine virt -cpu cortex-a15 -nic none -nographic -kernel"
        qemu_timeout = "5"
    elif target == "x86_64":
        triple = "x86_64-unknown-linux-gnu"
        mcpu = "generic"
        qemu_cmd = "qemu-x86_64"
        qemu_args = ""
        qemu_timeout = "5"
    else:
        fail("Unsupported target: %s. Supported: avr, riscv64, aarch64, arm32, x86_64" % target)

    # --- Step 1: .vl → .ll (velac2 --target) ---
    ll_out = ctx.actions.declare_file(basename + ".ll")
    extra_flags = " ".join(ctx.attr.compiler_flags) if ctx.attr.compiler_flags else ""
    compile_cmd = "{compiler} --target {triple} {flags} {src} > {out}".format(
        compiler = compiler.path,
        triple = triple,
        flags = extra_flags,
        src = src.path,
        out = ll_out.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd + " 2>/dev/null || $_VELA_TMOUT " + compile_cmd,
        inputs = [src, compiler],
        outputs = [ll_out],
        mnemonic = "VelaQemuCompile",
        progress_message = "Cross-compile %s → %s" % (src.short_path, target),
    )

    # --- Step 2: compile runtime .ll → .o ---
    runtime_objs = []
    for rt in ctx.attr.runtime:
        for rt_file in rt[DefaultInfo].files.to_list():
            rt_obj = ctx.actions.declare_file(basename + "_" + rt_file.basename.replace(".ll", ".o"))
            rt_llc_cmd = "{llc} -mtriple={triple} -mcpu={mcpu}{extra} -filetype=obj -O2 -o {out} {input}".format(
                llc = llvm.llc,
                triple = triple,
                mcpu = mcpu,
                extra = llc_extra_args,
                out = rt_obj.path,
                input = rt_file.path,
            )
            ctx.actions.run_shell(
                command = COMPILE_MEMLIMIT + LLC_TIMEOUT + rt_llc_cmd,
                inputs = [rt_file],
                outputs = [rt_obj],
                mnemonic = "VelaQemuRtLlc",
                progress_message = "LLC runtime %s → %s" % (rt_file.short_path, target),
            )
            runtime_objs.append(rt_obj)

    # --- Step 3: .ll → .o (test source) ---
    obj_out = ctx.actions.declare_file(basename + ".o")
    llc_cmd = "{llc} -mtriple={triple} -mcpu={mcpu}{extra} -filetype=obj -O2 -o {out} {input}".format(
        llc = llvm.llc,
        triple = triple,
        mcpu = mcpu,
        extra = llc_extra_args,
        out = obj_out.path,
        input = ll_out.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + LLC_TIMEOUT + llc_cmd,
        inputs = [ll_out],
        outputs = [obj_out],
        mnemonic = "VelaQemuLlc",
        progress_message = "LLC %s → %s" % (basename, target),
    )

    # --- Step 4: link → .elf ---
    elf_out = ctx.actions.declare_file(basename + ".elf")
    link_skip = ctx.actions.declare_file(basename + ".link_skip.txt")
    link_objs = [obj.path for obj in runtime_objs] + [obj_out.path]
    linker_script_flag = ""
    if ctx.file.linker_script:
        linker_script_flag = " --linker-script '" + ctx.file.linker_script.path + "'"
    link_inputs = runtime_objs + [obj_out, compiler]
    if ctx.file.linker_script:
        link_inputs.append(ctx.file.linker_script)
    link_full_cmd = """\
rm -f '{skip}'
if {timeout}'{compiler}' --link '{out}' --target {triple}{script} {objs} 2>'{skip}'; then
    : > '{skip}'
else
    rc=$?
    if [ "$rc" = "99" ]; then
        echo "vela --link: linker not found" > '{skip}'
        : > '{out}'
    else
        cat '{skip}' >&2
        exit "$rc"
    fi
fi
""".format(
        timeout = LINK_TIMEOUT,
        compiler = compiler.path,
        out = elf_out.path,
        triple = triple,
        script = linker_script_flag,
        objs = " ".join(["'" + obj + "'" for obj in link_objs]),
        skip = link_skip.path,
    )

    ctx.actions.run_shell(
        command = link_full_cmd,
        inputs = link_inputs,
        outputs = [elf_out, link_skip],
        use_default_shell_env = True,
        execution_requirements = {"no-sandbox": "1"},
        mnemonic = "VelaQemuLink",
        progress_message = "Link %s → %s ELF" % (basename, target),
    )

    # --- Step 5: test runner script ---
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

# Expand PATH to find cross-compilation tools (QEMU, avr-ld, etc.)
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"

SRC="{src}"
ELF="{elf}"
LINK_SKIP="{link_skip}"
QEMU="{qemu_cmd}"
TIMEOUT="{qemu_timeout}"

# Skip cleanly when the target linker is not installed (link.vl exits 99 for
# that sentinel case, then the action rewrites LINK_SKIP to a stable reason).
if [ -s "$LINK_SKIP" ]; then
    REASON=$(cat "$LINK_SKIP")
    echo "SKIP: {name} ($REASON)"
    exit 0
fi

# NOTE: Bazel will cache the empty .elf "skip" output until inputs change.
# Installing the linker after a skip requires `bazel clean` or modifying the
# test source/runtime to invalidate the cache. A proper fix would resolve
# linkers via repository_rule at workspace init time. Tracked separately.

# Check if QEMU is available
if ! command -v "$QEMU" &>/dev/null; then
    echo "SKIP: {name} ($QEMU not found)"
    exit 0
fi

# Extract expected output from EXPECT comments
EXPECTED=$(grep '// EXPECT:' "$SRC" | sed 's/.*EXPECT: //' || true)

if [ -z "$EXPECTED" ]; then
    echo "FAIL: {name} (no EXPECT lines in test)"
    exit 1
fi

# Run under QEMU with output capture
OUTFILE=$(mktemp)
trap "rm -f $OUTFILE" EXIT
QEMU_ARGS="{qemu_args}"
if [ -z "$QEMU_ARGS" ]; then
    # User-mode emulation: stdout goes directly to file
    timeout "$TIMEOUT" $QEMU "$ELF" > "$OUTFILE" 2>/dev/null || true
else
    # System emulation: -nographic sends serial to stdout, -monitor none
    # suppresses QEMU monitor. Capture stdout to file.
    timeout "$TIMEOUT" $QEMU $QEMU_ARGS "$ELF" \\
        -monitor none \\
        > "$OUTFILE" 2>/dev/null || true
fi
ACTUAL=$(cat "$OUTFILE" | tr -d '\\r' | sed '/^$/d')

if [ "$EXPECTED" = "$ACTUAL" ]; then
    echo "PASS: {name}"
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
            link_skip = link_skip.short_path,
            name = ctx.attr.name,
            qemu_cmd = qemu_cmd,
            qemu_args = qemu_args,
            qemu_timeout = qemu_timeout,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [src, elf_out, link_skip])

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_qemu_test = rule(
    implementation = _vela_qemu_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela test source file",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary",
        ),
        "target": attr.string(
            mandatory = True,
            doc = "Target architecture: avr, riscv64, aarch64, arm32, x86_64",
        ),
        "runtime": attr.label_list(
            default = [],
            doc = "Target-specific runtime .ll files (e.g., avr_crt0.ll)",
        ),
        "linker_script": attr.label(
            default = None,
            allow_single_file = [".ld"],
            doc = "Linker script for target",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags for velac2",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)
