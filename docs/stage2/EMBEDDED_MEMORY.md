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
> `List.*` calls. **Scope under EM1: local `var`/`const` bindings only.**
>
> **Update 2026-08-10 — task EM2 landed.** `&[T]`/`&mut [T]` now carry a
> length, so `&xs` and `xs[a..b]` work and arrays cross function boundaries
> as slices — see §2.4.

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

#### Scope — local bindings, plus `&[T]` borrows (EM2)

A fixed array has no 24-byte `List` header, so leaking its **bare base address**
into anything expecting a `List` is memory-unsafe. Positions that would leak it
are still hard compile errors: a bare `[N]T` as a function **parameter**,
**return type**, **struct field**, **closure capture** or **call argument**, and
whole-array assignment or rebinding (`var y = xs`).

**EM2 adds the safe spellings.** `&xs`, `&mut xs` and `xs[a..b]` build a 2-word
`{ptr,len}` header (§2.4) and may be passed as arguments and bound to locals.
Direct operations on the array itself remain `len()` and indexing.

**Still open:** no bounds check on *dynamic indices*, for arrays or slices
(TD-ARR-01) — dynamic slice *ranges* are clamped; cross-file `const N` not
visible; element types limited to integers and `bool` no wider than the target
word; no const generics (DEC-077..088, PROPOSED).

### 2.4 `&[T]` fat-pointer slices — RESOLVED (task EM2, 2026-08-10)

EM1 gave `[N]T` inline storage but no way to move it. EM2 gives `&[T]` a
runtime length, which is what lets an array cross a function boundary.

**Representation: a pointer to a 2-word header `{ptr data, iN len}`,
`alloca`'d in the entry block of the frame that creates it.** `iN` is the
target word (`i16` on AVR, `i32` on ARM32). The *address* of that header is
what travels — **one word on the wire, so there is no ABI change at all**.

```llvm
%sl.hdr  = alloca { ptr, i64 }, align 8        ; in the entry block
store ptr %sl.data.p, ptr %sl.data             ; data
store i64 4,          ptr %sl.len              ; len
%call = call i64 @sum_slice(ptr %sl.hdr)
```

A sub-slice is **one GEP and a folded length — no copy, no allocation**:

```llvm
%sl.sub = getelementptr inbounds i64, ptr %sl.base.p, i64 1
store ptr %sl.sub, ptr %sl.data5
store i64 2,       ptr %sl.len6                ; hi - lo
```

#### Why a boxed pair rather than two registers

This ABI has **no by-value aggregate at all** — verified repo-wide: zero
`sret`, `byval`, `insertvalue`, `extractvalue`, `AggregateRet`. Every value
crossing a boundary is one native integer or one `ptr`. Call arguments are
also keyed `$p0..$p9` (single digit; index ≥ 10 skips typed conversion), so
splitting one Vela parameter into two LLVM parameters would halve the
effective arity and silently collide keys past it.

The precedent is DEC-094's `dyn` "fat pointer", which despite the name is the
same thing: `dyn_dispatch.vl` allocas a `{ptr,ptr}` and passes its address.

A `string`-style length prefix (`len` at `ptr-8`) does **not** work for slices:
a sub-slice `xs[2..5]` cannot have its length in the eight bytes before it —
those bytes are `xs[1]`. That is precisely why the runtime `@slice` copies.

**Measured cost.** At `-O0`, one extra load per element access (header → data).
At `-O2` with the callee inlined, SROA promotes the header away entirely — zero
extra cost. With the callee out-of-line, both header loads hoist out of the
loop and the element loop auto-vectorizes.

#### Supported

`&xs`, `&mut xs`, `xs[a..b]` (and `..=`), `s[i]`, `s[i] = v`, `s[i] += v`,
`s.len()`, `for x in s`, and passing a slice as a function argument —
including temporaries such as `xs[a..b][i]` and `(&xs)[i]`.

Constant range bounds are checked at compile time. **Dynamic range bounds are
clamped** to `0 <= lo <= hi <= N`, so `len()` can never lie and a
length-driven loop can never walk off the end.

#### Rejected — the header lives in the creator's frame

Returning a slice; a slice-typed struct field, enum payload, or global;
assigning a slice into a field, a global, a `List` or a `Map`; capturing one in
a closure; re-slicing a slice; a `&[T]`-annotated binding initialised with
anything that is not a slice; element types outside integer/bool; and writing
through a shared `&[T]`.

#### Known laxities

- **`&mut` is not required to obtain a mutable slice.** `&xs` on a `var` array
  yields `&mut [T]`. This is because `UnaryExpr.is_mut` is *unreadable* —
  see **TD-STRUCT-01**, a pre-existing layout-truncation bug that also makes
  `const a: &mut i64 = &mut x` fail to type-check. Mutability is instead
  derived from the array's own storage class, so the direction that matters is
  safe: a `const` (`.rodata`) array can never yield a writable slice.
- **Dynamic *index* bounds are unchecked** (`s[i]`), matching `List`
  (TD-ARR-01). Only ranges are clamped.
- Cross-module mutability is carried through `.vlmeta`. In a bare
  `--emit-dir` build with neither a sidecar nor a forward declaration, the
  caller has no parameter type for the callee and the check cannot fire —
  a pre-existing limitation of that path, not slice-specific.

### 2.5 What does not exist

No bitset. No `FixedVec`/`ArrayVec`/inline-capacity list. No `Set` (despite
`std.collections` advertising "lists, maps, sets"). No const generics.

And `std.collections`'s own "bounded" types are not bounded —
`coll_ring_push` (`stdlib/collections.vl:238-255`) **rebuilds the entire
backing `List` on every push**, leaking the old one. Same for `coll_set_remove`
and `coll_queue_pop`.

### 2.6 The gate is backwards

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
| **C0 — Inline** | *nothing* | `[N]T` arrays (EM1 ✅), `&[T]`/`&mut [T]` fat-pointer slices (EM2 ✅), `Bitset<N>` + fixed ring buffer over `[N]T` (EM7, not yet) | **all**, incl. AVR / Cortex-M |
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
| ~~**EM2**~~ | ~~Fat-pointer slices — `&[T]` as `{ptr, len}`~~ — **DONE 2026-08-10**. Header is a 2-word entry-block `alloca`; its *address* on the wire, so zero ABI change (DEC-094 precedent). `&xs`, `&mut xs`, `xs[a..b]`, `s[i]`, `s[i] = v`, `s.len()`, `for x in s`, temporaries. Dynamic ranges clamped | 5–8 d | `[N]T` now crosses function boundaries. Also closed a latent H-S2-009 (`resolve_type_expr_to_llvm` had no Slice arm). 3 positive + 20 negative + 2 checker tests |
| **EM3** | **Consume the escape analysis that already runs.** MIR reports ~479 stack-promotable allocations per compile; `expr_compound.vl:607` ignores all of them | 8–13 d | Removes most `malloc` traffic on *every* target, not just MCU |
| **EM4** | **A real bump arena** — `.bss`-backed, scope-reset, no per-object free. Replace the four models and the `mmap`-per-alloc stub | 13–21 d | The C1 tier. Also the natural target for M3's non-promotable allocations |
| **EM5** | **Allocator-capability gating** in `tier_gate.vl`, driven by `runtime_profile_for_target()` | 3–5 d | Makes `List` on AVR a compile error instead of a link error |
| **EM6** | **Target-width container headers** — `typed_list.ll` must stop hardcoding `{ptr,i64,i64}`/`malloc(24)` | 5–8 d | 24 B → 6 B on AVR |
| **EM7** | `Bitset<N>` + fixed ring buffer over `[N]T` in C0 | 5–8 d | Covers the common embedded patterns without an allocator |
| **EM8** | Fix `std.collections`' rebuild-per-mutation containers | 3–5 d | Currently O(n) allocations + a full leak per push |

**EM3 is now the high-leverage item (~8–13 d)** and it benefits servers as much
as MCUs — consuming the escape analysis that already runs is pure win on every
target.

---

## 5. Open questions

1. **Const generics.** `[N]T` with a literal or `const` N covers most cases.
   `struct RingBuffer<T, const N: u64>` needs const generics (DEC-077..088,
   PROPOSED). Recommend shipping `[N]T` first and deferring const generics.
2. **Should `[N]T` be a value type?** **Half-resolved by EM2**: `&[T]` for
   passing is implemented and is the only supported way to move an array
   across a boundary. The by-value copy ABI is still not implemented —
   `var y = xs` and a `[N]T` parameter are both still hard errors — so the
   "value type" half is open.
3. **Arena scoping syntax.** Implicit (function scope) or explicit
   (`arena { ... }` block)? The MIR already models arena scopes; the language
   surface is undecided.
4. **What happens when an arena is exhausted on an MCU?** Panic, return an
   error, or a compile-time proof of sufficiency? DEC-125's static task array
   suggests the third is achievable for bounded workloads.
5. **String.** Every concat allocates `len_a+len_b+9` and leaks. C0 needs a
   fixed `[N]u8` string builder; that is arguably M7's scope.
