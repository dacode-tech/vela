# TD-OPT-04 guard: no call site may disagree with its callee's declared LLVM
# RETURN type.
#
# The return-side twin of //bazel/rules_vela:call_abi_test.bzl (TD-OPT-03,
# which covers the parameters). Same UB: calling through a FunctionType that
# does not match the callee is undefined in LLVM even under opaque pointers, and
# `ptr` vs the native word is invisible at -O0 on x86-64/AArch64 because they
# share a register class.
#
# THREE thresholds, all ratchets. Read these carefully -- they measure
# different things and only one of them can answer "which side is wrong".
#
#   max_mismatches      INTRA-MODULE. Within one module, a direct `call` whose
#                       result type disagrees with the callee's own
#                       `define`/`declare` in that same module.
#
#   max_declvsdef       INTRA-MODULE. A name that has BOTH a `declare` and a
#                       `define` in the SAME module with different return
#                       types. Rare but unambiguous.
#                       *** This does NOT resolve a declaration against a
#                       `define` in another module. It cannot: scan_module
#                       builds its table per file. An earlier version of this
#                       comment claimed otherwise and it was false -- in
#                       compiler_ll, @Type.Void has 361 `declare ptr` and 1
#                       `define weak ptr` with no module carrying both, so
#                       this threshold is structurally unable to fire for the
#                       very family TD-OPT-04 closed. ***
#
#   max_xmodule_wrong   CROSS-MODULE, and the only one that answers "the
#                       declaration is the wrong side". For each name it
#                       compares the return type of its real `define`s against
#                       what `declare`s claim, across every scanned module.
#                       This is the check whose absence caused TD-OPT-03's
#                       first triage to be inverted -- following it would have
#                       created 3331 new mismatches. Only meaningful over a
#                       corpus that is one program: over a directory of
#                       independent test files, unrelated `fail`/`add`/`check`
#                       definitions collide and the verdict is noise. Leave it
#                       negative (disabled) for such corpora.
#
# A count *below* a threshold is reported, not failed, with a "ratchet it down"
# note. Lower the number whenever a family is closed; never raise it silently.
#
# `link = True` llvm-links every input into a single module before scanning.
# That is what an LTO build actually sees, and it gives a very different --
# much larger -- number than the per-module scan, because linking replaces a
# self-consistent wrong `declare` with the real `define`. Do not present a
# per-module 0 as "this program's return ABI is clean"; see
# docs/stage2/TECH_DEBT.md TD-OPT-04.
#
# See scripts/check_return_abi.py and docs/stage2/TECH_DEBT.md TD-OPT-04.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")
load("//bazel/toolchains/llvm:defs.bzl", "get_llvm_toolchain")

def _compile_srcs(ctx):
    """Compile each .vl src to .ll with the given compiler + flags."""
    outs = []
    for src in ctx.files.srcs:
        base = src.basename[:-3] if src.basename.endswith(".vl") else src.basename
        out = ctx.actions.declare_file("%s_rabi/%s.ll" % (ctx.attr.name, base))
        args = [ctx.file.compiler.path, src.path, "--emit", "llvm-ir", "-o", out.path]
        args.extend(ctx.attr.compile_flags)
        ctx.actions.run_shell(
            inputs = [ctx.file.compiler, src],
            outputs = [out],
            command = '"$@"',
            arguments = args,
            mnemonic = "VelaReturnAbiCompile",
            progress_message = "Compiling %s for return-ABI scan" % src.short_path,
        )
        outs.append(out)
    return outs

def _vela_return_abi_test_impl(ctx):
    scanner = ctx.file.scanner
    ll_files = _compile_srcs(ctx) + ctx.files.ll_srcs
    if not ll_files:
        fail("vela_return_abi_test needs at least one of srcs / ll_srcs")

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
            # valid) mismatch count. See the t941_return_abi_linked comment.
            command = "{llvm_link} -S \"$@\" -o {out}".format(
                llvm_link = llvm.llvm_link,
                out = linked.path,
            ),
            arguments = [f.path for f in ll_files],
            mnemonic = "VelaReturnAbiLink",
            progress_message = "Linking %d modules for return-ABI scan" % len(ll_files),
        )
        ll_files = [linked]

    # The scanner takes globs; feed it a directory we control so the test is
    # hermetic and does not depend on bazel-bin layout.
    listing = ctx.actions.declare_file(ctx.attr.name + "_lls.txt")
    ctx.actions.write(listing, "\n".join([f.short_path for f in ll_files]) + "\n")

    thresholds = ""
    if ctx.attr.max_declvsdef >= 0:
        thresholds += " --max-declvsdef %d" % ctx.attr.max_declvsdef
    if ctx.attr.max_xmodule_wrong >= 0:
        thresholds += " --max-xmodule-wrong %d" % ctx.attr.max_xmodule_wrong

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
WORK="${{TEST_TMPDIR:-./_return_abi_work}}/ll"
mkdir -p "$WORK"
i=0
while IFS= read -r f; do
    [ -n "$f" ] || continue
    i=$((i + 1))
    cp "$f" "$WORK/$(printf '%05d' $i)_$(basename "$f")"
done < "{listing}"

python3 "{scanner}" --glob "$WORK/*.ll" --max {max} --top {top}{thresholds}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        listing = listing.short_path,
        scanner = scanner.short_path,
        max = ctx.attr.max_mismatches,
        top = ctx.attr.top,
        thresholds = thresholds,
    ), is_executable = True)

    # `deps` is NOT optional bookkeeping: check_return_abi.py imports its
    # tokenisers from check_call_abi.py at module load. Without it the test
    # passes today only because Bazel symlinks `scripts/check_return_abi.py`
    # into runfiles and CPython resolves the script directory through that
    # symlink into the real source tree. Any strategy that materialises copies
    # instead (RBE, a copying sandbox) turns all three t941 targets into an
    # ImportError.
    runfiles = ctx.runfiles(files = [scanner, listing] + ll_files + ctx.files.deps)
    return [DefaultInfo(executable = script, runfiles = runfiles)]

_COMMON_ATTRS = {
    "scanner": attr.label(
        allow_single_file = True,
        default = "//scripts:check_return_abi.py",
    ),
    "deps": attr.label_list(
        allow_files = [".py"],
        default = ["//scripts:check_call_abi.py"],
        doc = "Modules the scanner imports at load time. Must be in runfiles.",
    ),
}

vela_return_abi_test = rule(
    implementation = _vela_return_abi_test_impl,
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
    attrs = dict(_COMMON_ATTRS, **{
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
            doc = "Ratchet: intra-module return mismatches.",
        ),
        "max_declvsdef": attr.int(
            default = -1,
            doc = "Ratchet: declare-vs-define disagreements WITHIN one " +
                  "module. Negative disables. Not a cross-module check.",
        ),
        "max_xmodule_wrong": attr.int(
            default = -1,
            doc = "Ratchet: names whose `declare`s disagree with their real " +
                  "`define` across the scanned set. Negative disables. Only " +
                  "meaningful when the corpus is a single program.",
        ),
        "top": attr.int(default = 25),
    }),
)

# ---------------------------------------------------------------------------
# Self-test for the scanner itself.
#
# `t941_return_abi_compiler_ll` runs at threshold 0 over ordinary compiler IR,
# so a false positive in the scanner breaks the build on innocent code. That is
# not hypothetical: this scanner reported phantom mismatches from a `;`
# comment, a `c"..."` string constant and a `!"..."` metadata string before
# `strip_ir_noise` handled all three, and a `/* */` block comment previously
# broke check_field_getter the same way.
#
# It also pins the opposite failure -- a silent drop that turns the ratchet
# into a no-op -- by asserting a real mismatch in every coercibility bucket and
# every exit-status direction for all three thresholds.
#
# Fixtures are inline in the runner, so unlike the struct-lit and field-getter
# self-tests this rule needs no `fixtures` attribute or filegroup.
# ---------------------------------------------------------------------------

def _vela_return_abi_checker_test_impl(ctx):
    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{runner}" "{scanner}"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        runner = ctx.file.runner.short_path,
        scanner = ctx.file.scanner.short_path,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.runner, ctx.file.scanner] + ctx.files.deps,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_return_abi_checker_test = rule(
    implementation = _vela_return_abi_checker_test_impl,
    test = True,
    attrs = dict(_COMMON_ATTRS, **{
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_return_abi_selftest.py",
        ),
    }),
)
