# Embedded Memory: Arenas and Containers

> **Status**: ANALYSIS + DESIGN — measured 2026-08-08
> **Question 1**: Should Vela use memory arenas for constrained targets?
> **Question 2**: Do we need `List<T>` on an MCU? What are the alternatives
> that stay fast *and* compact?
> **Related**: DEC-049 (allocator architecture, PROPOSED), DEC-051 (stdlib
> tiers), `ASYNC_PROFILES.md` §3.3 (coroutine frames)

---

## 0. Summary

**Arenas: yes — and they are the single most important missing piece.** But
Vela does not have one. It has *four* independent models of an arena that
allocate nothing, one 164-byte stage1 stub that `mmap`s a whole page per
allocation and never frees, and 400 lines of dead checker code. `Arena.create()`
in user code produces an undefined symbol.

**`List<T>` on an MCU: no.** The alternative already existed in the grammar and
was thrown away by the checker: `[N]T` parsed, then the size was discarded and
codegen lowered it to a pointer, so `const xs: [4]i64 = [1,2,3,4]` — the most
basic embedded idiom there is — emitted **two heap allocations**.

> **Update 2026-08-09 — task EM1 landed.** `[N]T` is now real: the extent is
> const-folded in the checker, codegen emits a genuine `[N x T]` with an
> `alloca` (or an `internal constant` in `.rodata` for all-constant `const`
> arrays), and indexing uses `getelementptr`. Zero heap allocation, zero
> `List.*` calls. **Scope: local `var`/`const` bindings only** — see §2.3.

Neither of these is a perf-vs-size tradeoff. For fixed-extent data, inline
storage is smaller *and* faster on every target. The tradeoff only appears for
genuinely dynamic collections.

---

## 1. Arenas

### 1.1 What exists

| Component | Real? | Evidence |
|---|---|---|
| `src/runtime/arena_bump.vl` (167 L) | **Model** | "Logical bump allocator model … for checker-time validation" (`:1-2`). `BumpState` has no base pointer; `try_bump` returns an integer offset |
| `src/runtime/alloc/alloc.vl` (495 L) | **Model** | Config structs + validators. `emit_alloc_globals()` (`:318`) has **zero call sites** |
| `src/runtime/alloc/arena_ops.vl` (398 L) | **Model** | Correct alignment math over a fabricated `base: i64`; nothing is mapped |
| `src/runtime/alloc/multicore.vl` (523 L) | **Model** | Pure config enums (DEC-124, PROPOSED) |
| `src/checker/arena.vl` (400 L) | **Dead** | `register_arena_type()` is never called from `define_builtins()` |
| `stage1/stdlib0/mem/arena_shims.ll` | **Real, 164 B** | but see below |

The one real implementation is not a bump allocator:

```llvm
; arena_shims.ll:37-42
define ptr @Arena.alloc(ptr %self, i64 %size, i64 %align) {
  %x = call i64 @page_alloc(i64 %size)      ; -> mmap, rounded to 4096
  ...
}
```

One `mmap` per allocation, page-granular, `align` ignored, `Arena.destroy` is
`ret void`, `bytes_allocated` returns 0. **Allocating 8 bytes costs 4096.**

And it is not reachable from user code. Verified:

```
$ velac2 --emit obj arena_test.vl && clang -o bin arena.o
Undefined symbols for architecture arm64:
  "_Arena.create", referenced from: ___vela_user_main
  "_Arena.destroy", referenced from: ___vela_user_main
```

(Note the emitted call is also another instance of **H-S2-009**:
`call i64 @Arena.destroy(ptr %a1)` against `declare i64 @Arena.destroy(i64)`.)

### 1.2 What actually allocates today

Codegen emits `LLVMBuildMalloc` at **5 sites** and `LLVMBuildFree` at **zero**:

| Construct | Path | Freed? |
|---|---|---|
| **Every struct literal** | `malloc(sizeof)` — `expr_compound.vl:607` | never |
| Payload enum construction | `malloc` — `decl_types.vl:755,774` | never |
| `List<T>` | `malloc(24)` header + `malloc(cap*sz)` | never |
| `Map` | `malloc(48)` + 3 more | only old arrays on rehash |
| String concat | `malloc(len_a+len_b+9)` **per concat** | never |

`expr_compound.vl:605-607` states the reason plainly: *"Allocate struct on HEAP
via LLVMBuildMalloc. Stack alloca creates dangling pointers when struct escapes
the function."* No escape-analysis result is consumed, so **every** struct
literal heap-allocates and leaks — even ones that provably do not escape.

The MIR *does* compute escape information (`ASYNC_PERF_ANALYSIS` build logs show
`MIR escapes: 221 escaping, 479 stack-promotable`). **479 stack-promotable
allocations per compile are being ignored.**

### 1.3 Why arenas are exactly right for MCU

An arena's supposed weakness — no per-object free — is a *virtue* on an MCU:

| Property | malloc/free | Bump arena |
|---|---|---|
| Fragmentation | unbounded, unpredictable | **none** |
| Alloc cost | variable, hundreds of cycles | **pointer add, ~3 cycles** |
| Free cost | variable | **zero** (reset the whole region) |
| Metadata per object | 8–16 B header | **0** |
| Code size | libc allocator, 2–5 KB | **~100 B** |
| Worst-case timing | non-deterministic | **deterministic** |
| Backing store | needs `mmap`/`sbrk` | **a `.bss` array** |

For a scope-structured workload the arena wins outright. The current design is
the *worst* of both: heap semantics (malloc per object, per-object metadata,
libc dependency) with arena lifetime behavior (nothing is ever freed).

### 1.4 On the Rust comparison

> *"Rust handles that, but it's quite huge part due to borrow-approach."*

Worth separating, because the premise affects the design choice:

**The borrow checker costs nothing at runtime or in binary size.** It is a
compile-time analysis; it emits no code, no metadata, no checks. This repo
already measured the consequence — `BENCHMARKS.md:119-122`:

> "Rust `no_std` binaries are the same size as C (within 1 KB). The 4 MB
> overhead comes entirely from Rust's standard library."

What is actually big in Rust embedded is (a) `std`, (b) **monomorphization**
— one copy of `Vec<T>` per `T`, (c) `core::fmt`, (d) panic/unwind machinery.
None of it is ownership tracking.

The relevant lesson is what Rust embedded *actually does*: it does not use
arenas much, it uses **`heapless`** — fixed-capacity containers with inline
storage and no allocator at all (`heapless::Vec<T, N>`, `heapless::String<N>`).
That is closer to §2's answer than to §1's.

Where Vela has a genuine advantage: arena/region semantics without lifetime
annotations. Rust arena crates (`bumpalo`, `typed-arena`) are awkward precisely
*because* lifetimes must be threaded through the type system. Vela's checker
already models arena scopes (`mir/lifetime.vl`, `mir/passes.vl:286`) — it just
isn't connected to an allocator. **This is a real differentiator that is
currently 100% unrealized.**

---

## 2. Containers

### 2.1 `List<T>` — the good news first

**`List<T>` is type-erased, not monomorphized.** One runtime copy regardless of
how many `T` you instantiate. Verified across all 135 generated modules of the
self-hosted compiler: exactly 20 distinct `@List*` symbols, zero mangled
per-type instantiations. `codegen.vl:943` collapses `List`/`Map` to `ty_ptr`.

This is the right call for code size and it is the opposite of Rust's problem.

| Runtime object | `__TEXT,__text` |
|---|---|
| `typed_list.o` | 436 B |
| `list.o` (untyped) | 752 B |
| `typed_map.o` | 1612 B |
| `map.o` (untyped) | 1312 B |
| `string_ops.o` | 872 B |

### 2.2 The bad news

1. **Header is 24 B and hardcoded 64-bit.** `typed_list.ll:20` is
   `malloc(24)` with `{ptr, i64, i64}` and `i64` params — while codegen emits
   `i16` args on AVR. The 32-bit layout is a *comment* (`typed_list.ll:5`),
   not code.
2. **No free path, ever.** The untyped `List` leaks every growth generation
   (initial cap 16, then doubling, `malloc`+`memcpy`, old buffer abandoned).
3. **Untyped fallback is 8 bytes per element for every type** — and it is the
   default whenever a `List<T>` annotation is not visible at the use site.
4. **No allocator on bare metal.** No `malloc` in any `platform/*_crt0.ll`.
   `List`, `Map`, and `__vela_string_concat` do not link.

Concrete: 100 × `u8`.

| Path | Live | Leaked | Total |
|---|---|---|---|
| `List<u8>` typed | 24 + 128 | 0 | **152 B** |
| `List` untyped | 24 + 1024 | 896 | **1944 B** |
| `[100]u8` inline | 100 | 0 | **100 B** |

The untyped path alone exceeds an ATmega328P's entire 2 KB SRAM — for 100
bytes of payload.

`Map` is worse: a fresh typed `Map<string,i64>` is 184 B across **4** heap
chunks before a single insert (codegen always passes `initial_cap = 8`,
`map_typed.vl:74`); the untyped `Map` is 544 B minimum.

### 2.3 `[N]T` fixed arrays — RESOLVED (task EM1, 2026-08-09)

Retained because the before/after is the clearest statement of why this mattered.

**Before.** `parser/type_expr.vl:62-68` parsed `[N]T` into
`ArrayTypeExpr { size: Expr, elem }`; the checker then discarded the size
(`ArrayTypeInfo{ size: 0 }`) and codegen lowered the type to `ty_ptr`.
`const xs: [4]i64 = [1, 2, 3, 4]` emitted:

```llvm
%array    = call i64 @List.with_capacity(i64 4)
%arr.push = call i64 @List.push(i64 %array, i64 1)   ; x4
```
Two heap allocations and four calls for 32 bytes of constant data, and no link
on bare metal.

**After.**
```llvm
@__fa_xs_1 = internal constant [4 x i64] [i64 1, i64 2, i64 3, i64 4]
; and for a `var`:
%ys      = alloca [6 x i64], align 8
%fa.elem = getelementptr inbounds i64, ptr %ys, i64 0
```
Zero `malloc`, zero `List.*`, real `[N x T]` types — locked in by
`t997_fixed_array_ir`, whose `reject_patterns` include `malloc`,
`List.with_capacity`, `List.push` and `List.__index`.

**Compile-time bounds checking was not merely dead — it was inverted.** With
`size` hardcoded to 0, `checker/bounds.vl:49` (`val >= arr.size`) rejected
*every* non-negative constant index, so `[N]T` was unusable in practice. It now
accepts `xs[N-1]` and rejects `xs[N]`, on both the `--check` path and the
codegen path.

#### Implementation note

The extent is carried as a **descriptor string** (`[4]i64`, or `[4]i64:ro` for
the read-only form) in the codegen symbol table, with the base address held as a
native-width integer. `codegen.vl:775` still reads
`TypeExpr.Array(_) => ty_ptr`; the fixed-array path intercepts earlier via
`fa_*` guards in `codegen/array_fixed.vl`. Descriptors begin with `[` (byte 91),
so `is_ptr_type`'s uppercase heuristic (65..90) never misclassifies them.
**Residual hazard:** any `[N]T` reaching `resolve_type_expr_to_llvm` without an
`fa_*` guard still silently becomes a pointer — which is why every unsupported
position is an explicit hard error rather than a fallthrough.

#### Scope — local bindings only

A fixed array has no 24-byte `List` header, so leaking its base address into
anything expecting a `List` is memory-unsafe. Every such position is a hard
compile error: function **parameter**, **return type**, **struct field**,
**closure capture**, **call argument**, **`&xs`**, whole-array assignment or
rebinding (`var y = xs`), and **slicing**. Only `len()` and indexing are
available as operations.

`&[T]` slices still carry **no length** (`SliceTypeInfo` has only `elem`), which
is exactly why arrays cannot cross a function boundary — **task EM2
(fat-pointer slices) is the blocker**, and the highest-value follow-up.

**Still open:** no bounds check on *dynamic* indices (TD-ARR-01); cross-file
`const N` not visible; element types limited to integers and `bool` no wider
than the target word; no const generics (DEC-077..088, PROPOSED).

### 2.4 What does not exist

No bitset. No `FixedVec`/`ArrayVec`/inline-capacity list. No `Set` (despite
`std.collections` advertising "lists, maps, sets"). No const generics.

And `std.collections`'s own "bounded" types are not bounded —
`coll_ring_push` (`stdlib/collections.vl:238-255`) **rebuilds the entire
backing `List` on every push**, leaking the old one. Same for `coll_set_remove`
and `coll_queue_pop`.

### 2.5 The gate is backwards

`checker/tier_gate.vl:41` puts `std.collections` at **tier 0**, and `:99-103`
caps bare-metal targets at **tier 0**. So `List` and `Map` are *explicitly
permitted* on AVR — the one place they cannot possibly work.

`has_heap` metadata exists (`platform/profile.vl:71`, AVR → false) and is read
by nothing outside its own validator.

Also: anything that transitively links `json_inline_buf.ll` pulls in
`@__vela_json_inline_buf = internal global [98304 x i8]` — **96 KB of BSS**
(`json_inline_buf.ll:7`).

---

## 3. Proposal: three container tiers, gated by allocator capability

| Tier | Needs | Contents | Targets |
|---|---|---|---|
| **C0 — Inline** | *nothing* | `[N]T` arrays, `&[T]`/`&mut [T]` slices with length, `Bitset<N>`, fixed ring buffer over `[N]T` | **all**, incl. AVR / Cortex-M |
| **C1 — Arena** | a bump region (may be a `.bss` array) | growable containers with arena lifetime; arena-built strings | MCU with a static pool, and every OS target |
| **C2 — Heap** | `malloc`/`free` | `List<T>`, `Map<K,V>` as today | OS targets only |

Enforcement reuses the existing mechanism: `checker/tier_gate.vl` already
rejects modules by target. Extend it to gate on an **allocator capability**
derived from `runtime_profile_for_target()` (which already computes
`alloc_layer_zero` and `has_heap`, and currently discards both).

Rule: `C2` requires `has_heap`. `C1` requires a configured arena. `C0` is
always available. A bare-metal target gets `C0` plus `C1`-if-a-pool-is-declared.

### 3.1 Why this is not a perf/size tradeoff

For fixed-extent data, inline storage wins on **both** axes:

| | `List<T>` today | `[N]T` |
|---|---|---|
| Indirection | header → data buffer (2 loads) | **0** (data is the value) |
| Bytes for 100 × u8 | 152 (typed) / 1944 (untyped) | **100** |
| Growth check per push | yes | **none** |
| Allocation | 2 mallocs | **none** |
| Cache behaviour | header and data in different lines | **contiguous** |
| Bounds check | runtime only (size unknown) | **compile-time possible** |

The genuine tradeoff appears only for collections whose size is not known
statically — and that is exactly what C1/C2 are for.

### 3.2 Allocation strategy per profile

Pairs with `ASYNC_PROFILES.md`:

| Profile | Struct literals | Containers | Backing |
|---|---|---|---|
| `throughput` | stack-promote when non-escaping, else heap | C2 | libc malloc |
| `balanced` | stack-promote, else arena | C1 + C2 | arena over mmap |
| `compact` | **stack or arena only; heap forbidden** | **C0 + C1** | **`.bss` static pool** |

---

## 4. Implementation plan

Ordered by leverage. Effort in engineer-days.

> **Naming:** this track is prefixed **EM** (Embedded Memory). Do not reuse a
> bare `M1`/`M2` — `M1` already means the **Core Language** milestone
> (`TECH_DEBT.md`, tagged `stage2-m1`).

| # | Work | Effort | Why |
|---|---|---|---|
| ~~**EM1**~~ | ~~Stop discarding `[N]T`'s size~~ — **DONE 2026-08-09**. Extent const-folded; real `[N x T]` via `alloca`/`.rodata`; GEP indexing. Local bindings only (§2.3) | 8–13 d | Unblocked EM2/EM7. Revived compile-time bounds checking, which was *inverted* rather than merely dead. Guarded by 6 positive + 5 negative tests |
| **EM2** | **Fat-pointer slices** — `&[T]` as `{ptr, len}` so arrays can be passed safely | 5–8 d | Without this, `[N]T` is unusable across function boundaries |
| **EM3** | **Consume the escape analysis that already runs.** MIR reports ~479 stack-promotable allocations per compile; `expr_compound.vl:607` ignores all of them | 8–13 d | Removes most `malloc` traffic on *every* target, not just MCU |
| **EM4** | **A real bump arena** — `.bss`-backed, scope-reset, no per-object free. Replace the four models and the `mmap`-per-alloc stub | 13–21 d | The C1 tier. Also the natural target for M3's non-promotable allocations |
| **EM5** | **Allocator-capability gating** in `tier_gate.vl`, driven by `runtime_profile_for_target()` | 3–5 d | Makes `List` on AVR a compile error instead of a link error |
| **EM6** | **Target-width container headers** — `typed_list.ll` must stop hardcoding `{ptr,i64,i64}`/`malloc(24)` | 5–8 d | 24 B → 6 B on AVR |
| **EM7** | `Bitset<N>` + fixed ring buffer over `[N]T` in C0 | 5–8 d | Covers the common embedded patterns without an allocator |
| **EM8** | Fix `std.collections`' rebuild-per-mutation containers | 3–5 d | Currently O(n) allocations + a full leak per push |

**EM2–EM3 are now the high-leverage set (~13–21 d)** and they benefit servers
as much as MCUs — EM3 (consuming the escape analysis that already runs) is pure
win on every target.

---

## 5. Open questions

1. **Const generics.** `[N]T` with a literal or `const` N covers most cases.
   `struct RingBuffer<T, const N: u64>` needs const generics (DEC-077..088,
   PROPOSED). Recommend shipping `[N]T` first and deferring const generics.
2. **Should `[N]T` be a value type?** If arrays are values, passing one copies
   it — bad for large N. If they are always by-reference, `[N]T` inside a
   struct needs care. Recommend: value type, with `&[T]` for passing.
3. **Arena scoping syntax.** Implicit (function scope) or explicit
   (`arena { ... }` block)? The MIR already models arena scopes; the language
   surface is undecided.
4. **What happens when an arena is exhausted on an MCU?** Panic, return an
   error, or a compile-time proof of sufficiency? DEC-125's static task array
   suggests the third is achievable for bounded workloads.
5. **String.** Every concat allocates `len_a+len_b+9` and leaks. C0 needs a
   fixed `[N]u8` string builder; that is arguably M7's scope.
