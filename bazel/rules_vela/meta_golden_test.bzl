# P-LIVE-050 Phase 5a — .vlmeta golden test rule.
#
# Compiles a .vl source with `velac2 --emit-meta-dir <work>` and diffs
# the produced sidecar against a golden .vlmeta file. Exact byte match.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_meta_golden_test_impl(ctx):
    compiler = ctx.file.compiler
    src = ctx.file.src
    golden = ctx.file.golden

    # Output basename (mangled the same way as make_meta_path):
    # path/to/foo.vl  ->  path_to_foo.vlmeta
    src_short = src.short_path
    base = src_short.replace("/", "_")
    if base.endswith(".vl"):
        base = base[:-3] + ".vlmeta"

    script = ctx.actions.declare_file(ctx.attr.name + "_meta.sh")
    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
SRC="{src}"
GOLDEN="{golden}"
WORK="${{TEST_TMPDIR:-./_meta_golden_work}}"
mkdir -p "$WORK"

# Compile to /dev/null .ll target; the sidecar lands in $WORK.
$_VELA_TMOUT "$VELAC2" "$SRC" --emit-meta-dir "$WORK" -o "$WORK/_out.ll" \\
    > "$WORK/stdout.log" 2> "$WORK/stderr.log" || {{
    echo "FAIL: velac2 exited non-zero" >&2
    cat "$WORK/stderr.log" >&2
    exit 1
}}

ACTUAL="$WORK/{base}"
if [ ! -f "$ACTUAL" ]; then
    echo "FAIL: expected sidecar not produced: $ACTUAL" >&2
    ls -la "$WORK" >&2
    exit 1
fi

if ! diff -u "$GOLDEN" "$ACTUAL"; then
    echo "FAIL: .vlmeta differs from golden" >&2
    exit 1
fi

echo "PASS: .vlmeta matches golden ({base})"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        src = src.short_path,
        golden = golden.short_path,
        base = base,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, src, golden])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_meta_golden_test = rule(
    implementation = _vela_meta_golden_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "golden": attr.label(mandatory = True, allow_single_file = [".vlmeta"]),
    },
)
