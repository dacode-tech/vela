# Guard for a CHECKED-IN GENERATED source file: regenerate it and diff.
#
# Why this exists (TD-GEN-01, P-LIVE-057). `bootstrap/stage2/src/codegen/
# enum_registry.vl` is marked "AUTO-GENERATED ... DO NOT EDIT", is checked in,
# and had silently rotted 13 entries stale for an unknown number of commits.
# Its own header claimed "121 mappings" while the file held 123 and the sources
# yielded 174. That staleness caused 89 of TD-OPT-04's 140 return-ABI
# mismatches, and — worse than the ABI bug — left `lookup_enum_payload_type`
# returning "" cross-module for `Expr.Await`, `TypeExpr.RawPtr`, `HirStmt.*`
# and six `Decl.*` variants, which is exactly the match-arm payload resolution
# the registry exists to provide.
#
# The t941 return-ABI ratchets catch only part of the recurrence. If a *bare
# variant* rots out of a still-known payload enum, the call emits `ptr` while
# the declaration emits `i64` in the same module, so the intra-module gate
# fires. But if a *whole enum* rots out, `enum_type_has_payload` goes false and
# the call site and the declaration revert to `i64` **together**, staying
# self-consistent in every module while the declaring module still emits
# `define weak ptr` from the AST. Every t941 target stays green. That is the
# original TD-OPT-04 bug at enum granularity, invisible.
#
# So the generator being idempotent is necessary but not sufficient: it is
# verified by a human remembering to type a command, which is precisely the
# property that failed. This rule makes it a build gate.
#
# Deliberately a diff, not a regeneration: the file stays checked in so that
# velac1 (which has no genrule access during bootstrap) can compile the tree
# from source alone.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_generated_src_test_impl(ctx):
    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
GOT="${{TEST_TMPDIR:-/tmp}}/regenerated"
$_VELA_TMOUT python3 "{generator}" --root "{root}" > "$GOT"
if ! diff -u "{checked_in}" "$GOT"; then
    echo "" >&2
    echo "FAIL: {checked_in} is stale." >&2
    echo "It is generated and checked in. Regenerate it with:" >&2
    echo "  python3 {generator_src} --root {root_src} \\\\" >&2
    echo "    > {checked_in_src}" >&2
    echo "" >&2
    echo "Do not hand-edit it: see TD-GEN-01 / P-LIVE-057 for what a stale" >&2
    echo "copy of this file cost last time (89 return-ABI mismatches plus" >&2
    echo "silently broken cross-module enum payload resolution)." >&2
    exit 1
fi
echo "ok: {checked_in} matches its generator"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        generator = ctx.file.generator.short_path,
        generator_src = ctx.file.generator.owner.package + "/" + ctx.file.generator.basename,
        root = ctx.attr.root,
        root_src = ctx.attr.root,
        checked_in = ctx.file.checked_in.short_path,
        checked_in_src = ctx.file.checked_in.path,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.generator, ctx.file.checked_in] + ctx.files.srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_generated_src_test = rule(
    implementation = _vela_generated_src_test_impl,
    test = True,
    attrs = {
        "generator": attr.label(
            allow_single_file = [".py"],
            mandatory = True,
            doc = "Generator script. Must accept --root and print to stdout.",
        ),
        "checked_in": attr.label(
            allow_single_file = True,
            mandatory = True,
            doc = "The checked-in generated file that must match.",
        ),
        "root": attr.string(
            mandatory = True,
            doc = "Value passed as --root, relative to the execution root.",
        ),
        "srcs": attr.label_list(
            allow_files = True,
            mandatory = True,
            doc = "Every input the generator reads. Usually a missing input " +
                  "makes the generator emit fewer entries, so the diff FAILS " +
                  "loudly; the dangerous case is an omitted file that happens " +
                  "to contribute nothing today and starts contributing later, " +
                  "which would pass while the tree has drifted. Keep this in " +
                  "sync with the generator's own glob.",
        ),
    },
)
