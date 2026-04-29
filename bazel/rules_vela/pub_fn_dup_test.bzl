# H-S2-001 guard: detect new cross-file `pub fn` name collisions in
# `bootstrap/stage2/src/**`. velac2 links every `pub fn` to a single
# global symbol per simple name, so two `pub fn foo` in different files
# silently corrupt calls (see .agents/knowledge/patterns/velac2-source-hazards.md).
#
# Two-step approach (works around macOS-bazel runfiles quirk):
#   1. Build action: extract the sorted `pub fn` dupe list to a file.
#   2. Test action: compare that file against the allowlist.

def _pub_fn_dup_test_impl(ctx):
    dupes_file = ctx.actions.declare_file(ctx.attr.name + "_dupes.txt")
    ctx.actions.run_shell(
        outputs = [dupes_file],
        inputs = ctx.files.srcs,
        command = ('grep -h "^pub fn " "$@" | awk \'{print $3}\' | ' +
                   "cut -d'(' -f1 | sort | uniq -d > " + dupes_file.path),
        arguments = [f.path for f in ctx.files.srcs],
        mnemonic = "PubFnDupExtract",
    )

    allowlist_file = ctx.actions.declare_file(ctx.attr.name + "_allowlist.txt")
    ctx.actions.write(
        allowlist_file,
        "\n".join(sorted(ctx.attr.allowlist)) + "\n",
    )

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    script_content = """#!/bin/bash
set -eu
DUPES="{dupes}"
ALLOW="{allow}"

NEW=$(comm -23 <(sort -u "$DUPES") <(sort -u "$ALLOW"))

if [ -n "$NEW" ]; then
    echo "FAIL: new cross-file 'pub fn' name collisions detected (H-S2-001):"
    echo "$NEW" | sed 's/^/  - /'
    echo ""
    echo "Each name above is defined as 'pub fn' in two or more files in"
    echo "bootstrap/stage2/src/. velac2 links them to one global symbol,"
    echo "which silently corrupts calls when signatures differ."
    echo ""
    echo "Fix: rename one definition to a module-scoped name (e.g. add a"
    echo "module prefix). See"
    echo "  .agents/knowledge/patterns/velac2-source-hazards.md (H-S2-001)"
    echo "for details and the known-allowlist baseline."
    exit 1
fi

GONE=$(comm -13 <(sort -u "$DUPES") <(sort -u "$ALLOW"))
if [ -n "$GONE" ]; then
    echo "NOTE: allowlisted dupes no longer present (consider trimming allowlist):"
    echo "$GONE" | sed 's/^/  - /'
fi

echo "PASS: no new cross-file 'pub fn' collisions"
""".format(dupes = dupes_file.short_path, allow = allowlist_file.short_path)
    ctx.actions.write(script, script_content, is_executable = True)

    runfiles = ctx.runfiles(files = [dupes_file, allowlist_file])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

pub_fn_dup_test = rule(
    implementation = _pub_fn_dup_test_impl,
    test = True,
    attrs = {
        "srcs": attr.label_list(allow_files = [".vl"], mandatory = True),
        "allowlist": attr.string_list(default = []),
    },
)
