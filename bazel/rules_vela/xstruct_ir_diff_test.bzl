# P-LIVE-050 Phase 1 — IR-diff test rule.
#
# Compiles a single .vl file twice with the same velac2 binary:
#   pass A: no --struct-types
#   pass B: --struct-types <manifest extracted from `lib_src`>
#
# Asserts that pass A uses the cross-module getter call path and pass B
# uses the typed-GEP+load path (and that neither pattern leaks into the
# wrong side). This is the IR-level negative-control demanded by the
# Phase 1 dual review (MAJOR-1) — without it, the runtime test t651
# alone cannot prove the manifest is necessary, only that it is
# consumed correctly when present.
#
# The awk extractor is shipped as a static data file (extract.awk)
# instead of inlining the Starlark constant, because sh-style test
# scripts cannot load Starlark values. Drift between the two extractors
# is acceptable: t651b exists precisely to keep the production extractor
# honest, and any divergence shows up as an IR-shape mismatch on the
# next run.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_xstruct_ir_diff_test_impl(ctx):
    compiler = ctx.file.compiler
    main_src = ctx.file.main_src
    lib_src = ctx.file.lib_src
    awk_script = ctx.file.awk_script
    type_name = ctx.attr.type_name
    field_name = ctx.attr.field_name

    script = ctx.actions.declare_file(ctx.attr.name + "_ir_diff.sh")
    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
LIB="{lib}"
MAIN="{main}"
AWK="{awk}"
WORK="${{TEST_TMPDIR:-./_p050_xstruct_ir_diff}}"
mkdir -p "$WORK"

$_VELA_TMOUT "$VELAC2" "$LIB" > "$WORK/lib.ll" 2> "$WORK/lib.err" || {{
    echo "FAIL: lib.vl compile failed" >&2
    cat "$WORK/lib.err" >&2
    exit 1
}}

awk -f "$AWK" "$WORK/lib.ll" > "$WORK/manifest.tsv" 2> "$WORK/awk.err" || {{
    echo "FAIL: manifest extraction failed" >&2
    cat "$WORK/awk.err" >&2
    exit 1
}}

if ! grep -q "^{type}	{field}	" "$WORK/manifest.tsv"; then
    echo "FAIL: manifest missing entry for {type}.{field}" >&2
    cat "$WORK/manifest.tsv" >&2
    exit 1
fi

$_VELA_TMOUT "$VELAC2" "$MAIN" > "$WORK/main_no_st.ll" 2> "$WORK/main_no_st.err" || {{
    echo "FAIL: pass-A (no --struct-types) compile failed" >&2
    cat "$WORK/main_no_st.err" >&2
    exit 1
}}

$_VELA_TMOUT "$VELAC2" --struct-types "$WORK/manifest.tsv" "$MAIN" \\
    > "$WORK/main_with_st.ll" 2> "$WORK/main_with_st.err" || {{
    echo "FAIL: pass-B (--struct-types) compile failed" >&2
    cat "$WORK/main_with_st.err" >&2
    exit 1
}}

fail=0

if ! grep -E -q "call i64 @{type}\\.__field_get_{field}\\(" "$WORK/main_no_st.ll"; then
    echo "FAIL: pass-A missing call to @{type}.__field_get_{field}" >&2
    fail=1
fi
if grep -E -q "getelementptr inbounds[^,]*\\{{ i64 \\}}," "$WORK/main_no_st.ll"; then
    echo "FAIL: pass-A unexpectedly emitted a typed GEP" >&2
    fail=1
fi
if ! grep -E -q "getelementptr inbounds[^,]*\\{{ i64 \\}}, ptr" "$WORK/main_with_st.ll"; then
    echo "FAIL: pass-B missing typed GEP" >&2
    fail=1
fi
if ! grep -E -q "load i64, ptr " "$WORK/main_with_st.ll"; then
    echo "FAIL: pass-B missing typed load" >&2
    fail=1
fi
if grep -E -q "call i64 @{type}\\.__field_get_{field}\\(" "$WORK/main_with_st.ll"; then
    echo "FAIL: pass-B still calls @{type}.__field_get_{field}" >&2
    fail=1
fi

if [ "$fail" -ne 0 ]; then
    echo "--- main_no_st.ll (last 30 lines) ---" >&2
    tail -30 "$WORK/main_no_st.ll" >&2
    echo "--- main_with_st.ll (last 30 lines) ---" >&2
    tail -30 "$WORK/main_with_st.ll" >&2
    exit 1
fi

echo "PASS: P-LIVE-050 Phase 1 IR-diff verified ({type}.{field})"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        lib = lib_src.short_path,
        main = main_src.short_path,
        awk = awk_script.short_path,
        type = type_name,
        field = field_name,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, main_src, lib_src, awk_script])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_xstruct_ir_diff_test = rule(
    implementation = _vela_xstruct_ir_diff_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "main_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "lib_src": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "awk_script": attr.label(mandatory = True, allow_single_file = [".awk"]),
        "type_name": attr.string(mandatory = True),
        "field_name": attr.string(mandatory = True),
    },
)
