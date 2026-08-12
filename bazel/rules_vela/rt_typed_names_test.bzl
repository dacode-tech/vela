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
# (13 -> 14 bridge files on 2026-08-11: TD-OPT-05e phase 1 added
# bridge/codegen/local_fn_defs.vl. 14 -> 15 on 2026-08-11: TD-OPT-05h added
# bridge/codegen/codegen_passes.vl. 15 -> 16 on 2026-08-12: TD-OPT-05m split
# bridge/codegen/typed_abi_call.vl out of the TABLE FILE ITSELF, which is the
# one bridge file whose content this gate reads twice -- once as `table` and
# once as a scanned source. The `table` attribute still points at
# bridge/codegen/typed_abi_rt.vl and must: the 50 register_rt_* calls all
# stayed. All three of those splits moved code between files in one unit, and
# none of the added files declares or defines a table name, so every
# declaration figure below is unchanged by them -- verified after each. This is
# the canonical statement of the glob size -- TECH_DEBT.md points here -- so it
# is the one that must not rot.)
# superset of all six lists under every configuration. The bootstrap_chain probe
# is NOT covered and cannot be: it is a user program by construction. It is
# harmless -- the chain test only greps the output for `^define ` -- but "the
# bridge never compiles anything else" would be false, so it is named here
# instead. An earlier draft of this comment omitted `runtime/**` entirely, and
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
# See scripts/check_rt_typed_names.py, its self-test
# //bootstrap/tests:check_rt_typed_names_selftest, and
# docs/stage2/TECH_DEBT.md TD-OPT-05c.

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
    --expect-names {expect}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        checker = checker.short_path,
        table = ctx.file.table.short_path,
        listing = listing.short_path,
        expect = ctx.attr.expect_names,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [checker, listing, ctx.file.table] +
                ctx.files.masker + ctx.files.srcs,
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
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names.py",
        ),
        # The checker imports the shared lexical masker from its own
        # directory, so it has to sit beside it in the runfiles tree.
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)

# Self-test for the checker itself, and it is not optional here. The gate above
# is threshold-0 over ordinary Vela source, so it has both failure directions:
# a false positive breaks the build on innocent code, and a false NEGATIVE
# reports PASS while a definition shadows a registered name. The first version
# of `check_rt_typed_names.py` had two false negatives -- a `{` on the next
# line, and a generic signature -- both found in review, both now fixtures.
# `field_getter_test.bzl` records that its checker's first version shipped with
# the same class of defect, and `struct_lit_test.bzl` records why the target
# has to live under //bootstrap/tests rather than //scripts.
#
# Fixtures are inline in the runner (following check_return_abi_selftest), so
# this rule takes no `fixtures` attribute.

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
        files = [ctx.file.runner, ctx.file.checker] + ctx.files.masker,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_rt_typed_names_checker_test = rule(
    implementation = _vela_rt_typed_names_checker_test_impl,
    test = True,
    attrs = {
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names_selftest.py",
        ),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_rt_typed_names.py",
        ),
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)
