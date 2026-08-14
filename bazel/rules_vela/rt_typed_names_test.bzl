# TD-OPT-05c guard: the bridge's Pass 1c runtime-signature table
# (bootstrap/stage2/bridge/codegen/typed_abi_rt.vl) asserts a signature for a
# list of names with no reference to the source it is compiling, and EMITS the
# declaration, so `codegen_fn_decl` keeps it instead of rebuilding it all-i64.
# That is what closes the cross-module return-ABI mismatches counted by
# //bootstrap/stage2:t941_return_abi_linked -- and it is a claim about names
# that nothing else in the build re-checks.
#
# Two rot modes, both silent in review:
#   * a registered name gains a real DEFINITION in the sources the bridge
#     compiles -> `define void @f` with `ret i64 0` in it. llc rejects that, but
#     hours later and in someone else's IR;
#   * a registered VOID name gets DECLARED with some other return type. Only
#     `print`/`println`/`eprint`/`eprintln` are not prefix-reserved, and they
#     are exactly the names a future stdlib module might legitimately re-spell.
#
# TD-OPT-05i asked for a fixture for `rt_declared_ret_ty`'s fallback whitelist
# and this is NOT that; the whitelist arms are still unpinned. TD-OPT-05c
# widened that gap -- `rt_call_name`'s `void -> ""` arm is equally unpinned, and
# per P-LIVE-070 a regression in it is invisible to `bazel build`. This gate
# covers the TABLE, which is the half that can rot from an edit somewhere else.
#
# SCAN THE SUPERSET, DELIBERATELY. P-LIVE-069's rule is that a guard whose
# invariant is "does this ONE link collide?" must take the exact vela_library
# source set, or it invents false positives from files that are never linked
# together. This guard's invariant is not about a link: it is "for ANY file the
# bridge compiler is ever handed, no definition shadows the table". Grepping
# every `compiler = ":velac2_bootstrap"` in the tree gives SIX independently
# drifting source lists (tier2 and tier3 are two, not one) plus one probe. The
# sizes below are each LIST's size, not a glob over its directory:
#     _COMPILER_LL_SRCS                     src/**              316 files
#     _STDLIB_MODULES                       src/stdlib/*         30 -- a SUBSET
#                                           of the above; do not add them
#     compiler_ll_json_tier2                src/**/tier2          6
#     compiler_ll_json_tier3                src/**/tier3          3
#     the prof_* singletons                 src/stdlib/prof_*     5
#     _RUNTIME_HEADERS (15) + three         runtime/*.vl         18 per config
#       one-file `select()`s                                    (26 distinct
#                                                                across branches)
#     //bootstrap/tests:bootstrap_chain     an arbitrary user program
#                                           (stage0/t001_int_arith.vl)
# Src-side union: 330 under the default json tier (331 counting tier0/parse.vl,
# which the `:json_tier_0` branch does hand to compiler_ll), out of the 338
# `src/**/*.vl` in the tree -- the 7 `tui/*` files are the only ones no
# configuration compiles.
#
# The glob is `src/** + bridge/** + runtime/**` = 338 + 16 + 35 = 389, a
# superset of all six lists under every configuration. This is the canonical
# statement of the glob size -- TECH_DEBT.md points here -- so it is the one
# that must not rot; re-measure the parts, do not copy them.
#
# Bridge-file history, because that term is the one that has moved: 13 -> 14 on
# 2026-08-11 (TD-OPT-05e phase 1 added bridge/codegen/local_fn_defs.vl), 14 ->
# 15 on 2026-08-11 (TD-OPT-05h added bridge/codegen/codegen_passes.vl), 15 -> 16
# on 2026-08-12 (TD-OPT-05m split bridge/codegen/typed_abi_call.vl out of the
# TABLE FILE ITSELF, which is the one bridge file whose content this gate reads
# twice -- once as `table` and once as a scanned source). All three splits moved
# code between files in one unit, and none of the added files declares or
# defines a table name, so every declaration figure below is unchanged by them
# -- verified after each.
#
# The `table` attribute still points at bridge/codegen/typed_abi_rt.vl and must:
# the 51 register_rt_* calls all stayed, and 51 is the same number as
# `expect_names`. Measure it with
#
#     python3 -c "import sys;sys.path.insert(0,'scripts');\
#         from check_rt_typed_names import parse_registrations as p;\
#         print(len(p('bootstrap/stage2/bridge/codegen/typed_abi_rt.vl')))"
#
# THE RECIPE CALLS THE GATE'S OWN PARSER, and that is the whole point of it
# (TD-OPT-05u item 2). It used to be
#
#     grep -c 'register_rt_[a-z0-9_]*(ctx,' <table>
#
# which is line-oriented and single-line-only. It printed 51, so nothing it said
# was false -- but it was added in the same round that widened the parser
# precisely so a registration split across lines is SEEN, and TD-OPT-05u widened
# it again. A registration written
#
#     register_rt_ptr1(ctx
#         , "name", ctx.ty_ptr, local_defs)
#
# is one the compiler makes and the gate counts, and the grep cannot see either
# newline. So the first multi-line entry would have the gate count 52 while the
# recipe printed 51, and a reader following this block's own instruction to
# "re-measure the parts, do not copy them" would be led to correct the canonical
# figure DOWNWARD -- the recipe teaching the reader to break the gate. The
# recipe and the gate now cannot disagree, because they are the same function.
#
# The grep is deliberately NOT kept as a convenience form. Two recipes for one
# number, one of which is an approximation, is how the reader picks the wrong
# one; and this block has shipped a stale count FOUR times already while
# declaring itself canonical -- 05h's, 05m's, the `50` that stood here until
# TD-OPT-05p phase 1 review (stale since phase 2b added register_rt_i64_2), and
# the `25` in the false-positive tally below, which was the VOID figure from the
# line under it copied onto a `byte_at` measurement -- the real answer is 7 --
# and was caught in 05p's review. Two of the four are copy-from-a-neighbour.
# Deliberately no line number on that pointer: the one that stood here was off
# by one after the tally was reworded, which is the failure mode a line-number
# cross-reference inside the same comment block always has.
#
# The bootstrap_chain probe is NOT covered and cannot be: it is a user program
# by construction. It is harmless -- the chain test only greps the output for
# `^define ` -- but "the bridge never compiles anything else" would be false, so
# it is named here instead.
#
# An earlier draft of this comment omitted `runtime/**` entirely, and
# that was a live hole: runtime/process_ffi_shims_*.vl:28 declares
# `__vela_eventfd_signal_fd`, a registered table name.
#
# A superset is the fail-closed direction for rot mode 1 (a DEFINITION of a
# runtime name is a bug on any list). It is NOT automatically so for rot mode 2:
# a mere DECLARATION in a never-compiled file could in principle false-positive,
# which is the P-LIVE-069 class. Measured on this tree: of the 344 void
# declarations the gate scans, 35 are in files no velac2_bootstrap target
# compiles -- (TD-OPT-05e phase 2b widened the comparison to the `i64` kind too,
# adding `byte_at`'s 53 declarations for a checked total of 397 over 691. Of those
# 53, **7** are under bridge/ -- expr.vl:69, expr_calls.vl:67, expr_compound.vl:74,
# expr_match.vl:67, expr_strings.vl:67, stmt.vl:24, stmt_control.vl:21 -- and 46
# under src/; all 53 agree. An earlier revision of this line said 25, which is
# verbatim the VOID figure on the next line and not a `byte_at` measurement at
# all. This block is the canonical statement of this gate's false-positive
# exposure, so re-measure rather than copy the neighbouring number) --
#     25  under bridge/ (velac1 compiles those, not velac2_bootstrap)
#      7  under src/: 6 of the 7 tui/* files, plus tier0/parse.vl. NOT prof_*
#         or tier2/tier3 -- those ARE compiled, by the singleton and json-tier
#         targets enumerated above, which is exactly why the enumeration is
#         there. (tier0/parse.vl is compiled too, but only under
#         `--define json_tier=0`; counting it here is conservative under the
#         default config)
#      3  under runtime/: the process_ffi_shims_* variants `select()` does not
#         pick on this host (the count is 3 on any host; a different one is
#         picked)
# -- and all 35 agree, so the risk is theoretical. If one ever disagrees,
# narrow the glob rather than widening the table.
#
# CRITERION (b) JOINED THIS GATE IN TD-OPT-05p PHASE 1, and it is checked over a
# DIFFERENT CORPUS than everything above -- which is why the rule has a second
# srcs-shaped attribute rather than reusing the one above. Criteria (a) and (c)
# are claims about the `.vl` the bridge compiles, so their corpus is the
# 389-file superset. Criterion (b) is a claim about the hand-written runtime
# `.ll`, so its corpus is `bootstrap/stage1/stdlib0/**` +
# `bootstrap/stage2/runtime/**` and no `.vl` is evidence either way (P-LIVE-059:
# a source-level `fn f(..) string` produces `declare ptr @f(ptr)` while a Vela
# fn RETURNING string compiles to `define i64`, so the two point opposite ways).
# Folding the two corpora into one attribute would make the gate's own comment
# unable to say which files it scanned for what -- see P-LIVE-075 for what that
# costs.
#
# `evidence_srcs` is deliberately the WHOLE `.ll` corpus and not the cited
# subset, so that a `select()`ed platform variant changing which line it defines
# a name on needs one regeneration and no BUILD edit. It also keeps this rule's
# input set equal to //bootstrap/stage2:rt_typed_names_tsv_regen_test's `srcs`
# minus the table and the //scripts:*.py the generator imports, which is
# what makes the two gates provably talk about the same `.ll` files. Both are
# spelled once, as `_RT_EVIDENCE_LL` in bootstrap/stage2/BUILD.bazel, precisely
# so "provably" is a shared constant rather than two lists somebody compared by
# eye.
#
# **scripts/vela_rt_evidence.py is canonical for what criterion (b) covers and
# what it does not** -- notably that the evidence is the hand-written `.ll` and
# not the linked artifact. It is not restated here; a fourth copy of that
# paragraph is what review flagged, and duplicated prose is why this block has
# shipped a stale count four times (enumerated at the grep note above).
#
# See also scripts/check_rt_typed_names.py, scripts/gen_rt_typed_names_tsv.py,
# the self-tests under //bootstrap/tests -- :check_rt_typed_names_selftest (the
# registration parse), :check_rt_typed_names_policy_selftest (criterion (c)'s
# spellings and the gate's reporting), :check_rt_typed_names_evidence_selftest
# (criterion (b)), :vela_ll_defines_selftest (the `.ll` header parser),
# :vela_vl_fn_classify_selftest (the `.vl` one), :vela_source_mask_selftest
# (the masker all three gates sit on) and :mask_lexer_oracle (that masker against
# the REAL stage2 lexer, over the tree plus a generated grid -- the only one of
# them that is not a fixture list) -- and docs/stage2/TECH_DEBT.md
# TD-OPT-05c / TD-OPT-05p. How many there are, what each owns and why each split
# is forced is stated once, in bootstrap/tests/BUILD.bazel beside the targets;
# this is the pointer list, deliberately without a count.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_rt_typed_names_test_impl(ctx):
    checker = ctx.file.checker

    # An explicit file list rather than a recursive walk: the runfiles tree
    # layout is not a directory the checker can portably discover.
    listing = ctx.actions.declare_file(ctx.attr.name + "_vls.txt")
    ctx.actions.write(
        listing,
        "\n".join([f.short_path for f in ctx.files.srcs]) + "\n",
    )

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{checker}" --table "{table}" --file-list "{listing}" \
    --expect-names {expect} \
    --evidence "{evidence}" --expect-evidence-rows {expect_rows}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        checker = checker.short_path,
        table = ctx.file.table.short_path,
        listing = listing.short_path,
        expect = ctx.attr.expect_names,
        evidence = ctx.file.evidence.short_path,
        expect_rows = ctx.attr.expect_evidence_rows,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [checker, listing, ctx.file.table, ctx.file.evidence] +
                ctx.files.helpers + ctx.files.srcs + ctx.files.evidence_srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_rt_typed_names_test = rule(
    implementation = _vela_rt_typed_names_test_impl,
    test = True,
    attrs = {
        "table": attr.label(
            allow_single_file = [".vl"],
            mandatory = True,
            doc = "bridge/codegen/typed_abi_rt.vl -- the Pass 1c table.",
        ),
        "srcs": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Every .vl the bridge compiler could be handed. Pass the " +
                  "superset, not one vela_library's srcs -- see the rule " +
                  "comment.",
        ),
        "expect_names": attr.int(
            mandatory = True,
            doc = "Exact number of names the table registers. Fail-closed: " +
                  "pins the parse so a regex that stops matching cannot " +
                  "scan nothing and pass. Mandatory because a default would " +
                  "be a number nobody chose. It pins the COUNT, not the set: " +
                  "swapping one name for another still passes here -- the " +
                  "definition and return-type scans then run against the new " +
                  "name, which is the actual protection.",
        ),
        # TD-OPT-05p phase 1: criterion (b), "the real `define`'s signature is
        # what the table states". Was hand-carried in a comment per
        # registration group; now a checked-in TSV of per-name evidence.
        #
        # MANDATORY, unlike the script's own `--evidence`, which is optional so
        # the self-test can still exercise the pre-05p behaviour. There is one
        # instance of this rule in the tree, so mandatory costs nothing and it
        # is the difference between dropping criterion (b) being an edit
        # somebody has to justify and it being a deleted line.
        "evidence": attr.label(
            allow_single_file = [".tsv"],
            mandatory = True,
            doc = "bridge/codegen/rt_typed_names.generated.tsv -- one row per " +
                  "name/kind/define_file/define_line/signature. Generated by " +
                  "//scripts:gen_rt_typed_names_tsv.py and kept honest by a " +
                  "vela_generated_src_test; see scripts/vela_rt_evidence.py " +
                  "for what is checked and what phase 2 still owes. The " +
                  "`.generated.` infix carries the AUTO-GENERATED notice in " +
                  "the FILENAME (cf. enum_registry.vl's in-file marker, " +
                  "P-LIVE-057) because the parser deliberately has no comment " +
                  "branch -- an 'input I did not understand' branch is the " +
                  "thing that can report PASS over a dropped row.",
        ),
        "evidence_srcs": attr.label_list(
            allow_files = [".ll"],
            mandatory = True,
            doc = "Every hand-written .ll the TSV can cite. The checker OPENS " +
                  "each cited file and re-reads the `define` at the cited " +
                  "line, so a file missing here is not an unchecked row -- it " +
                  "is a `cannot read` failure, which is the fail-closed " +
                  "direction. Pass the whole corpus the generator scans, not " +
                  "just today's cited subset: a `select()`ed platform variant " +
                  "moving between rows must not need a BUILD edit as well.",
        ),
        "expect_evidence_rows": attr.int(
            mandatory = True,
            doc = "Exact number of TSV rows. Set equality against the table " +
                  "pins the name SET and cannot see a lost DUPLICATE row -- " +
                  "three names are select()-dependent and have several rows, " +
                  "so this is strictly greater than expect_names. Mandatory " +
                  "for the same reason expect_names is: a default would be a " +
                  "number nobody chose. The instance in " +
                  "bootstrap/stage2/BUILD.bazel is the ONE place the expected " +
                  "pair is written as literals; every failure message prints " +
                  "the number it was given rather than restating them.",
        ),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names.py",
        ),
        # The checker imports these from its own directory, so they have to sit
        # beside it in the runfiles tree.
        #
        # SPELLED `helpers`, NOT `masker`, AND THE FOUR SIBLING RULES ARE
        # DELIBERATELY NOT SWEPT. `struct_lit_test.bzl` and
        # `field_getter_test.bzl` each have two rules whose equivalent attribute
        # is called `masker`, and there it is exactly true: the list holds one
        # file, `vela_source_mask.py`, and their comments say so. Here the list
        # holds FIVE, of which one is a masker, so `masker` would be a name that
        # has stopped being true -- which is worse than a two-file convention
        # diverging. The sweep was considered and rejected rather than skipped:
        # nothing in the tree passes the attribute explicitly (it is
        # defaults-only in all SEVEN rules that carry it -- two here, two in
        # struct_lit_test.bzl, two in field_getter_test.bzl, one in
        # mask_lexer_oracle_test.bzl, which was added after this note and is the
        # reason the count moved -- checked by grepping the BUILD files for
        # `masker =` and `helpers =`, 0 hits), so renaming the other four
        # is free, but it would replace two accurate names with a vaguer one and
        # edit two files this change has no other business in. If either sibling
        # ever grows a second helper, rename it THEN and the convention
        # re-converges on the accurate name.
        "helpers": attr.label_list(
            allow_files = [".py"],
            default = [
                "//scripts:vela_source_mask.py",
                "//scripts:vela_rt_evidence.py",
                "//scripts:vela_ll_defines.py",
                "//scripts:vela_vl_fn_classify.py",
                "//scripts:vela_rt_registrations.py",
            ],
        ),
    },
)

# Self-tests for the checker itself, and they are not optional here. The gate
# above is threshold-0 over ordinary Vela source, so it has both failure
# directions: a false positive breaks the build on innocent code, and a false
# NEGATIVE reports PASS while a definition shadows a registered name. The first
# version of `check_rt_typed_names.py` had two false negatives -- a `{` on the
# next line, and a generic signature -- both found in review, both now fixtures.
# `field_getter_test.bzl` records that its checker's first version shipped with
# the same class of defect, and `struct_lit_test.bzl` records why the target
# has to live under //bootstrap/tests rather than //scripts.
#
# Fixtures are inline in each runner (following check_return_abi_selftest), so
# this rule takes no `fixtures` attribute.
#
# WHICH INSTANCES EXIST, WHAT EACH ONE OWNS AND WHY THE SPLIT IS FORCED IS
# STATED ONCE, IN bootstrap/tests/BUILD.bazel BESIDE THE TARGETS. It used to be
# stated here as well, near-verbatim, and the two copies drifted exactly as a
# duplicated paragraph does: measured in TD-OPT-05u's iteration-1 review, on a
# working tree that is in no commit, the count had gone to five while three
# sentences here still said four and one still said three. That review found
# five such sites in one pass and named this pair as their direct cause, so the
# duplicate is gone rather than corrected. The pointer stays because that is the
# file you must edit to add a runner, which the rule comment cannot be.

def _vela_rt_typed_names_checker_test_impl(ctx):
    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{runner}" "{checker}"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        runner = ctx.file.runner.short_path,
        checker = ctx.file.checker.short_path,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.runner, ctx.file.checker] + ctx.files.helpers,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_rt_typed_names_checker_test = rule(
    implementation = _vela_rt_typed_names_checker_test_impl,
    test = True,
    attrs = {
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names_selftest.py",
            doc = "The self-test to run. Defaulted to the registration " +
                  "parse; //bootstrap/tests overrides it for the policy/" +
                  "reporting half, for criterion (b), for the two header " +
                  "parsers (vela_ll_defines, vela_vl_fn_classify) and for the " +
                  "shared masker. The instances and their seams are " +
                  "enumerated there, once.",
        ),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names.py",
            doc = "Passed to the runner as argv[1]. Every runner takes the " +
                  "checker path so that it exercises the file the GATE runs, " +
                  "not a copy resolved off sys.path.",
        ),
        # Same modules as the gate above: the self-test imports the checker,
        # which imports vela_rt_evidence (-> vela_ll_defines), vela_vl_fn_classify
        # and vela_rt_registrations (-> vela_source_mask). Several runners import
        # a module here DIRECTLY rather than through the checker --
        # vela_ll_defines_selftest, vela_vl_fn_classify_selftest,
        # vela_source_mask_selftest and check_rt_typed_names_selftest each
        # resolve their subject out of the directory `checker` lands in, which is
        # what this attribute populates. Named by what they are and not by "N of
        # the M runners": M is the figure that keeps rotting, and it is counted
        # once, in bootstrap/tests/BUILD.bazel.
        "helpers": attr.label_list(
            allow_files = [".py"],
            default = [
                "//scripts:vela_source_mask.py",
                "//scripts:vela_rt_evidence.py",
                "//scripts:vela_ll_defines.py",
                "//scripts:vela_vl_fn_classify.py",
                "//scripts:vela_rt_registrations.py",
            ],
        ),
    },
)
