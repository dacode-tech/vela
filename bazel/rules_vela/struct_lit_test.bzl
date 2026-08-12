# TD-STRUCT-01 guard: no struct literal may disagree with the layout of the
# struct it names.
#
# `CodegenCtx` is per source file and `compiler_ll` ships `emit_meta = False`,
# so a struct declared in another file is registered from the *first literal*
# codegen sees, with `field index = literal position` and a `malloc` sized to
# the literal's field count. A literal that omits a declared field, or lists
# the common fields out of declaration order, therefore silently miscompiles
# every access the declaring module makes through `T.__field_get_f`.
#
# The check is a threshold so it can be ratcheted, but the invariant is 0 and
# has been since TD-STRUCT-01 closed. Unlike the sibling
# `vela_call_abi_test.max_mismatches`, `max_violations` is not `mandatory`: it
# defaults to 0 because 0 is the only correct value for this guard, and a
# caller that has to spell it out learns nothing. Raising it above 0 is always
# a bug, not a ratchet step.
#
# `vela_struct_lit_checker_test` covers the checker itself. It is a threshold-0
# gate over ordinary source, so a false positive breaks the build on innocent
# code: the fixtures pin the comment/string/char-literal/block-comment masking
# and the fail-closed counters. Keep them wired, and keep them reachable from
# `//bootstrap/...` -- that is the canonical test command, and a self-test that
# only `bazel test //scripts:...` reaches is an orphan suite. This project
# already learned that once: `repro_all` was an orphan, so nothing guarded
# self-hosting (STATUS.md:148). The instances live in
# //bootstrap/tests:check_struct_lit_selftest and
# //bootstrap/tests:check_field_getter_selftest.
#
# See scripts/check_struct_lit.py, scripts/vela_source_mask.py,
# docs/stage2/TECH_DEBT.md TD-STRUCT-01 and
# .agents/knowledge/patterns/velac2-source-hazards.md.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_struct_lit_test_impl(ctx):
    checker = ctx.file.checker

    # Feed the checker an explicit file list: the runfiles tree layout is not
    # a directory we can hand to a recursive walk portably.
    listing = ctx.actions.declare_file(ctx.attr.name + "_vls.txt")
    ctx.actions.write(
        listing,
        "\n".join([f.short_path for f in ctx.files.srcs]) + "\n",
    )

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{checker}" --file-list "{listing}" --max {max} --top {top} --same-file {same_file}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        checker = checker.short_path,
        listing = listing.short_path,
        max = ctx.attr.max_violations,
        top = ctx.attr.top,
        same_file = ctx.attr.same_file,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [checker, listing] + ctx.files.masker + ctx.files.srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_struct_lit_test = rule(
    implementation = _vela_struct_lit_test_impl,
    test = True,
    attrs = {
        "srcs": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Vela sources to scan. Declaration lookup is per file, so " +
                  "pass the whole compilation unit, not a subset.",
        ),
        "max_violations": attr.int(
            default = 0,
            doc = "Ratchet threshold. The invariant is 0; see the rule " +
                  "comment for why this is not mandatory. Note that the " +
                  "checker's second threshold, --max-unparsed, is left at its " +
                  "default of 0 and is deliberately NOT exposed here: an " +
                  "unparsed construct exempts a real literal from checking, " +
                  "so tolerating any is tolerating an unmeasured hole.",
        ),
        "same_file": attr.string(
            default = "exempt",
            values = ["exempt", "decl-above", "check"],
            doc = "How to treat a literal whose struct is declared in the " +
                  "same file. This is a property of the SCANNED UNIT's " +
                  "compiler, not a strictness dial (TD-GUARD-02):\n" +
                  "  `exempt`     -- the unit runs a pre-pass that registers " +
                  "every declaration before any expression is lowered, so " +
                  "position in the file cannot matter. True of velac2 " +
                  "(Pass 1g, src/codegen/codegen_helpers.vl).\n" +
                  "  `decl-above` -- the unit has NO such pre-pass, so only a " +
                  "declaration lexically ABOVE the literal has been " +
                  "registered by the time it is lowered. True of the velac1 " +
                  "bridge unit: codegen_helpers.vl is in _SRC_ONLY_EXCLUDES, " +
                  "and `nm velac2_bootstrap` has no " +
                  "_pre_register_struct_fields.\n" +
                  "  `check`      -- check every same-file literal. A " +
                  "diagnostic only: a literal BELOW its declaration is " +
                  "lowered against the declared layout in both units, so a " +
                  "partial one is not a layout hazard and this mode would " +
                  "fail a threshold-0 gate on correct code.\n" +
                  "The default is the permissive value on purpose -- an " +
                  "instance must state the stronger claim to get the stronger " +
                  "check. Measured at 5eceaed: `decl-above` and `check` both " +
                  "report 0 over both units, and exactly one same-file " +
                  "literal in the tree sits above its declaration " +
                  "(src/codegen/llvm_api.vl:236 IrModule, declared at :258), " +
                  "which names both fields in order.",
        ),
        "top": attr.int(default = 25),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_struct_lit.py",
        ),
        # The checker loads the shared lexical masker from its own directory,
        # so it has to be in the runfiles tree beside it.
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)

def _vela_struct_lit_checker_test_impl(ctx):
    # Fixtures are `<root>/<case>/<file>.vl`, so the root is the fixture path
    # minus its last two components. Derived rather than hard-coded so the
    # directory can move without editing the rule.
    parts = ctx.files.fixtures[0].short_path.split("/")
    if len(parts) < 3:
        fail("fixtures must live in <root>/<case>/<file>.vl, got %s" %
             ctx.files.fixtures[0].short_path)
    root = "/".join(parts[:-2])

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{runner}" "{checker}" "{root}"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        runner = ctx.file.runner.short_path,
        checker = ctx.file.checker.short_path,
        root = root,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.runner, ctx.file.checker] + ctx.files.masker +
                ctx.files.fixtures,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_struct_lit_checker_test = rule(
    implementation = _vela_struct_lit_checker_test_impl,
    test = True,
    attrs = {
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_struct_lit_selftest.py",
        ),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_struct_lit.py",
        ),
        "fixtures": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Fixture .vl files under scripts/testdata/check_struct_lit/.",
        ),
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)
