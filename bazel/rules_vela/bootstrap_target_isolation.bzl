# TD-OPT-05e phase 2b guard: the BRIDGE COMPILER MUST NEVER COMPILE FOR A
# NON-HOST TARGET.
#
# WHY THIS EXISTS
# ---------------
# `bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` is the bridge compiler's
# Pass 1c: a hand-written table asserting an LLVM signature for ~51 runtime
# symbol names, which it also EMITS as a `declare` in every module it compiles.
# `src/codegen/typed_abi.vl` wraps the same pass in
# `if not codegen_target_is_bare_metal(&ctx)`, because host runtime shims are not
# linked for a bare-metal target and the table would then be describing functions
# that are not there. THE BRIDGE CANNOT EXPRESS THAT GUARD: its `CodegenCtx` has
# no `target_flags` field at all -- it is structurally target-unaware. The
# omission is forced, not chosen, and it is documented at length in that file's
# "NO BARE-METAL GUARD, AND THAT IS FORCED" block.
#
# So the safety of the whole table is a property of the BUILD GRAPH: the bridge
# compiler (`//bootstrap/stage2:velac2_bootstrap`) is only ever handed the host
# compiler, the host stdlib and the runtime headers. Until now that was a
# paragraph of prose plus a hand audit. It is worth more than that, because the
# five bare-metal crt0s define several of the table's names with DIFFERENT
# signatures -- and not merely different-but-compatible ones:
#
#   bootstrap/stage2/runtime/platform/avr_crt0.ll:125
#       define i16 @byte_at(i16, i16) addrspace(1)
#   bootstrap/stage2/runtime/platform/arm32_crt0.ll:103    define i32 @byte_at(i32, i32)
#   bootstrap/stage2/runtime/platform/aarch64_crt0.ll:104  define i64 @byte_at(i64, i64)
#   bootstrap/stage2/runtime/platform/x86_64_crt0.ll:71    define i64 @byte_at(i64, i64)
#   bootstrap/stage2/runtime/platform/riscv64_crt0.ll:109  define i64 @byte_at(i64, i64)
#
# against the host's `define i64 @byte_at(ptr %self, i64 %index)`
# (`bootstrap/stage1/stdlib0/string/string_shims.ll:43`), which is what the table
# states. That is a WIDTH mismatch (i16/i32/i64) plus ptr-vs-i64 at p0 -- note
# even the 64-bit crt0s take `i64`, not `ptr`. `len` has the identical five-way
# split. By contrast the crt0 `println`/`eprintln` mismatch the table's header
# has discussed since TD-OPT-05c is only void-vs-value. `byte_at` is what made
# converting the prose into a check worth doing.
#
# TWO DIRECTIONS, AND THE COVERAGE IS A MEASURED CENSUS, NOT AN ABSOLUTE
# ----------------------------------------------------------------------
# An earlier revision of this comment said "the ONLY two rules that link a crt0"
# and "the ONLY two that pass `--target` to a compiler at all". BOTH WERE FALSE,
# and review found them repeated in four places. `vela_cross_test` has no
# `runtime` attribute and links nothing -- it runs `--emit obj|asm`; and
# `cli_test.bzl` passes `--target x86_64-unknown-linux-gnu`, quite apart from
# this file's own second function existing precisely because `defs.bzl` rules can
# pass `--target` too, which made the second claim self-contradicting. What
# follows is the census the claims should have been. Re-derive it with
# `grep -l '"compiler": attr' bazel/rules_vela/*.bzl` and check three properties
# per rule: a `runtime` attr, a literal `--target` handed to the *vela* compiler
# (not the clang `--target=$VELA_CROSS_TARGET` link flag, which `defs.bzl` and
# `test.bzl` also carry), and a `compiler_flags` string list.
#
#   * `reject_bootstrap_compiler_for_cross_target` -- for a rule that hands the
#     compiler a `--target` unconditionally, or links a crt0. Three rules, all
#     hooked: `vela_qemu_test` (qemu.bzl -- the ONLY rule whose instances link a
#     crt0, verified by `rdeps` of the five crt0 targets returning 16
#     `vela_qemu_test` labels and nothing else), `vela_cross_test`
#     (cross_test.bzl) and `vela_cli_test` (cli_test.bzl). All 18 instances carry
#     `compiler = "//bootstrap/stage2:velac2"` today.
#   * `reject_cross_target_flag_for_bootstrap_compiler` -- for a rule with a
#     free-form `compiler_flags` string list, through which `--target` can reach
#     the compiler without the rule knowing. SEVEN rules in five files, all
#     hooked: `vela_compile`, `vela_library`, `vela_project` (defs.bzl),
#     `vela_ir_test` (ir_test.bzl), `vela_test` (test.bzl), `vela_multi_test`
#     (multi_test.bzl); `vela_qemu_test` also has one but takes the stronger
#     check above instead. Modelled on `_reject_p050_nonfatal` in defs.bzl,
#     including its shell-splitting caveat.
#
# `vela_ir_test` IS THE ONE THAT MATTERED AND IT WAS MISSED IN THE FIRST CUT.
# It is the intersection of both risks: **the only `--target`-in-`compiler_flags`
# uses in the whole tree are six `vela_ir_test` targets** (bootstrap/tests
# BUILD.bazel:2093, 2109, 2127, 2143, 7193, 7208 -- avr/wasm32/aarch64, all
# `compiler = velac2`), AND `//bootstrap/tests:t942_bridge_pass1b_ir` is a
# `vela_ir_test` with `compiler = velac2_bootstrap`, the tree's only
# velac2_bootstrap compile edge outside defs.bzl. Adding a `--target` to that
# fixture -- a plausible next edit, since it exists to pin bridge behaviour --
# was silently accepted. `vela_test` and `vela_multi_test` are hooked for
# symmetry rather than for a live risk: they take the same two attributes, so the
# same edit is expressible there, and an unhooked rule beside two hooked ones is
# a boundary the next author cannot infer. The predicate is a no-op unless the
# compiler is the bridge, so the cost is zero.
#
# A 32-BIT HOSTED TRIPLE IS A HAZARD TOO, WITHOUT ANY crt0. `src/` sizes the
# native integer with `codegen_target_ptr_bits`; the bridge hard-codes
# `ctx.ty_i64`. So a target whose pointer width is not 64 makes the table's
# `i64`/`ptr` claims wrong regardless of which runtime is linked. That is why the
# flag check is not scoped to bare-metal triples.
#
# WHY NOT A TEST, WHICH IS THIS REPO'S USUAL SHAPE FOR A STANDING ASSUMPTION
# -------------------------------------------------------------------------
# A `bazel query` formulation exists and is exact --
#     deps(attr(compiler, "velac2_bootstrap", //bootstrap/...))
#         intersect (the five crt0 targets)
# must be empty, and it is -- but it cannot be wired into a test. `genquery`
# requires `scope` to be a concrete label list, so the guard's universe would
# have to be hardcoded, and the universe is exactly the thing that must not rot:
# a NEW `compiler = velac2_bootstrap` target added outside the list would be
# unscanned while the test stayed green. That is the P-LIVE-069 failure mode.
#
# Note also that the invariant is NOT expressible as "no target depends on both
# `velac2_bootstrap` and a crt0". Measured: all 17 cross/QEMU targets DO depend
# on `velac2_bootstrap`, because `velac2` -- the src/ compiler they use -- is
# built by it. The invariant is about the COMPILATION edge (`compiler = `), not
# the dependency edge, which is why it lives in the rules that own that edge.
#
# An analysis-time `fail()` needs no list, is evaluated for every instance of
# those rules on every `bazel build` / `bazel test //bootstrap/...`, and fires at
# the moment the bad edge is created rather than in a later test run. That is
# strictly stronger than a test target here, at the cost of not appearing as a
# name in the test log -- so it is documented at the registration in
# typed_abi_rt.vl, where a reader of the table will meet it.
#
# HOW TO SEE BOTH FIRE, and both were demonstrated then reverted:
#   compiler = "//bootstrap/stage2:velac2_bootstrap" on
#     //bootstrap/tests:t700_avr_hello                     -> analysis fails
#   compiler_flags = ["--target", "avr-atmel-none"] on
#     //bootstrap/tests:t942_bridge_pass1b_ir              -> analysis fails
#   the same flag on //bootstrap/stage2:selfcompile_ll (compiled by velac2)
#     and the six existing vela_ir_test --target uses      -> analyse CLEAN,
#     which is required: passing --target to velac2 is the whole point of
#     vela_qemu_test, t338_cross_compile and t919/t920/t921/t922/t750/t751.

# `//bootstrap/stage2:velac2_bootstrap` is the velac1-built bridge compiler.
# Matched on the target NAME, not the full label: the package could move, and a
# rename to something like `velac2_bootstrap_v2` should still trip -- hence the
# prefix test below rather than equality.
_BOOTSTRAP_COMPILER_NAME = "velac2_bootstrap"

_WHY = (
    "The bridge compiler's Pass 1c signature table " +
    "(bootstrap/stage2/bridge/codegen/typed_abi_rt.vl) declares ~51 HOST " +
    "runtime symbols in every module it compiles, and it has NO bare-metal " +
    "guard -- the bridge's CodegenCtx has no target_flags field, so it cannot " +
    "express one (see that file's \"NO BARE-METAL GUARD, AND THAT IS FORCED\"). " +
    "Several of those names are defined by the five runtime/platform/*_crt0.ll " +
    "with different signatures: @byte_at and @len are i16/i32/i64 across the " +
    "crt0s against the host's i64(ptr, i64), i.e. a WIDTH mismatch plus " +
    "ptr-vs-i64 at p0. Use //bootstrap/stage2:velac2 (the src/ compiler), " +
    "whose Pass 1c is behind `not codegen_target_is_bare_metal`. If the bridge " +
    "genuinely needs a target, move that table behind a target guard FIRST."
)

def _is_bootstrap_compiler(label):
    return label != None and label.name.startswith(_BOOTSTRAP_COMPILER_NAME)

def reject_bootstrap_compiler_for_cross_target(target_name, compiler_label):
    """Fail if a crt0-linking / `--target`-passing rule names the bridge compiler.

    `compiler_label` is `ctx.attr.compiler.label` (or `ctx.file.compiler.owner`).
    """
    if _is_bootstrap_compiler(compiler_label):
        fail(
            "{name}: compiler = {label} is the velac1-built BRIDGE compiler, ".format(
                name = target_name,
                label = compiler_label,
            ) +
            "which must never compile for a non-host target. " + _WHY,
        )

def reject_cross_target_flag_for_bootstrap_compiler(target_name, compiler_label, compiler_flags):
    """Fail if a velac2_bootstrap-compiled target passes `--target` in flags.

    The reverse direction of the check above: no crt0 is involved, but a cross
    target on the bridge compiler puts the same host table into IR meant for a
    different architecture.

    Only checked for the bridge compiler. `//bootstrap/stage2:velac2` may take
    `--target` freely -- that is what `vela_qemu_test` and `t338_cross_compile`
    do, and it is safe there precisely because src/ has the guard.
    """
    if not _is_bootstrap_compiler(compiler_label):
        return

    # Elements are eventually concatenated into an unquoted shell command, so
    # any shell whitespace or quote can split one starlark string into several
    # argv tokens. Same normalisation as _reject_p050_nonfatal in defs.bzl.
    # `--target=<triple>` and `--target <triple>` are both accepted by
    # src/main.vl's argument parser, so match on the prefix as well as equality.
    for raw in compiler_flags:
        stripped = raw.replace("'", " ").replace("\"", " ").replace("\t", " ").replace("\n", " ")
        for f in stripped.split(" "):
            if f == "--target" or f.startswith("--target="):
                fail(
                    "{name}: --target must not be passed to the velac1-built ".format(name = target_name) +
                    "BRIDGE compiler ({label}) via compiler_flags. ".format(label = compiler_label) +
                    _WHY,
                )
