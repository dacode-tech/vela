# THE DIFFERENTIAL MASKER/LEXER ORACLE (TD-OPT-05u iteration 4).
#
# `scripts/vela_source_mask.py` is a Python transcription of
# `bootstrap/stage2/src/lexer/lexer.vl`, and three threshold-0 build gates run
# their patterns over its output. NINE fail-open holes have been found in that
# family of parsers, THREE of them in the masker itself. **EIGHT were found by
# review and THE SUITE NEVER CAUGHT ONE** -- because nothing in the tree ever ran
# the two side by side. Shape-by-shape closure is therefore the wrong mechanism: a
# fixture list can only hold shapes somebody has thought of, and the next hole is
# by definition not one of those. **THE NINTH WAS FOUND BY THIS TARGET, on its
# first run**: the char-literal branch, including `''`, `'` + newline + `'`,
# `'ab'` and `'\x41'`, none of which any of four review rounds had named, and
# reachable end to end on the real table. Counts of what each reverted hole
# produces are not restated anywhere -- re-derive them by reverting the branch and
# running the target, because two written-down ones had already rotted.
#
# This rule builds a program that drives the REAL lexer and a checker that
# compares its token spans against the masked buffer. The property, the corpus,
# the generated adversarial grid and the census are all in
# scripts/check_mask_lexer_oracle.py, which is canonical; the token dumper's
# output format and its extent derivation are in bootstrap/tests/tools/
# token_dump.vl, which is canonical for those. Neither is restated here -- a
# duplicated paragraph is what made four other comment blocks in this workstream
# ship a stale count. That warning was itself shipped inside copy 2 of 5 of a
# paragraph that was wrong in all five ("every one found by a human reading the
# masker", when two of the eight were), which is the strongest version of the
# argument it is making: the copies above this line are pointers, and the counts
# they used to carry now live once each at the place that can re-measure them.
#
# NOT A COMPILER CHANGE, AND THAT IS A CONSTRAINT RATHER THAN A PREFERENCE.
# `--emit` takes `llvm-ir|hir|mir|obj|asm`; there is no token mode and adding one
# would move `//bootstrap/stage2:compiler_ll`'s IR digest, which this task may
# not do. So the dumper is one new `.vl` FIXTURE compiled by velac1 and linked
# against `//bootstrap/stage2:stage2_lib` -- the archive built from `injected_ll`,
# i.e. from the very objects `compiler_ll` produces. The `Lexer` under test is
# therefore the one the compiler ships and not a second build of the same source.
# The compile/llc/link sequence below is vela_test's, minus the LTO branch and
# the EXPECT runner, because what has to happen after the link is a python
# checker over a corpus rather than a stdout comparison.
#
# WHY THE CORPUS IS AN EXPLICIT `srcs` LIST AND WHAT IT DOES NOT REACH. Bazel
# globs do not cross package boundaries, so the tree's tracked `.vl` are reachable
# only one glob per package. The instance in bootstrap/tests/BUILD.bazel passes the
# four large ones and enumerates exactly what is left over and which package each
# leftover belongs to -- the counts live there, at the instance, and not here.
# Adding filegroups to those packages is a wider edit than this change should
# make, so the whole-tree sweep is run by hand and recorded with the change.
# `min_files` is what keeps the difference honest: it is a MINIMUM, so a filegroup
# collapsing fails the gate while adding a test `.vl` needs no BUILD edit. Its
# value is DERIVED at the instance from the per-filegroup split, because a round
# number chosen for headroom let two of the four collapse silently.

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LINK_TIMEOUT", "LLC_TIMEOUT", "timeout_resolve")

# NOT `TEST_TIMEOUT_RESOLVE`, WHICH IS 60 s AND WAS ALREADY THE BINDING CAP.
# That constant is sized for "test binary execution" -- one compiled program
# doing one thing once. This runner spawns ONE PROCESS PER CORPUS PATH, ~3650 of
# them, so its wall time is process-creation bound and tracks whatever else the
# machine is doing: measured on one host in one session it ran 18-24 s when idle
# and was REPORTED by Bazel between 28 s and 74 s under load, on the same tree.
# A `timeout 60` against a 28-74 s spread is a coin-flip and not a margin, and
# losing it is the worst possible red -- a KILL, which says nothing at all about
# the masker and looks like a real failure. (The block this replaces called it an
# 11x margin, from a 26.5 s measurement against `medium`'s 300 s, and never
# noticed that the 60 s here was what actually applied.) 300 s is `size =
# "medium"`'s own cap, so the declared size and the enforced cap are now the same
# number instead of differing 5x. If this ever needs raising again, the thing to
# reconsider is the corpus, not the cap.
_ORACLE_TIMEOUT_RESOLVE = timeout_resolve(300)

def _vela_mask_lexer_oracle_test_impl(ctx):
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    basename = ctx.attr.name
    dumper = ctx.file.dumper
    compiler = ctx.file.compiler

    ll_out = ctx.actions.declare_file(basename + ".ll")
    compile_cmd = "{compiler} {src} > {out}".format(
        compiler = compiler.path,
        src = dumper.path,
        out = ll_out.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT +
                  COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd +
                  " 2>/dev/null || $_VELA_TMOUT " + compile_cmd,
        inputs = [dumper, compiler],
        outputs = [ll_out],
        mnemonic = "VelaTokenDumpCompile",
        progress_message = "Compile the token dumper %s" % dumper.short_path,
    )

    obj_out = ctx.actions.declare_file(basename + ".o")
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + LLC_TIMEOUT +
                  "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
                      llc = llvm.llc,
                      triple = triple_flag,
                      out = obj_out.path,
                      input = ll_out.path,
                  ),
        inputs = [ll_out],
        outputs = [obj_out],
        mnemonic = "VelaTokenDumpLlc",
        progress_message = "LLC the token dumper",
    )

    runtime_objs = []
    for rt in ctx.attr.runtime:
        runtime_objs.extend(rt[DefaultInfo].files.to_list())

    exe_out = ctx.actions.declare_file(basename + "_token_dump")
    link_detect = ('if [ "$(uname)" = "Darwin" ]; then ' +
                   '_VELA_GROUP_START="" _VELA_GROUP_END="" ' +
                   '_VELA_LINK_FLAGS="-Wl,-undefined,dynamic_lookup"; ' +
                   "else " +
                   '_VELA_GROUP_START="-Wl,--start-group" ' +
                   '_VELA_GROUP_END="-Wl,--end-group" ' +
                   '_VELA_LINK_FLAGS="-Wl,--unresolved-symbols=ignore-in-object-files"; ' +
                   "fi; ")
    link_parts = [llvm.clang, "-o", exe_out.path, "$_VELA_GROUP_START",
                  obj_out.path] + \
                 [o.path for o in runtime_objs] + \
                 ["$_VELA_GROUP_END", "$_VELA_LINK_FLAGS"]
    ctx.actions.run_shell(
        command = link_detect + LINK_TIMEOUT + " ".join(link_parts),
        inputs = [obj_out] + runtime_objs,
        outputs = [exe_out],
        # Same reason as vela_test's link: system linker access.
        use_default_shell_env = True,
        mnemonic = "VelaTokenDumpLink",
        progress_message = "Link the token dumper",
    )

    # An explicit file list rather than a recursive walk, for the reason
    # rt_typed_names_test.bzl gives: the runfiles tree layout is not a directory
    # the checker can portably discover.
    listing = ctx.actions.declare_file(basename + "_vls.txt")
    ctx.actions.write(
        listing,
        "\n".join([f.short_path for f in ctx.files.srcs]) + "\n",
    )

    script = ctx.actions.declare_file(basename + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{oracle}" --dumper "{dumper}" --file-list "{listing}" \
    --min-files {min_files} --expect-grid-census {census}
""".format(
        tmout_resolve = _ORACLE_TIMEOUT_RESOLVE,
        oracle = ctx.file.oracle.short_path,
        dumper = exe_out.short_path,
        listing = listing.short_path,
        min_files = ctx.attr.min_files,
        census = ctx.attr.expect_grid_census,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.oracle, exe_out, listing] +
                ctx.files.helpers + ctx.files.srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_mask_lexer_oracle_test = rule(
    implementation = _vela_mask_lexer_oracle_test_impl,
    test = True,
    attrs = {
        "dumper": attr.label(
            allow_single_file = [".vl"],
            default = "//bootstrap/tests:tools/token_dump.vl",
            doc = "The .vl harness that drives the real lexer. A test FIXTURE, " +
                  "not compiler source: it is linked against stage2_lib and " +
                  "adds nothing to any compiler's compilation unit.",
        ),
        "compiler": attr.label(
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            default = "//bootstrap/stage1:velac1",
            doc = "velac1, as for every other single-file .vl test. Which " +
                  "compiler builds the HARNESS is irrelevant to the oracle -- " +
                  "what it drives is the lexer inside `runtime`.",
        ),
        "runtime": attr.label_list(
            default = [
                "//bootstrap/stage2:stage2_lib",
                "//bootstrap/stage2:stage2_runtime_objs",
            ],
            doc = "stage2_lib is where the Lexer under test comes from, and it " +
                  "is built from the same :injected_ll as :compiler_ll -- so " +
                  "this is the shipped lexer, not a second build of its source.",
        ),
        "srcs": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "The tree corpus. See the rule comment for what it cannot " +
                  "reach and why `min_files` rather than an exact count.",
        ),
        "min_files": attr.int(
            mandatory = True,
            doc = "Fail if the corpus is smaller than this. A scanner that " +
                  "silently looks at less than it was meant to reports PASS " +
                  "over whatever it stopped seeing (P-LIVE-075). Mandatory " +
                  "because a default would be a number nobody chose.",
        ),
        "expect_grid_census": attr.int(
            mandatory = True,
            doc = "Non-whitespace bytes outside every code token that the " +
                  "masker leaves live, over the GENERATED grid -- the " +
                  "phantom/additive direction. Not a defect at any value, but " +
                  "a MOVE means the masker's or the lexer's idea of a " +
                  "literal's extent changed. The grid is generated by the " +
                  "checker, so this number depends on nothing else in the " +
                  "repo; the TREE census is reported and NOT pinned, because " +
                  "it moves whenever any .vl gains a raw string.",
        ),
        "oracle": attr.label(
            allow_single_file = True,
            default = "//scripts:check_mask_lexer_oracle.py",
        ),
        # The checker imports the masker from its own directory, so it has to
        # sit beside it in the runfiles tree. One file, so this is spelled
        # `helpers` for consistency with rt_typed_names_test.bzl rather than
        # `masker`; see that rule's note on why the two names both exist.
        "helpers": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)
