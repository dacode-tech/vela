# H-S2-011 / TD-FIELD-01 guard: a field read must go through the accessor of
# the struct that actually produced the value.
#
# `codegen_field` in bootstrap/stage2/bridge/codegen/expr_compound.vl cannot
# type `r` in `r.field` when `r` came from a function defined later in the same
# file. It falls back to scanning the struct registry for *any* struct with a
# field of that name whose `__field_get_` accessor has already been emitted,
# preferring the fewest fields, and calls that one. Accessors are emitted in
# file order, so the winner is decided by source layout.
#
# That silently GEPs the wrong index into the wrong LLVM struct type. In
# mir/analysis.vl it read bytes 16..32 of a 16-byte allocation, making the
# liveness gen/kill sets garbage for every basic block. velac2 itself lowers
# these as direct GEPs, so the compiler self-heals and the damage is only
# visible in the velac1-built `compiler_ll` IR -- which is why this guard scans
# `.ll`, not source.
#
# The invariant is 0. A finding is NOT presumed benign: two of the nine sites
# found on the first run were the live heap over-read above. The other seven
# agreed on the field's index only by coincidence, and that coincidence breaks
# silently the moment either struct gains or reorders a field.
#
# COVERAGE -- this gate compares roughly 2% of the tree's field reads (111 of
# 5476 sites; the run prints the full breakdown). The rest have a receiver that
# did not come from a call, or a callee whose declared return type cannot be
# resolved. It is cheap and it caught nine real sites, so keep it -- but it is
# evidence, not a general invariant, and it must not be presented as one.
#
# `vela_field_getter_checker_test` covers the scanner itself. Same argument as
# its struct-literal sibling: threshold-0 gate, regex over raw `.vl`, so a
# false positive breaks the build on innocent code. Its fixtures pin the
# brace-less-declaration terminator, the block-comment masking, multi-line
# signature joining and the overload silence -- the two MAJOR defects that
# shipped in the first version would both have been caught by three of them.
# Keep it wired, and keep it reachable from `//bootstrap/...`.
#
# See scripts/check_field_getter.py, scripts/vela_source_mask.py,
# docs/stage2/TECH_DEBT.md TD-FIELD-01 and
# .agents/knowledge/patterns/velac2-source-hazards.md H-S2-011 (plus H-S2-003,
# the adjacent field-access discipline rule).

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_field_getter_test_impl(ctx):
    scanner = ctx.file.scanner
    ll_files = ctx.files.ll_srcs
    if not ll_files:
        fail("vela_field_getter_test needs at least one ll_srcs entry")
    if not ctx.files.srcs:
        fail("vela_field_getter_test needs srcs (the .vl sources that declare " +
             "the return types being checked against)")

    # Both inputs go in as explicit listings. Staging the .ll files into a
    # scratch directory (the shape inherited from call_abi_test.bzl, which has
    # no list interface) was actively harmful here: findings were reported
    # under the copied `00001_<name>.ll` name instead of the real module, and
    # because $TEST_TMPDIR is not cleared between runs a `--runs_per_test`
    # re-run double-counted `modules scanned`.
    ll_listing = ctx.actions.declare_file(ctx.attr.name + "_lls.txt")
    ctx.actions.write(ll_listing, "\n".join([f.short_path for f in ll_files]) + "\n")

    src_listing = ctx.actions.declare_file(ctx.attr.name + "_vls.txt")
    ctx.actions.write(src_listing, "\n".join([f.short_path for f in ctx.files.srcs]) + "\n")

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{scanner}" --ll-list "{ll_listing}" \
    --src-list "{src_listing}" \
    --max {max} --top {top}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        ll_listing = ll_listing.short_path,
        src_listing = src_listing.short_path,
        scanner = scanner.short_path,
        max = ctx.attr.max_findings,
        top = ctx.attr.top,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [scanner, ll_listing, src_listing] + ctx.files.masker +
                ll_files + ctx.files.srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_field_getter_test = rule(
    implementation = _vela_field_getter_test_impl,
    test = True,
    attrs = {
        "ll_srcs": attr.label_list(
            allow_files = [".ll"],
            mandatory = True,
            doc = "Already-built .ll files (e.g. a vela_library target).",
        ),
        "srcs": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Vela sources supplying declared return types. Pass exactly " +
                  "the compilation unit `ll_srcs` was built from: a callee " +
                  "whose return type is not found is skipped, so a partial " +
                  "list weakens the check -- and so does a superset, because " +
                  "a name with two declared return types is skipped too.",
        ),
        "max_findings": attr.int(
            default = 0,
            doc = "Ratchet threshold. The invariant is 0.",
        ),
        "top": attr.int(default = 25),
        "scanner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_field_getter.py",
        ),
        # The scanner loads the shared lexical masker from its own directory,
        # so it has to be in the runfiles tree beside it.
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)

def _vela_field_getter_checker_test_impl(ctx):
    # Fixtures are `<root>/<case>/<file>`, so the root is the fixture path
    # minus its last two components. Derived rather than hard-coded so the
    # directory can move without editing the rule.
    parts = ctx.files.fixtures[0].short_path.split("/")
    if len(parts) < 3:
        fail("fixtures must live in <root>/<case>/<file>, got %s" %
             ctx.files.fixtures[0].short_path)
    root = "/".join(parts[:-2])

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{runner}" "{scanner}" "{root}"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        runner = ctx.file.runner.short_path,
        scanner = ctx.file.scanner.short_path,
        root = root,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.runner, ctx.file.scanner] + ctx.files.masker +
                ctx.files.fixtures,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_field_getter_checker_test = rule(
    implementation = _vela_field_getter_checker_test_impl,
    test = True,
    attrs = {
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_field_getter_selftest.py",
        ),
        "scanner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_field_getter.py",
        ),
        "fixtures": attr.label_list(
            allow_files = [".vl", ".ll"],
            mandatory = True,
            doc = "Fixture files under scripts/testdata/check_field_getter/.",
        ),
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)
