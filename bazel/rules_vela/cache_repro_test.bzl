# Cache reproducibility test rule for Vela compilers (p33-C3).
#
# vela_cache_repro_test exercises the full velac2 binary with --emit-dir,
# --emit-meta-dir and --cache and proves three reproducibility properties:
#
#   R1 (deterministic codegen): Two cold compiles of the same source with
#      no cache produce byte-identical .ll output.
#
#   R2 (warm == cold): A cold compile that populates a fresh cache, then
#      a warm compile that hits that cache, produces .ll output that is
#      byte-identical to the cold output (and also to the no-cache .ll
#      from R1, transitively).
#
#   R3 (paired sidecar reproducibility): With --emit-meta-dir, the
#      cached .vlmeta sidecar restored on a warm hit is byte-identical to
#      the cold-emitted .vlmeta. (Bonus property from the C2 dual-review:
#      paired-artifact storage must round-trip exactly.)
#
# All compile invocations are grouped into a single shell action so cache
# state can persist across the cold→warm pair (Bazel actions are otherwise
# isolated). Each invocation writes into its own --emit-dir / --emit-meta-dir
# inside a per-action mktemp WORK directory; the relevant outputs are
# copied out as declared files. The test runner then byte-diffs the pairs.

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE")

def _vela_cache_repro_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    basename = ctx.attr.name

    # We rename the source to a fixed short name inside WORK so the
    # mangled .ll basename is stable across builds and doesn't depend on
    # the bazel-internal short_path layout. make_output_path() in
    # module/project.vl mangles "/" to "_", so a flat basename keeps the
    # output filename simple ("src.ll").
    fixed_src_name = "src.vl"
    stem = "src"

    # Declared outputs: 6 .ll files + 2 .vlmeta files.
    ll_no_a = ctx.actions.declare_file(basename + "_nocache_a.ll")
    ll_no_b = ctx.actions.declare_file(basename + "_nocache_b.ll")
    ll_cache_cold = ctx.actions.declare_file(basename + "_cache_cold.ll")
    ll_cache_warm = ctx.actions.declare_file(basename + "_cache_warm.ll")
    ll_meta_cold = ctx.actions.declare_file(basename + "_meta_cache_cold.ll")
    ll_meta_warm = ctx.actions.declare_file(basename + "_meta_cache_warm.ll")
    meta_cold = ctx.actions.declare_file(basename + "_meta_cache_cold.vlmeta")
    meta_warm = ctx.actions.declare_file(basename + "_meta_cache_warm.vlmeta")

    all_outs = [
        ll_no_a,
        ll_no_b,
        ll_cache_cold,
        ll_cache_warm,
        ll_meta_cold,
        ll_meta_warm,
        meta_cold,
        meta_warm,
    ]

    # Single shell action — compile six times, share two cache dirs across
    # cold/warm pairs. Per-invocation stderr is captured so we can both
    # surface diagnostics on real failures AND assert that warm runs
    # actually hit the cache (otherwise a no-op cache would pass R2/R3
    # silently — both reviewers flagged this in C3 review).
    cmd_template = """\
set -e
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
SRC_PATH="$PWD/{src_path}"
COMPILER="$PWD/{compiler}"
cp "$SRC_PATH" "$WORK/{fixed_src_name}"
mkdir -p "$WORK/n_a" "$WORK/n_b" "$WORK/c_cold" "$WORK/c_warm" \
         "$WORK/cm_cold" "$WORK/cm_warm" "$WORK/mm_cold" "$WORK/mm_warm" \
         "$WORK/cacheA" "$WORK/cacheB" "$WORK/logs"

cd "$WORK"

# Run the compiler, capturing stderr to logs/<tag>.err. On failure,
# surface stderr and abort. No silent retry — partial cache state from a
# failed cold run could otherwise corrupt subsequent warm runs.
run_compiler() {{
    local tag="$1"; shift
    if ! $_VELA_TMOUT "$COMPILER" "$@" >/dev/null 2>"logs/$tag.err"; then
        echo "vela_cache_repro: compiler failed on tag=$tag args=$*" >&2
        cat "logs/$tag.err" >&2 || true
        exit 1
    fi
}}

# R1: two cold compiles, no cache.
run_compiler n_a --emit-dir n_a {fixed_src_name}
run_compiler n_b --emit-dir n_b {fixed_src_name}

# R2: cold then warm against a shared cache dir.
run_compiler c_cold --emit-dir c_cold --cache cacheA {fixed_src_name}
run_compiler c_warm --emit-dir c_warm --cache cacheA {fixed_src_name}

# R3: cold then warm with --emit-meta-dir against a shared cache dir.
run_compiler cm_cold --emit-dir cm_cold --emit-meta-dir mm_cold --cache cacheB {fixed_src_name}
run_compiler cm_warm --emit-dir cm_warm --emit-meta-dir mm_warm --cache cacheB {fixed_src_name}

# Cache-hit assertions: warm invocations MUST emit 'vela: cache hit' for
# the source file. Cold invocations MUST NOT (they have nothing to hit
# yet). Without these checks a cache that always misses would pass the
# byte-diff phase, since codegen is deterministic anyway (R1).
assert_hit() {{
    local tag="$1"
    if ! grep -q '^vela: cache hit {fixed_src_name}$' "logs/$tag.err"; then
        echo "vela_cache_repro: expected warm cache hit for tag=$tag, stderr was:" >&2
        cat "logs/$tag.err" >&2 || true
        exit 1
    fi
}}
assert_no_hit() {{
    local tag="$1"
    if grep -q '^vela: cache hit ' "logs/$tag.err"; then
        echo "vela_cache_repro: cold compile tag=$tag unexpectedly hit cache:" >&2
        cat "logs/$tag.err" >&2 || true
        exit 1
    fi
}}
assert_no_hit n_a
assert_no_hit n_b
assert_no_hit c_cold
assert_hit    c_warm
assert_no_hit cm_cold
assert_hit    cm_warm

cd - >/dev/null

cp "$WORK/n_a/{stem}.ll"          "$PWD/{out_no_a}"
cp "$WORK/n_b/{stem}.ll"          "$PWD/{out_no_b}"
cp "$WORK/c_cold/{stem}.ll"       "$PWD/{out_cache_cold}"
cp "$WORK/c_warm/{stem}.ll"       "$PWD/{out_cache_warm}"
cp "$WORK/cm_cold/{stem}.ll"      "$PWD/{out_meta_cold}"
cp "$WORK/cm_warm/{stem}.ll"      "$PWD/{out_meta_warm}"
cp "$WORK/mm_cold/{stem}.vlmeta"  "$PWD/{out_vlmeta_cold}"
cp "$WORK/mm_warm/{stem}.vlmeta"  "$PWD/{out_vlmeta_warm}"
"""
    cmd = cmd_template.format(
        compiler = compiler.path,
        src_path = src.path,
        fixed_src_name = fixed_src_name,
        stem = stem,
        out_no_a = ll_no_a.path,
        out_no_b = ll_no_b.path,
        out_cache_cold = ll_cache_cold.path,
        out_cache_warm = ll_cache_warm.path,
        out_meta_cold = ll_meta_cold.path,
        out_meta_warm = ll_meta_warm.path,
        out_vlmeta_cold = meta_cold.path,
        out_vlmeta_warm = meta_warm.path,
    )

    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + cmd,
        inputs = [src, compiler],
        outputs = all_outs,
        mnemonic = "VelaCacheRepro",
        progress_message = "Cache repro compile %s (6x)" % src.short_path,
    )

    # Test runner: byte-diff every pair the rule asserts.
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

NO_A="{no_a}"
NO_B="{no_b}"
CACHE_COLD="{cache_cold}"
CACHE_WARM="{cache_warm}"
META_COLD="{meta_cold}"
META_WARM="{meta_warm}"
VLMETA_COLD="{vlmeta_cold}"
VLMETA_WARM="{vlmeta_warm}"

PASS=true

diff_pair() {{
    local label="$1" a="$2" b="$3"
    if cmp -s "$a" "$b"; then
        echo "OK:   $label"
    else
        echo "FAIL: $label — outputs differ"
        diff "$a" "$b" | head -40 || true
        PASS=false
    fi
}}

# R1: deterministic codegen, no cache.
diff_pair "R1 nocache_a == nocache_b (.ll)"           "$NO_A"        "$NO_B"

# R2: warm cache hit reproduces cold .ll byte-for-byte.
diff_pair "R2 cache_cold == cache_warm (.ll)"         "$CACHE_COLD"  "$CACHE_WARM"

# Cross-check: cache pipeline doesn't perturb .ll vs the no-cache baseline.
diff_pair "R2 nocache_a == cache_cold (.ll)"          "$NO_A"        "$CACHE_COLD"
diff_pair "R2 nocache_a == cache_warm (.ll)"          "$NO_A"        "$CACHE_WARM"

# R3: with --emit-meta-dir, both .ll and the paired .vlmeta sidecar
# round-trip through the cache byte-identically.
diff_pair "R3 meta_cold(.ll) == meta_warm(.ll)"       "$META_COLD"   "$META_WARM"
diff_pair "R3 nocache_a(.ll) == meta_cold(.ll)"       "$NO_A"        "$META_COLD"
diff_pair "R3 vlmeta_cold == vlmeta_warm (.vlmeta)"   "$VLMETA_COLD" "$VLMETA_WARM"

if [ "$PASS" = true ]; then
    echo "PASS: {name} — cache reproducibility verified across 7 byte-diff pairs"
    exit 0
fi
echo "FAIL: {name} — cache reproducibility broken"
exit 1
""".format(
            no_a = ll_no_a.short_path,
            no_b = ll_no_b.short_path,
            cache_cold = ll_cache_cold.short_path,
            cache_warm = ll_cache_warm.short_path,
            meta_cold = ll_meta_cold.short_path,
            meta_warm = ll_meta_warm.short_path,
            vlmeta_cold = meta_cold.short_path,
            vlmeta_warm = meta_warm.short_path,
            name = ctx.attr.name,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = all_outs)
    return [DefaultInfo(executable = runner, runfiles = runfiles)]

vela_cache_repro_test = rule(
    implementation = _vela_cache_repro_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file to compile six times across the cache pipeline.",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary (must support --emit-dir, --emit-meta-dir, --cache).",
        ),
    },
    test = True,
)
