# DEC Reorganization Plan — Intermediate Mapping Document

> Generated 2026-02-28. This document captures the current state of all files,
> identifies conflicts, proposes a corrected DEC numbering scheme, and defines
> the file rename + cross-link update plan.

---

## 1. Current State: File → Content Mapping

### DEC Documents (contain numbered design decisions)

| Old File | Internal DEC#s | Title / Topic | Notes |
|----------|---------------|---------------|-------|
| `00.md` | DEC-001–011 | Language Foundations (const/var, ??, or, defer, methods, tests, undefined, Result/Option, generics, newlines, effects) | ✅ Canonical — no conflicts |
| `03.md` | DEC-031 | Boot Sequences — Capability-Annotated Startup | ⚠️ DEC-031 conflicts with 27.md (Definite Init) |
| `04.md` | DEC-036–042 | Build System, RBE & VelaOS Distribution | ⚠️ DEC-036 conflicts with 26.md (Android); DEC-040-042 conflict with 05.md |
| `05.md` | DEC-040–052 | Dependency Management & Supply-Chain Security | ⚠️ DEC-040-042 conflict with 04.md; DEC-043/045/046/050 conflict with other files |
| `07.md` | DEC-020–024 | Security, FFI Safety & Sandboxing | 🔴 DUPLICATE of 31.md |
| `08.md` | DEC-012–016 | Async, Concurrency & Coroutines | ⚠️ DEC-012-016 conflicts with 19.md; 🔴 DUPLICATE of 32.md |
| `09.md` | DEC-001–007 | Runtime Architecture (mutability, allocator, cross-comp, FFI, stdlib, runtime profiles, syscall) | ⚠️ Entirely different numbering stream — all numbers conflict with 00.md |
| `11.md` | DEC-065–069 | Measured Boot, UEFI Security & Cross-Domain Trust | ✅ No conflicts |
| `12.md` | DEC-050 | Benchmark Strategy | ⚠️ DEC-050 conflicts with 05.md (BOM/Version Catalog) |
| `13.md` | DEC-053–064 | Safety-Critical Profiles, Panic Freedom, Contracts | ✅ No conflicts |
| `15.md` | DEC-043 | Dynamic Unmarshalling & Proto Any | ⚠️ DEC-043 conflicts with 05.md (Rich Version Semantics) |
| `16.md` | *(none)* | Endianness, Packing & Alignment | ⚠️ No DEC number assigned |
| `17.md` | *(none)* | MMIO & Bitfield Access | ⚠️ No DEC number assigned |
| `18.md` | DEC-033 | Multi-line Comments, Strings, Text Literals | ⚠️ DEC-033 conflicts with 22.md (SVD) and 27.md (Integer Narrowing) |
| `19.md` | DEC-012–016 | Annotations, Testing, Fuzzing, File Extension, Struct Literals | ⚠️ DEC-012-016 conflicts with 08.md (Async) |
| `20.md` | DEC-046 | Profiling, Instrumentation & PGO | ⚠️ DEC-046 conflicts with 05.md (Namespace Verification) |
| `21.md` | DEC-045 | Custom LLVM IR Passes | ⚠️ DEC-045 conflicts with 05.md (Supply-Chain Security) |
| `22.md` | DEC-033 | SVD as First-Class Compiler Input | ⚠️ DEC-033 conflicts with 18.md (Strings) and 27.md (Narrowing) |
| `23.md` | DEC-032 | Vector Tables | ⚠️ DEC-032 conflicts with 27.md (Precedence Traps) |
| `24.md` | DEC-030 | Inline Assembly, Bare-Metal, Linker Scripts | ⚠️ DEC-030 conflicts with 27.md (Secret\<T\>) |
| `25.md` | DEC-040–052 | Dependency Management (same content) | 🔴 DUPLICATE of 05.md |
| `26.md` | DEC-036 | Android Platform Target & JVM Interop | ⚠️ DEC-036 conflicts with 04.md (Compilation Caching) |
| `27.md` | DEC-028–035 | Memory Safety Gaps, Integer Semantics, Compiler Enforcement | ✅ Canonical for this range |
| `28.md` | DEC-026–027 | Assignment-Expression Prevention & Memory Safety Audit | ✅ Canonical for this range |
| `30.md` | DEC-025 | Unified Trust Tiers | ✅ Canonical |
| `31.md` | DEC-020–024 | Security, FFI Safety & Sandboxing (same content) | 🔴 DUPLICATE of 07.md |
| `32.md` | DEC-012–016 | Async, Concurrency & Coroutines (same content) | 🔴 DUPLICATE of 08.md |
| `33.md` | DEC-017–019 | Variable Capture, Closures & defer | ✅ No conflicts |

### Research Documents (no DEC numbers — supporting analysis)

| Old File | Title / Topic |
|----------|---------------|
| `01.md` | Research: Test Framework & Struct Encoding |
| `02.md` | Research: Compiler-Assisted Measured Boot & UEFI Security |
| `14.md` | Research: Safety-Critical Software Across Nine Domains |
| `29.md` | Research: Dead Stores, PVS-Studio & Compiler Safety Lessons |

### Superseded Draft

| Old File | Title / Topic | Superseded By |
|----------|---------------|---------------|
| `06.md` | DEC-026–030 (Secret\<T\>, Int Overflow, Bounds, Init, Bug Classes) | 27.md/28.md — same topics, different numbers, more complete |

### Overview / Skills Documents

| Old File | Title / Topic |
|----------|---------------|
| `10.md` | DESIGN.md — Language Vision & Core Principles |
| `skills.md` | Language Specification Summary (quick-reference) |

---

## 2. Conflict Analysis

### DEC Number Conflicts (same number, different topics)

| DEC# | Topic in File A | File A | Topic in File B | File B | Resolution |
|------|----------------|--------|----------------|--------|------------|
| DEC-001 | const/var declarations | 00.md | Mutability model (var/mut) | 09.md | 00.md canonical; 09.md renumber |
| DEC-002 | ?? error propagation | 00.md | Allocator architecture | 09.md | 00.md canonical; 09.md renumber |
| DEC-003 | or keyword | 00.md | Cross-compilation model | 09.md | 00.md canonical; 09.md renumber |
| DEC-004 | defer/errdefer | 00.md | FFI design | 09.md | 00.md canonical; 09.md renumber |
| DEC-005 | Inline methods | 00.md | Stdlib tiers | 09.md | 00.md canonical; 09.md renumber |
| DEC-006 | Inline tests | 00.md | Runtime profiles | 09.md | 00.md canonical; 09.md renumber |
| DEC-007 | undefined | 00.md | Syscall layer | 09.md | 00.md canonical; 09.md renumber |
| DEC-012 | Typed annotations | 19.md | Stackless coroutines | 08.md | 19.md keeps 012; async renumbered |
| DEC-013 | Test framework | 19.md | Postfix await | 08.md | 19.md keeps 013; async renumbered |
| DEC-014 | Fuzzing | 19.md | taskgroup | 08.md | 19.md keeps 014; async renumbered |
| DEC-015 | .vl extension | 19.md | Typed channels | 08.md | 19.md keeps 015; async renumbered |
| DEC-016 | Struct literals | 19.md | Pluggable executor | 08.md | 19.md keeps 016; async renumbered |
| DEC-026 | Secret\<T\> | 06.md | Assignment prevention | 28.md | 28.md canonical; 06.md superseded |
| DEC-027 | Integer overflow | 06.md | Memory safety audit | 28.md | 28.md canonical; 06.md superseded |
| DEC-028 | Bounds checking | 06.md | Bounds checking | 27.md | Same topic — 27.md more complete |
| DEC-030 | Bug class elimination | 06.md | Secret\<T\> | 27.md | 27.md canonical; 06.md superseded |
| DEC-030 | Inline asm | 24.md | Secret\<T\> | 27.md | 27.md keeps 030; 24.md renumbered |
| DEC-031 | Boot sequences | 03.md | Definite init | 27.md | 27.md keeps 031; 03.md renumbered |
| DEC-032 | Vector tables | 23.md | Precedence traps | 27.md | 27.md keeps 032; 23.md renumbered |
| DEC-033 | Multi-line strings | 18.md | Integer narrowing | 27.md | 27.md keeps 033; 18.md renumbered |
| DEC-033 | SVD input | 22.md | Integer narrowing | 27.md | 27.md keeps 033; 22.md renumbered |
| DEC-036 | Compilation caching | 04.md | Android target | 26.md | Both renumbered |
| DEC-040 | Layer architecture | 04.md | Manifest format | 05.md | Both renumbered |
| DEC-041 | Kconfig distro config | 04.md | Lockfile | 05.md | Both renumbered |
| DEC-042 | Build pipeline | 04.md | Version resolution | 05.md | Both renumbered |
| DEC-043 | Rich versions | 05.md | Proto Any | 15.md | Both renumbered |
| DEC-045 | Supply-chain security | 05.md | LLVM passes | 21.md | Both renumbered |
| DEC-046 | Namespace verification | 05.md | Profiling/PGO | 20.md | Both renumbered |
| DEC-050 | BOM/version catalog | 05.md | Benchmark strategy | 12.md | Both renumbered |

### Duplicate Files

| File A | File B | Content | Action |
|--------|--------|---------|--------|
| 07.md | 31.md | Security, FFI & Sandboxing (DEC-020–024) | Delete 31.md |
| 08.md | 32.md | Async & Concurrency (DEC-012–016) | Delete 32.md |
| 05.md | 25.md | Dependency Management (DEC-040–052) | Delete 25.md |

---

## 3. Proposed New DEC Numbering

### Principles
1. **DEC-001–035 stay stable** — the 00.md→19.md→33.md→30.md→28.md→27.md chain is canonical
2. **Async moves to DEC-020–024** — slots between closures (017-019) and trust (025)
3. **Security/FFI renumbers to DEC-036–040** — just above memory safety
4. **Everything else gets new numbers above 040** in logical dependency order
5. **09.md unique topics get DEC-049–052** — runtime architecture

### Complete New Allocation

| New DEC | Topic | Old DEC | Old File | Category |
|---------|-------|---------|----------|----------|
| **DEC-001** | Variable Declarations — const/var | DEC-001 | 00.md | Language Core |
| **DEC-002** | Error Propagation — ?? operator | DEC-002 | 00.md | Language Core |
| **DEC-003** | Optional Fallback — or keyword | DEC-003 | 00.md | Language Core |
| **DEC-004** | Resource Cleanup — defer/errdefer | DEC-004 | 00.md | Language Core |
| **DEC-005** | Inline Methods in Struct Bodies | DEC-005 | 00.md | Language Core |
| **DEC-006** | Inline Test Blocks | DEC-006 | 00.md | Language Core |
| **DEC-007** | Explicit Uninitialized — undefined | DEC-007 | 00.md | Language Core |
| **DEC-008** | Result\<T,E\> / Option\<T\> | DEC-008 | 00.md | Language Core |
| **DEC-009** | Angle-Bracket Generics | DEC-009 | 00.md | Language Core |
| **DEC-010** | Newline-Terminated Statements | DEC-010 | 00.md | Language Core |
| **DEC-011** | Effect Annotations | DEC-011 | 00.md | Language Core |
| **DEC-012** | Typed Annotation System | DEC-012 | 19.md | Annotations/Testing |
| **DEC-013** | Test Framework — Three-Tier | DEC-013 | 19.md | Annotations/Testing |
| **DEC-014** | Compiler-Guided Fuzzing | DEC-014 | 19.md | Annotations/Testing |
| **DEC-015** | File Extension — .vl | DEC-015 | 19.md | Annotations/Testing |
| **DEC-016** | Struct Literal Syntax & Defaults | DEC-016 | 19.md | Annotations/Testing |
| **DEC-017** | Variable Capture Model | DEC-017 | 33.md | Closures/Capture |
| **DEC-018** | Arena-Compatible Closures | DEC-018 | 33.md | Closures/Capture |
| **DEC-019** | Refined defer/errdefer | DEC-019 | 33.md | Closures/Capture |
| **DEC-020** | Stackless Coroutines | DEC-012 in 08.md | 08.md | Async/Concurrency |
| **DEC-021** | Postfix await Keyword | DEC-013 in 08.md | 08.md | Async/Concurrency |
| **DEC-022** | Structured Concurrency — taskgroup | DEC-014 in 08.md | 08.md | Async/Concurrency |
| **DEC-023** | Typed Channels with select | DEC-015 in 08.md | 08.md | Async/Concurrency |
| **DEC-024** | Pluggable Executor Model | DEC-016 in 08.md | 08.md | Async/Concurrency |
| **DEC-025** | Unified Trust Tiers | DEC-025 | 30.md | Trust/Safety |
| **DEC-026** | Assignments Are Statements | DEC-026 | 28.md | Compiler Safety |
| **DEC-027** | Memory Safety Audit | DEC-027 | 28.md | Compiler Safety |
| **DEC-028** | Mandatory Bounds Checking | DEC-028 | 27.md | Memory Safety |
| **DEC-029** | Integer Overflow — Defined Behavior | DEC-029 | 27.md | Memory Safety |
| **DEC-030** | Secret\<T\> — Sensitive Data | DEC-030 | 27.md | Memory Safety |
| **DEC-031** | Definite Initialization Analysis | DEC-031 | 27.md | Memory Safety |
| **DEC-032** | Mandatory Precedence Parens | DEC-032 | 27.md | Memory Safety |
| **DEC-033** | Integer Narrowing Conversion | DEC-033 | 27.md | Memory Safety |
| **DEC-034** | Exhaustive match Requirement | DEC-034 | 27.md | Memory Safety |
| **DEC-035** | Unused Result Is Error | DEC-035 | 27.md | Memory Safety |
| **DEC-036** | Hardened Binary Defaults | DEC-020 in 07.md | 07.md | Security/FFI |
| **DEC-037** | FFI Boundary Safety | DEC-021 in 07.md | 07.md | Security/FFI |
| **DEC-038** | Declarative Syscall Sandboxing | DEC-022 in 07.md | 07.md | Security/FFI |
| **DEC-039** | Process-Isolated FFI | DEC-023 in 07.md | 07.md | Security/FFI |
| **DEC-040** | Capability-Typed FFI Modules | DEC-024 in 07.md | 07.md | Security/FFI |
| **DEC-041** | Multi-line Comments, Strings, Text Literals | DEC-033 in 18.md | 18.md | Syntax Details |
| **DEC-042** | Endianness, Packing & Alignment | *(none)* | 16.md | Data Layout |
| **DEC-043** | MMIO & Bitfield Access | *(none)* | 17.md | Data Layout |
| **DEC-044** | Dynamic Unmarshalling & Proto Any | DEC-043 in 15.md | 15.md | Serialization |
| **DEC-045** | Inline Assembly & Bare-Metal Primitives | DEC-030 in 24.md | 24.md | Bare-Metal |
| **DEC-046** | Boot Sequences — Capability Annotations | DEC-031 in 03.md | 03.md | Bare-Metal |
| **DEC-047** | Vector Tables | DEC-032 in 23.md | 23.md | Bare-Metal |
| **DEC-048** | SVD as First-Class Compiler Input | DEC-033 in 22.md | 22.md | Bare-Metal |
| **DEC-049** | Allocator Architecture | DEC-002 in 09.md | 09.md | Runtime Arch |
| **DEC-050** | Cross-Compilation Model | DEC-003 in 09.md | 09.md | Runtime Arch |
| **DEC-051** | Standard Library Tiers | DEC-005 in 09.md | 09.md | Runtime Arch |
| **DEC-052** | Runtime Profiles — OS/Bare-Metal/WASM | DEC-006 in 09.md | 09.md | Runtime Arch |
| **DEC-053** | Custom LLVM IR Passes | DEC-045 in 21.md | 21.md | Compiler |
| **DEC-054** | Profiling, Instrumentation & PGO | DEC-046 in 20.md | 20.md | Tooling |
| **DEC-055** | Benchmark Strategy | DEC-050 in 12.md | 12.md | Tooling |
| **DEC-056** | Android Platform Target & JVM Interop | DEC-036 in 26.md | 26.md | Platform |
| **DEC-057** | Compilation Caching | DEC-036 in 04.md | 04.md | Build System |
| **DEC-058** | Bazel Integration & Hermetic Builds | DEC-037 in 04.md | 04.md | Build System |
| **DEC-059** | Gazelle Plugin — Auto BUILD Files | DEC-038 in 04.md | 04.md | Build System |
| **DEC-060** | VelaOS Package Model | DEC-039 in 04.md | 04.md | Build System |
| **DEC-061** | Layer Architecture (Yocto-Inspired) | DEC-040 in 04.md | 04.md | Build System |
| **DEC-062** | Kconfig Distribution Config | DEC-041 in 04.md | 04.md | Build System |
| **DEC-063** | End-to-End Build Pipeline | DEC-042 in 04.md | 04.md | Build System |
| **DEC-064** | Manifest Format — vela.mod | DEC-040 in 05.md | 05.md | Deps/Packages |
| **DEC-065** | Lockfile — vela.lock | DEC-041 in 05.md | 05.md | Deps/Packages |
| **DEC-066** | Version Resolution — MVS | DEC-042 in 05.md | 05.md | Deps/Packages |
| **DEC-067** | Rich Version Semantics | DEC-043 in 05.md | 05.md | Deps/Packages |
| **DEC-068** | Variant-Aware Resolution | DEC-044 in 05.md | 05.md | Deps/Packages |
| **DEC-069** | Supply-Chain Security | DEC-045 in 05.md | 05.md | Deps/Packages |
| **DEC-070** | Namespace Verification | DEC-046 in 05.md | 05.md | Deps/Packages |
| **DEC-071** | Vendoring & Mirroring | DEC-047 in 05.md | 05.md | Deps/Packages |
| **DEC-072** | Dependency Permissions | DEC-048 in 05.md | 05.md | Deps/Packages |
| **DEC-073** | Sandboxed Code Generation | DEC-049 in 05.md | 05.md | Deps/Packages |
| **DEC-074** | BOM / Version Catalogs | DEC-050 in 05.md | 05.md | Deps/Packages |
| **DEC-075** | Kconfig Build Configuration | DEC-051 in 05.md | 05.md | Deps/Packages |
| **DEC-076** | Component Metadata Patching | DEC-052 in 05.md | 05.md | Deps/Packages |
| **DEC-077** | no_panic — Panic Freedom Effect | DEC-053 in 13.md | 13.md | Safety-Critical |
| **DEC-078** | Safety Profiles (SIL/ASIL/DAL) | DEC-054 in 13.md | 13.md | Safety-Critical |
| **DEC-079** | Range/Constrained Types | DEC-055 in 13.md | 13.md | Safety-Critical |
| **DEC-080** | Contract-Based Programming | DEC-056 in 13.md | 13.md | Safety-Critical |
| **DEC-081** | Bounded Loops — Termination Proof | DEC-057 in 13.md | 13.md | Safety-Critical |
| **DEC-082** | Safe-State Transitions | DEC-058 in 13.md | 13.md | Safety-Critical |
| **DEC-083** | WCET Annotations | DEC-059 in 13.md | 13.md | Safety-Critical |
| **DEC-084** | Traceability Annotations | DEC-060 in 13.md | 13.md | Safety-Critical |
| **DEC-085** | Fixed-Point Arithmetic Types | DEC-061 in 13.md | 13.md | Safety-Critical |
| **DEC-086** | Deterministic Concurrency Profile | DEC-062 in 13.md | 13.md | Safety-Critical |
| **DEC-087** | Certified Stdlib Subset — std.safety | DEC-063 in 13.md | 13.md | Safety-Critical |
| **DEC-088** | Watchdog Integration | DEC-064 in 13.md | 13.md | Safety-Critical |
| **DEC-089** | Compiler-Assisted Measured Boot | DEC-065 in 11.md | 11.md | Firmware/UEFI |
| **DEC-090** | UEFI Security Architecture | DEC-066 in 11.md | 11.md | Firmware/UEFI |
| **DEC-091** | Cross-Domain Code Loading | DEC-067 in 11.md | 11.md | Firmware/UEFI |
| **DEC-092** | Automatic RIM & DICE Integration | DEC-068 in 11.md | 11.md | Firmware/UEFI |
| **DEC-093** | UEFI Boot Phase Typestate | DEC-069 in 11.md | 11.md | Firmware/UEFI |

---

## 4. File Rename Plan

### New File Structure

| New File | Source(s) | DEC Range | Topic |
|----------|-----------|-----------|-------|
| `00.md` | 00.md (keep) | DEC-001–011 | Language Foundations |
| `01.md` | ← old 19.md | DEC-012–016 | Annotations, Testing, Fuzzing |
| `02.md` | ← old 33.md | DEC-017–019 | Closures, Capture, defer |
| `03.md` | ← old 08.md | DEC-020–024 | Async & Concurrency |
| `04.md` | ← old 30.md | DEC-025 | Unified Trust Tiers |
| `05.md` | ← old 28.md | DEC-026–027 | Assignment Prevention & Memory Audit |
| `06.md` | ← old 27.md | DEC-028–035 | Memory Safety & Compiler Enforcement |
| `07.md` | ← old 07.md | DEC-036–040 | Security, FFI & Sandboxing |
| `08.md` | ← old 18.md | DEC-041 | Multi-line Strings & Text Literals |
| `09.md` | ← old 16.md | DEC-042 | Endianness, Packing & Alignment |
| `10.md` | ← old 17.md | DEC-043 | MMIO & Bitfield Access |
| `11.md` | ← old 15.md | DEC-044 | Dynamic Unmarshalling & Proto Any |
| `12.md` | ← old 24.md | DEC-045 | Inline Assembly & Bare-Metal |
| `13.md` | ← old 03.md | DEC-046 | Boot Sequences — Capabilities |
| `14.md` | ← old 23.md | DEC-047 | Vector Tables |
| `15.md` | ← old 22.md | DEC-048 | SVD as Compiler Input |
| `16.md` | ← old 09.md | DEC-049–052 | Runtime Architecture |
| `17.md` | ← old 21.md | DEC-053 | Custom LLVM IR Passes |
| `18.md` | ← old 20.md | DEC-054 | Profiling, PGO & Instrumentation |
| `19.md` | ← old 12.md | DEC-055 | Benchmark Strategy |
| `20.md` | ← old 26.md | DEC-056 | Android Platform Target |
| `21.md` | ← old 04.md | DEC-057–063 | Build System & VelaOS |
| `22.md` | ← old 05.md | DEC-064–076 | Dependency Management |
| `23.md` | ← old 13.md | DEC-077–088 | Safety-Critical Profiles |
| `24.md` | ← old 11.md | DEC-089–093 | Measured Boot & UEFI |
| `overview.md` | ← old 10.md | — | Design Vision & Core Principles |
| `skills.md` | skills.md (keep) | — | Language Spec Summary |
| `research/test-framework.md` | ← old 01.md | — | Research: Test Framework |
| `research/measured-boot.md` | ← old 02.md | — | Research: Measured Boot & UEFI |
| `research/safety-critical.md` | ← old 14.md | — | Research: Safety-Critical Domains |
| `research/dead-stores.md` | ← old 29.md | — | Research: Dead Stores & Static Analysis |
| `research/compiler-safety-draft.md` | ← old 06.md | — | Superseded draft of compiler safety DECs |

### Files to Delete (duplicates)

| File | Duplicate Of | Action |
|------|-------------|--------|
| `25.md` | 05.md | Delete |
| `31.md` | 07.md | Delete |
| `32.md` | 08.md | Delete |

---

## 5. DEC Number Remapping Table (for cross-link updates)

This table shows how every OLD DEC reference maps to its NEW number.
Only numbers that CHANGE are listed. Unchanged numbers (DEC-001–019, DEC-025–035) are omitted.

| Old DEC | Old Topic | New DEC | Context (which file stream) |
|---------|-----------|---------|---------------------------|
| DEC-012 | Stackless coroutines | **DEC-020** | In async docs (08/32.md) |
| DEC-013 | Postfix await | **DEC-021** | In async docs |
| DEC-014 | taskgroup | **DEC-022** | In async docs |
| DEC-015 | Typed channels | **DEC-023** | In async docs |
| DEC-016 | Pluggable executor | **DEC-024** | In async docs |
| DEC-020 | Hardened binaries | **DEC-036** | In security docs (07/31.md) |
| DEC-021 | FFI boundary safety | **DEC-037** | In security docs |
| DEC-022 | Syscall sandboxing | **DEC-038** | In security docs |
| DEC-023 | Process-isolated FFI | **DEC-039** | In security docs |
| DEC-024 | Capability-typed FFI | **DEC-040** | In security docs |
| DEC-030 | Inline assembly | **DEC-045** | In bare-metal docs (24.md) |
| DEC-031 | Boot sequences/caps | **DEC-046** | In bare-metal docs (03.md) |
| DEC-032 | Vector tables | **DEC-047** | In bare-metal docs (23.md) |
| DEC-033 | SVD input | **DEC-048** | In bare-metal docs (22.md) |
| DEC-033 | Multi-line strings | **DEC-041** | In syntax docs (18.md) |
| DEC-036 | Compilation caching | **DEC-057** | In build docs (04.md) |
| DEC-036 | Android target | **DEC-056** | In platform docs (26.md) |
| DEC-037 | Bazel integration | **DEC-058** | In build docs (04.md) |
| DEC-038 | Gazelle plugin | **DEC-059** | In build docs (04.md) |
| DEC-039 | VelaOS package model | **DEC-060** | In build docs (04.md) |
| DEC-040 | Layer architecture | **DEC-061** | In build docs (04.md) |
| DEC-040 | Manifest format | **DEC-064** | In deps docs (05.md) |
| DEC-041 | Kconfig distro | **DEC-062** | In build docs (04.md) |
| DEC-041 | Lockfile | **DEC-065** | In deps docs (05.md) |
| DEC-042 | Build pipeline | **DEC-063** | In build docs (04.md) |
| DEC-042 | Version resolution | **DEC-066** | In deps docs (05.md) |
| DEC-043 | Rich versions | **DEC-067** | In deps docs (05.md) |
| DEC-043 | Proto Any | **DEC-044** | In serialization docs (15.md) |
| DEC-044 | Variant-aware resolution | **DEC-068** | In deps docs (05.md) |
| DEC-045 | Supply-chain security | **DEC-069** | In deps docs (05.md) |
| DEC-045 | LLVM passes | **DEC-053** | In compiler docs (21.md) |
| DEC-046 | Namespace verification | **DEC-070** | In deps docs (05.md) |
| DEC-046 | Profiling/PGO | **DEC-054** | In tooling docs (20.md) |
| DEC-047 | Vendoring | **DEC-071** | In deps docs (05.md) |
| DEC-048 | Dependency perms | **DEC-072** | In deps docs (05.md) |
| DEC-049 | Sandboxed codegen | **DEC-073** | In deps docs (05.md) |
| DEC-050 | BOM/version catalog | **DEC-074** | In deps docs (05.md) |
| DEC-050 | Benchmark strategy | **DEC-055** | In tooling docs (12.md) |
| DEC-051 | Kconfig build config | **DEC-075** | In deps docs (05.md) |
| DEC-052 | Metadata patching | **DEC-076** | In deps docs (05.md) |
| DEC-053 | no_panic | **DEC-077** | In safety docs (13.md) |
| DEC-054 | Safety profiles | **DEC-078** | In safety docs (13.md) |
| DEC-055 | Range types | **DEC-079** | In safety docs (13.md) |
| DEC-056 | Contracts | **DEC-080** | In safety docs (13.md) |
| DEC-057 | Bounded loops | **DEC-081** | In safety docs (13.md) |
| DEC-058 | Safe-state transitions | **DEC-082** | In safety docs (13.md) |
| DEC-059 | WCET annotations | **DEC-083** | In safety docs (13.md) |
| DEC-060 | Traceability annotations | **DEC-084** | In safety docs (13.md) |
| DEC-061 | Fixed-point types | **DEC-085** | In safety docs (13.md) |
| DEC-062 | Deterministic concurrency | **DEC-086** | In safety docs (13.md) |
| DEC-063 | Certified stdlib | **DEC-087** | In safety docs (13.md) |
| DEC-064 | Watchdog integration | **DEC-088** | In safety docs (13.md) |
| DEC-065 | Measured boot | **DEC-089** | In UEFI docs (11.md) |
| DEC-066 | UEFI security arch | **DEC-090** | In UEFI docs (11.md) |
| DEC-067 | Cross-domain loading | **DEC-091** | In UEFI docs (11.md) |
| DEC-068 | RIM/DICE integration | **DEC-092** | In UEFI docs (11.md) |
| DEC-069 | UEFI boot phase typestate | **DEC-093** | In UEFI docs (11.md) |

### 09.md Internal Remapping

| Old DEC (09.md stream) | Old Topic | New DEC |
|------------------------|-----------|---------|
| DEC-001 | Mutability model | Merge into DEC-001 (reconcile with 00.md) |
| DEC-002 | Allocator architecture | **DEC-049** |
| DEC-003 | Cross-compilation | **DEC-050** |
| DEC-004 | FFI design | Absorbed by DEC-037 (FFI boundary safety) |
| DEC-005 | Stdlib tiers | **DEC-051** |
| DEC-006 | Runtime profiles | **DEC-052** |
| DEC-007 | Syscall layer | Absorbed by DEC-038 (syscall sandboxing) |

---

## 6. Cross-Reference Update Summary

Each file's internal DEC references need updating per the remapping table above.
The key principle: **identify which TOPIC a DEC reference refers to, then map to the new number.**

For example, when a file says "DEC-020 (Hardened Binaries)", that becomes "DEC-036".
When it says "DEC-045 (LLVM passes)", that becomes "DEC-053".

### Files Requiring Cross-Link Updates

- **Every DEC file** will need its header DEC numbers updated
- Files with the most cross-references needing changes:
  - `07.md` (security) — internal DEC-020–024 → DEC-036–040
  - `08.md` (async) — internal DEC-012–016 → DEC-020–024
  - `11.md` (UEFI) — references dozens of DECs across all ranges
  - `13.md` (safety-critical) — references dozens of DECs; internal DEC-053–064 → DEC-077–088
  - `04.md` (build) — internal DEC-036–042 → DEC-057–063
  - `05.md` (deps) — internal DEC-040–052 → DEC-064–076
  - `27.md` (memory safety) — references many security DECs that change
  - `28.md` (assignment/audit) — references security DECs
  - `30.md` (trust) — references DEC-020–024

---

*This plan is ready for execution. Next steps:*
1. *Move research/overview files*
2. *Delete duplicates*
3. *Rename DEC files to new positions (via temp names to avoid collisions)*
4. *Update DEC numbers inside each file*
5. *Fix cross-references*
6. *Create INDEX.md*
