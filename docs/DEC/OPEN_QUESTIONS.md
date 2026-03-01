# Vela — Open Questions Register

> Unresolved design questions that require more information, a working prototype,
> or cross-DEC consensus before a decision can be made.
>
> Questions with clear answers consistent with the Vela design vision have been
> resolved inline in their respective DEC files. This document captures only the
> genuinely deferred items — those where committing today would risk locking in
> the wrong answer.

**Last updated:** 2026-02-28

---

## Status Key

| Tag | Meaning |
|-----|---------|
| `DEFERRED` | Unblocked by another open decision; do not decide yet |
| `NEEDS-PROTOTYPE` | A working implementation is needed before the design can be validated |
| `PENDING-DECISION` | All inputs are available; needs a deliberate design session |

---

## OQ-001: DMA Descriptor Support in Peripherals

**Status:** `DEFERRED`
**Related DECs:** DEC-043 ([10.md](10.md)), DEC-017 ([02.md](02.md)), DEC-018 ([02.md](02.md))

### Question

Should `periph` blocks express DMA channel descriptions alongside register maps
and interrupt declarations? If so, how are DMA buffer lifetimes represented?

```vela
// Hypothetical — not yet decided
periph DMA1 @ 0x4002_0000 {
    channel<0>: DmaChannel {
        src:  reg CCR  [0..31]
        dst:  reg CMAR [0..31]
        len:  reg CNDTR
        irq:  vector 11, priority 2
        // ??? how to express: caller lends buffer, DMA owns it until completion
    }
}
```

### Why Deferred

DMA buffer descriptors involve **ownership transfer**: a buffer is lent to the
DMA controller and must not be aliased by the CPU until the completion IRQ fires.
This is a first-class ownership concept that requires the arena/capture model to
be finalized:

- DEC-017 must define what "lending" a slice to a non-Vela actor means
- DEC-018 must establish how closures (e.g., completion callbacks) can hold
  references to a lent-but-not-yet-returned buffer

A premature DMA descriptor design risks either permitting unsafe aliasing or
over-constraining the arena design in ways we'd later regret.

**Unblocked by:** DEC-017 (Variable Capture Model) + DEC-018 (Arena-Compatible Closures) reaching ACCEPTED status.

---

## OQ-002: Stable MIR Interface for Third-Party Passes

**Status:** `DEFERRED`
**Related DECs:** DEC-053 ([17.md](17.md))

### Question

Should Vela MIR be a versioned, stable serialization format that third-party
tools can write optimization passes against — independent of the Vela compiler
version?

### Why Deferred

Stabilizing MIR before the language semantics are frozen creates **permanent
maintenance debt**. Any language change that touches control flow, ownership
representation, or effect tracking requires a MIR version bump and a migration
path for existing passes. At the current design stage, too many DECs are still
PROPOSED to guarantee MIR stability without immediately breaking it.

The right time to stabilize is after core DECs 001–035 all reach ACCEPTED status
and a reference compiler implementation exists. Stabilizing earlier locks in
design decisions we may need to revise.

**Approach when ready:**
- Define MIR as a versioned protobuf schema for machine-friendly interchange
- Expose a `vela mir dump --format=proto` command
- Guarantee backward-compatible evolution (new fields, no field removal) within
  a major compiler version

**Unblocked by:** DECs 001–035 reaching ACCEPTED status + reference compiler MIR stage implemented.

---

## OQ-003: IFDS Taint Analysis Performance at Scale

**Status:** `NEEDS-PROTOTYPE`
**Related DECs:** DEC-089 ([24.md](24.md))

### Question

Is IFDS-based `Unmeasured<T>` taint analysis — O(E·D³) where E = edges and D =
taint domain size — feasible for production UEFI firmware builds (~200 modules,
~500K lines total of Vela-compiled code) within a normal CI time budget (≤ 5
minutes for incremental builds)?

### Why Deferred

The theoretical complexity is bounded but constant factors are unknown without
measurement. Two critical sub-questions also need resolution before design:

1. **Whole-program or per-module?** Per-module taint analysis is faster but
   misses cross-module `Unmeasured<T>` flows. Whole-program is more precise but
   scales worse. The right answer depends on whether the module boundary is also
   a trust boundary (it is for `@trust(ffi)`, less clear for same-trust modules).

2. **Where does it run?** In the normal compiler pipeline, or as a separate
   `vela audit` pass? Normal pipeline integration gives the best UX but adds to
   every build. Separate pass allows opting in.

**Next step:** Implement a prototype taint pass against 2–3 representative UEFI
module graphs (synthesized from real UEFI source structure) and measure wall-clock
time on standard CI hardware (4-core, 8GB RAM).

**Unblocked by:** Compiler MIR stage + IFDS prototype

---

## OQ-004: Variable Capture Model & Arena-Compatible Closures

**Status:** `PENDING-DECISION` (but requires DEC-017 to be written first)
**Related DECs:** DEC-017, DEC-018 ([02.md](02.md)), DEC-020–024 ([03.md](03.md))

### Questions

The full capture model for Vela closures has several interacting decisions:

1. **What can a closure capture?**
   - `const` bindings: always safe
   - `var` bindings by copy: safe if the type is `Copy`
   - `var` bindings by reference (`&T` or `&mut T`): requires the closure not to
     outlive the binding — how is this enforced without lifetime annotations?

2. **Arena interaction.** Can a closure capture a reference to arena-allocated
   data? If the arena is destroyed while the closure is still live, that's a
   use-after-free. Options:
   - Closures may only capture arena refs if the closure lifetime is bounded by
     the arena scope (requires scope-checking)
   - Closures that capture arena refs are `arena-scoped` and cannot escape
   - Closures may not capture arena refs at all (restrictive)

3. **Async + captures.** An `async fn` closure that awaits suspends across await
   points while holding captures. This means captured references must be valid
   for the entire duration of the coroutine, not just the synchronous portion.
   How does this interact with arena lifetimes?

4. **`errdefer` and captures.** `errdefer` blocks run on early return due to
   errors. Can an `errdefer` body reference variables that were declared after
   the `errdefer` statement?

### Why Not Decided Yet

These questions interact in a chain:
- DEC-017 capture rules constrain DEC-018 closure semantics
- DEC-018 arena restrictions constrain DEC-020 async task behavior
- Getting DEC-017 wrong invalidates the cascade

**Recommended sequencing:**

1. Define DEC-017: basic capture rules for non-async closures
2. Derive DEC-018: arena-scoped closure restrictions from DEC-017
3. Validate DEC-020–024 async model against DEC-018 results
4. Decide `errdefer` capture scope as part of DEC-019

**Unblocked by:** Design session focused on DEC-017 first.

---

## OQ-005: Async & Concurrency Model — Open Sub-Questions

**Status:** `DEFERRED` (waiting on OQ-004)
**Related DECs:** DEC-020–024 ([03.md](03.md)), DEC-052 ([16.md](16.md))

### Questions

Even after the overall stackless coroutine model (DEC-020) and `taskgroup`
(DEC-022) are accepted as the right direction, several implementation-level
design questions remain:

| Sub-question | Why it's open |
|---|---|
| Can `taskgroup` tasks share an arena, or does each task get its own? | Depends on whether the arena is thread-safe; if tasks may run concurrently, sharing requires atomics or per-task sub-arenas |
| What happens to a channel `send`/`recv` when the `taskgroup` is cancelled? | Needs a defined cancellation propagation model (Go's context? structured cancellation? error type?) |
| Postfix `await` precedence: `result = fetch_data(url) await ??` — does `await` bind tighter than `??`? | Operator interleaving needs a formal definition to avoid ambiguous generation |
| Can a `gpu fn` be `async`? | Device kernels have no concept of suspending; but host-side launch is inherently async. Separation of concerns needs formal expression. |
| Executor API surface on bare-metal vs. WASM vs. OS | DEC-024 says "pluggable" but the abstraction boundary isn't defined |

### Partially Addressed

Several sub-questions in OQ-005 are now addressed by newer DECs:

| Sub-question | Addressed by |
|---|---|
| Can `taskgroup` tasks share an arena? | DEC-118 ([29.md](29.md)) defines shared vs. per-thread arenas; DEC-124 ([30.md](30.md)) covers multi-core arena strategies |
| Executor API on bare-metal vs. OS | DEC-122 ([30.md](30.md)) defines runtime lifecycle per profile; DEC-125 ([30.md](30.md)) details the bare-metal interrupt-driven executor |

**Remaining open sub-questions** still require OQ-004 resolution:
- Channel send/recv on taskgroup cancellation
- Postfix `await` precedence with `??`
- Can a `gpu fn` be `async`?

### Why Deferred

The async model directly depends on OQ-004 (capture semantics). Until closures
and arena interaction are resolved, it's impossible to fully specify what an
async frame is allowed to hold during a suspend point.

**Unblocked by:** OQ-004 resolution + DEC-052 (Runtime Profiles) reaching ACCEPTED.

---

## Questions That May Re-Open

These items were decided but touch areas where implementation feedback may surface
edge cases requiring revisit:

| Decision | Watch For |
|----------|-----------|
| `??` not allowed in `gpu fn` (DEC-098, [26.md](26.md)) | If device-side typed error output parameters become a common pattern, consider a `gpu_result<T,E>` output parameter convention |
| Linear `Unmeasured<T>` must-consume (DEC-089, [24.md](24.md)) | Ergonomics in test/debug code — will `Unmeasured::discard()` be too noisy? May need a `#[cfg(test)]`-only relaxation |
| Intel asm dialect only (DEC-045, [12.md](12.md)) | Community feedback from developers whose reference materials use ATT syntax |
| `#repr(C)` required for FFI structs (DEC-042, [09.md](09.md)) | Interaction with `#packed` + `#repr(C)` together — validate LLVM codegen produces correct layout |
| Per-module `@security_domain` default (DEC-091, [24.md](24.md)) | Verbosity in large firmware projects; glob override in `vela.toml` must be expressive enough |

---

## Adding New Open Questions

If you encounter a design question that cannot be resolved without more
information, add it here following this template:

```markdown
## OQ-NNN: Short Title

**Status:** `DEFERRED` | `NEEDS-PROTOTYPE` | `PENDING-DECISION`
**Related DECs:** DEC-NNN ([file.md](file.md))

### Question
[The specific question(s)]

### Why Deferred
[What information is missing, or which other DEC must be decided first]

**Unblocked by:** [specific prerequisite]
```
