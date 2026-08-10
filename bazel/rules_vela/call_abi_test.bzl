# TD-OPT-03 guard: no call site may disagree with its callee's declared
# LLVM signature inside the same module.
#
# Calling through a FunctionType that does not match the callee is UB in LLVM
# even under opaque pointers. It survives today only because `ptr` and the
# native word share a register class on x86-64/AArch64 and because most
# callees are `declare`-only, so no interprocedural pass can cross into them.
# LTO removes both of those tolerances.
#
# The check is a threshold, not a boolean, so it can be ratcheted: lower
# `max_mismatches` whenever a family is closed. A count *below* the threshold
# is reported (not failed) with a "ratchet it down" note.
#
# `link = True` llvm-links every input into a single module before scanning.
# That is what an LTO build actually sees, and it gives a very different --
# much larger -- number than the per-module scan, because linking replaces a
# self-consistent wrong `declare` with the real `define`. Do not present a
# per-module 0 as "this program's parameter ABI is clean"; see
# docs/stage2/TECH_DEBT.md TD-OPT-05 and the return-side twin
# //bazel/rules_vela:return_abi_test.bzl, from which this attribute is ported.
#
# See scripts/check_call_abi.py and docs/stage2/TECH_DEBT.md TD-OPT-03.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")
load("//bazel/toolchains/llvm:defs.bzl", "get_llvm_toolchain")

def _compile_srcs(ctx):
    """Compile each .vl src to .ll with the given compiler + flags."""
    outs = []
    for src in ctx.files.srcs:
        base = src.basename[:-3] if src.basename.endswith(".vl") else src.basename
        out = ctx.actions.declare_file("%s_abi/%s.ll" % (ctx.attr.name, base))
        args = [ctx.file.compiler.path, src.path, "--emit", "llvm-ir", "-o", out.path]
        args.extend(ctx.attr.compile_flags)
        ctx.actions.run_shell(
            inputs = [ctx.file.compiler, src],
            outputs = [out],
            command = '"$@"',
            arguments = args,
            mnemonic = "VelaCallAbiCompile",
            progress_message = "Compiling %s for call-ABI scan" % src.short_path,
        )
        outs.append(out)
    return outs

def _vela_call_abi_test_impl(ctx):
    scanner = ctx.file.scanner
    ll_files = _compile_srcs(ctx) + ctx.files.ll_srcs
    if not ll_files:
        fail("vela_call_abi_test needs at least one of srcs / ll_srcs")

    if ctx.attr.link:
        llvm = get_llvm_toolchain(ctx)
        if not llvm.llvm_link:
            fail("link = True needs llvm-link in the LLVM toolchain")
        linked = ctx.actions.declare_file(ctx.attr.name + "_linked.ll")
        ctx.actions.run_shell(
            inputs = ll_files,
            outputs = [linked],
            # -S keeps it textual so the scanner can read it. Paths go through
            # argv (`"$@"`), not a params file, so the module ORDER is bazel's
            # declared order -- and that matters: llvm-link keeps the first
            # definition it sees, so a different order gives a different (also
            # valid) mismatch count. See the t921_call_abi_linked comment.
            command = "{llvm_link} -S \"$@\" -o {out}".format(
                llvm_link = llvm.llvm_link,
                out = linked.path,
            ),
            arguments = [f.path for f in ll_files],
            mnemonic = "VelaCallAbiLink",
            progress_message = "Linking %d modules for call-ABI scan" % len(ll_files),
        )
        ll_files = [linked]

    # The scanner takes globs; feed it a directory we control so the test is
    # hermetic and does not depend on bazel-bin layout.
    listing = ctx.actions.declare_file(ctx.attr.name + "_lls.txt")
    ctx.actions.write(listing, "\n".join([f.short_path for f in ll_files]) + "\n")

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
WORK="${{TEST_TMPDIR:-./_call_abi_work}}/ll"
mkdir -p "$WORK"
i=0
while IFS= read -r f; do
    [ -n "$f" ] || continue
    i=$((i + 1))
    cp "$f" "$WORK/$(printf '%05d' $i)_$(basename "$f")"
done < "{listing}"

python3 "{scanner}" --glob "$WORK/*.ll" --max {max} --top {top}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        listing = listing.short_path,
        scanner = scanner.short_path,
        max = ctx.attr.max_mismatches,
        top = ctx.attr.top,
    ), is_executable = True)

    runfiles = ctx.runfiles(files = [scanner, listing] + ll_files)
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_call_abi_test = rule(
    implementation = _vela_call_abi_test_impl,
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
    attrs = {
        "compiler": attr.label(allow_single_file = True, cfg = "exec"),
        "srcs": attr.label_list(
            allow_files = [".vl"],
            doc = "Sources to compile with `compiler` and then scan.",
        ),
        "compile_flags": attr.string_list(
            default = [],
            doc = "Extra velac2 flags (e.g. [\"--test\"]).",
        ),
        "ll_srcs": attr.label_list(
            allow_files = [".ll"],
            doc = "Already-built .ll files (e.g. a vela_library target).",
        ),
        "link": attr.bool(
            default = False,
            doc = "llvm-link all inputs into one module first, i.e. measure " +
                  "what an LTO build sees rather than each module alone.",
        ),
        "max_mismatches": attr.int(
            mandatory = True,
            doc = "Ratchet threshold. Lower it whenever a family is closed.",
        ),
        "top": attr.int(default = 25),
        "scanner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_call_abi.py",
        ),
    },
)
