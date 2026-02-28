# Compiler safety guarantees for Vela: lessons from dead stores and static analysis

**The single most impactful design decision Vela can make is to treat security-sensitive memory clearing as a first-class language primitive, not a library afterthought.** Twenty years of CVEs, academic research, and static analysis findings converge on one conclusion: entire classes of bugs that consume enormous engineering effort in C/C++ — dead store elimination of security operations, null pointer dereferences, use-after-free, integer overflow — are preventable through language design rather than programmer discipline. This report synthesizes findings from the dead store elimination problem and PVS-Studio's decade of static analysis findings into concrete design recommendations for Vela's compiler.

---

## The dead store problem: a 20-year security failure

The dead store elimination (DSE) of security-sensitive `memset` calls is catalogued as **CWE-14** ("Compiler Removal of Code to Clear Buffers") and represents a fundamental tension between compiler optimization and security intent. When a C/C++ programmer writes `memset(password, 0, sizeof(password))` before freeing a buffer, the compiler's "as-if" rule permits it to remove the call entirely — the zeroing has no observable effect in the C abstract machine since the buffer is never read again. Sensitive data — passwords, cryptographic keys, session tokens — remains in memory indefinitely.

The real-world consequences have been severe. **CVE-2016-0777** in OpenSSH (versions 5.x through 7.x before 7.1p2) exposed private SSH keys because `buffer_free()` and `sshbuf_free()` used `memset`/`bzero` calls that GCC 5 and Clang eliminated as dead stores. The only unaffected version, OpenSSH 6.6, happened to use `explicit_bzero()` instead. The Yang et al. USENIX Security 2017 paper — **"Dead Store Elimination (Still) Considered Harmful"** — systematically audited 11 security-critical open-source projects including OpenSSL, Tor, Bitcoin, Crypto++, and the Linux kernel, finding that **4 of 11 used fundamentally flawed scrubbing techniques** vulnerable to DSE, and 4 more used their scrubbing functions inconsistently. OpenVPN had 8 removed scrubbing operations; NSS had 15, with 9 handling sensitive data. Additional incidents include OpenSSL Issue #445, Crypto++ Issue #331 (where UCSD researchers found user keys left unscrubbed on the stack), and OpenZFS encryption code where GCC eliminated 4 `memset` calls to stack memory.

The problem was first reported as **GCC Bug #8537 in 2002** — "Optimizer Removes Code Necessary for Security." It took the C standards committee **over 20 years** to produce a mandatory, portable solution: C23's `memset_explicit`. The intermediate attempts — C11's optional `memset_s` in Annex K (never adopted by glibc or musl), Windows-only `SecureZeroMemory`, BSD/Linux `explicit_bzero` (available in glibc only since version 2.25) — created a fragmented landscape where every project independently reinvented secure clearing. This history demonstrates that optional, library-level mitigations fail; the guarantee must be in the language itself.

## LLVM's optimization pipeline makes workarounds fragile

Understanding LLVM's DSE mechanics is critical for Vela's compiler design. LLVM's DSE pass (`lib/Transforms/Scalar/DeadStoreElimination.cpp`) checks whether each `llvm.memset` intrinsic has subsequent reads. If not, and if the intrinsic's `isVolatile` flag is false, the store is eliminated. The pass explicitly returns `!cast<MemIntrinsic>(II)->isVolatile()` — non-volatile memory intrinsics are fair game for removal.

The common workarounds are all compromised in some way. The **volatile function pointer trick** (`static void *(* const volatile memset_ptr)(void*, int, size_t) = memset;`) works because the compiler cannot prove the pointer still references `memset`, but it inhibits other legitimate optimizations and is fragile under aggressive compilers. The **`__asm__ __volatile__("" ::: "memory")` barrier** forces the compiler to assume all memory may be read, but LLVM Bug #15495 documented cases where the DSE pass ignored memory-clobbering asm statements. The **separate compilation unit** approach is defeated by Link-Time Optimization (LTO). Even the **volatile data pointer** loop (`volatile unsigned char *p`) performs byte-by-byte stores, losing all vectorization benefits.

D'Silva, Payer, and Song's 2015 paper **"The Correctness-Security Gap in Compiler Optimization"** formalized this problem: compiler optimizations preserve functional correctness but violate security guarantees because compiler correctness proofs model program state but not machine state. Deng and Namjoshi (2016) proved that deciding whether dead store removal introduces an information leak is **PSPACE-hard** for finite-state programs and undecidable in general. No static analysis tool can solve this completely — it must be a language-level guarantee.

A concerning implementation detail: testing of Clang's C23 `memset_explicit` has shown it sometimes generates IR identical to a normal `memset` — expanding to a `memset` intrinsic without the volatile flag. This suggests that even standardized solutions may have buggy implementations, reinforcing the case for Vela to handle this at the compiler's core rather than relying on library conventions.

## PVS-Studio's decade of findings reveals what languages should prevent

PVS-Studio has analyzed hundreds of major C/C++ projects over the past decade, building an empirical catalog of the bugs that actually occur in production code. Their findings provide a data-driven basis for Vela's safety guarantees. The most revelatory insight: their article **"The Most Dangerous Function in the C/C++ World"** identifies `memset()` as the **#1 source of bugs** — 329 out of 9,055 bugs in their database — followed by `printf()`. The `memset` bugs include not just DSE (their **V597 diagnostic**, mapped to CWE-14) but also wrong size arguments (`sizeof(pointer)` instead of `sizeof(array)`), swapped arguments, and applying `memset` to non-trivial types.

PVS-Studio's most impactful diagnostic categories map directly to bug classes a language can eliminate:

**Copy-paste and typo errors** dominate their findings. PVS-Studio's founder Andrey Karpov discovered **"The Last Line Effect"** — errors in copy-pasted code blocks occur **4× more often in the last pasted line**. Their V501 diagnostic catches identical sub-expressions on both sides of operators (found repeatedly in LLVM, GCC, and Chromium). V570 catches self-assignment — in LLVM 19 itself, they found `C = std::move(C)` assigning a constructor parameter to itself instead of `this->C`. These errors are syntactically valid but semantically nonsensical. A language with stricter shadowing rules, mandatory `self.` prefixes for member access, and warnings on identical sub-expressions in binary operations could eliminate most of them.

**Null pointer dereferences** (V595, V1004) are among their most triggered diagnostics. V595 detects pointers used before null checks — code that dereferences a pointer and then checks it for null on the next line. This entire category disappears with Rust/Swift-style optional types where null is not a valid state for non-optional references.

**Always-true/false conditions** (V547) reveal type system failures. Common examples: comparing unsigned types against negative values (`if (socket < 0)` where `socket` is `SOCKET`, an unsigned type on Windows), or logical expressions like `if (x != A || x != B)` which is always true when A ≠ B. A stronger type system with distinct `signed`/`unsigned` semantics and exhaustive boolean analysis can catch these at compile time.

**Operator precedence traps** (V502) are especially insidious with C's ternary operator: `rightLen + bAdd ? 1 : 0` evaluates as `(rightLen + bAdd) ? 1 : 0` rather than the intended `rightLen + (bAdd ? 1 : 0)`. Vela could require explicit parentheses for mixed-precedence expressions involving ternary operators, or redesign conditional expression syntax entirely.

Their analyses of major projects confirm these patterns at scale. Across **7 analyses of Chromium**, **9+ analyses of LLVM/Clang**, **3 analyses of the Linux kernel**, and analyses of Firefox, FreeBSD, Qt, and Unreal Engine, the same bug categories recur. In Chromium, V597 findings showed passwords remaining in memory in `socketadapters.cc` and `httpcommon.cc`. In the Linux kernel, `memset` calls in `dm-crypt.c`, `smbencrypt.c`, and `sha384_ssse3_final` were eliminated by the compiler, leaving cryptographic material exposed.

## Bug classes Vela can eliminate through language design

The research converges on a taxonomy of bugs that are **eliminable at the language level** versus those requiring runtime checks or programmer discipline. The following table synthesizes evidence from Yang et al., PVS-Studio's V-diagnostic database, and the language-design approaches of Rust, Swift, and Zig:

| Bug class | PVS-Studio diagnostic | C/C++ status | Language-level elimination strategy |
|---|---|---|---|
| Dead store of security ops | V597 (CWE-14) | Undefined — compiler may remove | First-class `@sensitive` type qualifier; compiler guarantees clearing |
| Null pointer dereference | V595, V1004, V522 (CWE-476) | Undefined behavior | Non-nullable references by default; `Option<T>` for nullable |
| Use-after-free | — (CWE-416) | Undefined behavior | Ownership system with compile-time lifetime tracking |
| Double-free | — (CWE-415) | Undefined behavior | Single-owner semantics; automatic Drop |
| Integer overflow | — (CWE-190) | UB for signed in C | Trap in debug; explicit wrapping/checked/saturating operations |
| Buffer overflow | V557 (CWE-787) | Undefined behavior | Mandatory bounds checking on slice/array access |
| Uninitialized variables | V573, V670 (CWE-457) | Undefined behavior | Definite initialization analysis; no default zero-init |
| Copy-paste / identical sub-expressions | V501, V519, V570 | Compiles silently | Compiler warnings for identical operands; require `self.` for members |
| Format string mismatches | V510 (CWE-134) | Undefined behavior | Type-safe formatting (like Rust's `format!` macro) |
| sizeof(pointer) vs sizeof(array) | V568 | Compiles silently | Eliminate C-style arrays; use sized slice types |

## How Vela should handle security-sensitive memory at the language level

Based on the 20-year history of the dead store problem and the limitations of every existing approach, Vela should implement a multi-layered strategy:

**A `@sensitive` type qualifier or `Secret<T>` wrapper type** should be a language primitive, not a library. When a value is marked sensitive, the compiler guarantees three properties: (1) memory is zeroed when the value goes out of scope, using volatile stores that DSE cannot eliminate; (2) the value cannot be accidentally copied — only explicit, tracked moves are permitted; and (3) the value cannot be printed, logged, or serialized through standard formatting traits without an explicit unsafe escape hatch. Rust's `zeroize` crate provides the blueprint: it uses `core::ptr::write_volatile` plus `core::sync::atomic::compiler_fence(Ordering::SeqCst)` — two independent mechanisms to prevent optimization. Vela should bake this into the compiler rather than requiring a third-party crate.

**The compiler's IR must mark security-sensitive stores as non-eliminable.** If Vela targets LLVM, sensitive clearing operations should emit `llvm.memset` with the `isVolatile` flag set to `true`, combined with a `compiler_fence`. The Quarkslab blog post "A Glance at Compiler Internals: Keep My Memset" traces exactly how LLVM's DSE pass eliminates non-volatile `llvm.memset` intrinsics — Vela's code generation must avoid this path entirely for sensitive types. Additionally, Vela should verify in its test suite (following the approach in CipherStash's "Verifying Rust Zeroize with Assembly") that security-sensitive clearing survives at the assembly level across all optimization levels.

**Address the move-semantics copy problem.** The `zeroize` crate's documentation and Benma's 2020 blog post "A Pitfall of Rust's Move/Copy/Drop Semantics and Zeroing Data" highlight that stack moves can leave copies of sensitive data in memory — when a value is "moved," it may be memcpy'd to a new stack location while the old location retains the data. Vela should handle this by either (a) mandating heap allocation for `Secret<T>` types so only the pointer moves, or (b) implementing a post-move zeroing pass that clears the source location after any move of a sensitive value, or (c) using `Pin`-like semantics to prevent moves entirely for sensitive stack values.

**Provide a `SecureAllocator` in the standard library** that zeroes memory on deallocation, uses `mlock` to prevent swapping to disk, and optionally guard-pages the allocation. This should be the default allocator for `Secret<T>` heap allocations.

## Broader compiler guarantees Vela should provide

Beyond the dead store problem, the PVS-Studio findings suggest several additional compiler guarantees:

**Definite initialization without implicit defaults.** Zig's approach is instructive: variables can be explicitly declared `undefined`, but using them triggers a runtime panic in safe modes. Swift requires all variables to be initialized before use via definite initialization analysis. Vela should adopt Swift's approach — **no implicit zero-initialization** (which masks bugs) and no way to read an uninitialized variable. PVS-Studio's V670 diagnostic catches members initialized from other uninitialized members in constructor initializer lists; Vela's compiler should reject this statically.

**Integer overflow as defined behavior.** Following Rust's RFC 560 model: panic on overflow in debug builds, two's complement wrapping in release builds, with explicit `wrapping_add()`, `checked_add()`, and `saturating_add()` methods available in all modes. Division by zero should panic unconditionally. Critically, **integer overflow must never be undefined behavior** — the C model where compilers assume signed overflow cannot happen and optimize based on that assumption has produced countless subtle bugs.

**Exhaustive pattern matching on sum types** eliminates the entire category of unhandled enum cases and null dereferences. Vela should require `match` expressions to be exhaustive, with no implicit fallthrough. Combined with non-nullable references and `Option<T>` for optional values, this eliminates PVS-Studio's V595 and V1004 diagnostic categories entirely.

**Type-safe formatting** eliminates format string vulnerabilities (PVS-Studio's V510, CWE-134). Rust's `format!` macro approach — where format strings are checked at compile time against argument types — should be Vela's standard. The `printf` family's reliance on programmer-specified type codes is an anachronism that produces security vulnerabilities.

## Conclusion

The evidence from two decades of the dead store elimination problem and PVS-Studio's systematic analysis of millions of lines of production C/C++ code points to a clear design philosophy for Vela: **security-sensitive operations must be semantically visible to the optimizer, not smuggled through volatile hacks.** The key novel insight is that the dead store problem is not actually about `memset` — it is about the C abstract machine having no concept of "security-relevant side effects." Vela's abstract machine should explicitly model the property that certain memory states are security-observable, making their clearing a semantically meaningful operation that no optimization pass may remove.

The top five actionable design decisions, ranked by impact:

- **`Secret<T>` as a language primitive** with guaranteed zeroing-on-drop, move tracking, and anti-leak formatting restrictions — directly addresses CWE-14 and eliminates the entire dead store class
- **Non-nullable references with `Option<T>`** — eliminates null pointer dereferences (the most common PVS-Studio finding across all analyzed projects)
- **Ownership and borrowing with compile-time lifetime analysis** — eliminates use-after-free, double-free, and data races without runtime overhead
- **Defined integer overflow behavior** with explicit wrapping/checked/saturating operations — eliminates an entire class of undefined behavior that C compilers exploit for aggressive optimization
- **Mandatory bounds checking** on array and slice access with optional `@unchecked` escape — eliminates buffer overflows, the most exploited vulnerability class in systems software

These are not theoretical improvements. Every one maps to a specific, documented, recurring bug category that PVS-Studio finds repeatedly in the most carefully reviewed codebases in the world — Chromium, LLVM, the Linux kernel. If Vela implements these guarantees, it eliminates by construction the bug classes responsible for the majority of memory safety CVEs and a significant fraction of logic errors in systems software.
