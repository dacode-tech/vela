# Vela Language — Design Decision Index

> Master index of all **126 Design Decisions (DECs)** for the Vela programming language.
> Each DEC is a self-contained, approved-or-proposed design decision with rationale,
> alternatives considered, and implementation notes.

---

## Overview & Reference

| Document | Description |
|----------|-------------|
| [overview.md](overview.md) | Language Vision & Core Principles |
| [skills.md](skills.md) | Language Specification Summary (quick-reference) |
| [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) | Deferred & unresolved design questions (OQ-001–OQ-005) |

---

## DEC Documents

### Language Foundations — [00.md](00.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-001 | Variable Declarations — `const` / `var` | ACCEPTED |
| DEC-002 | Error Propagation — `??` operator | ACCEPTED |
| DEC-003 | Optional Fallback — `or` keyword | ACCEPTED |
| DEC-004 | Resource Cleanup — `defer` / `errdefer` | ACCEPTED |
| DEC-005 | Inline Methods in Struct Bodies | ACCEPTED |
| DEC-006 | Inline Test Blocks | ACCEPTED |
| DEC-007 | Explicit Uninitialized — `undefined` | ACCEPTED |
| DEC-008 | `Result<T,E>` / `Option<T>` | ACCEPTED |
| DEC-009 | Angle-Bracket Generics | ACCEPTED |
| DEC-010 | Newline-Terminated Statements | ACCEPTED |
| DEC-011 | Effect Annotations | ACCEPTED |

### Annotations, Testing & Fuzzing — [01.md](01.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-012 | Typed Annotation System | ACCEPTED |
| DEC-013 | Test Framework — Three-Tier | ACCEPTED |
| DEC-014 | Compiler-Guided Fuzzing | ACCEPTED |
| DEC-015 | File Extension — `.vl` | ACCEPTED |
| DEC-016 | Struct Literal Syntax & Defaults | ACCEPTED |

### Closures, Capture & `defer` — [02.md](02.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-017 | Variable Capture Model | PROPOSED |
| DEC-018 | Arena-Compatible Closures | PROPOSED |
| DEC-019 | Refined `defer` / `errdefer` | PROPOSED |

### Async & Concurrency — [03.md](03.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-020 | Stackless Coroutines | PROPOSED |
| DEC-021 | Postfix `await` Keyword | PROPOSED |
| DEC-022 | Structured Concurrency — `taskgroup` | PROPOSED |
| DEC-023 | Typed Channels with `select` | PROPOSED |
| DEC-024 | Pluggable Executor Model | PROPOSED |

### Trust & Safety — [04.md](04.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-025 | Unified Trust Tiers | PROPOSED |

### Compiler Safety — [05.md](05.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-026 | Assignments Are Statements | PROPOSED |
| DEC-027 | Memory Safety Audit | PROPOSED |

### Memory Safety & Enforcement — [06.md](06.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-028 | Mandatory Bounds Checking | PROPOSED |
| DEC-029 | Integer Overflow — Defined Behavior | PROPOSED |
| DEC-030 | `Secret<T>` — Sensitive Data | PROPOSED |
| DEC-031 | Definite Initialization Analysis | PROPOSED |
| DEC-032 | Mandatory Precedence Parentheses | PROPOSED |
| DEC-033 | Integer Narrowing Conversion | PROPOSED |
| DEC-034 | Exhaustive `match` Requirement | PROPOSED |
| DEC-035 | Unused Result Is Error | PROPOSED |

### Security, FFI & Sandboxing — [07.md](07.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-036 | Hardened Binary Defaults | PROPOSED |
| DEC-037 | FFI Boundary Safety | PROPOSED |
| DEC-038 | Declarative Syscall Sandboxing | PROPOSED |
| DEC-039 | Process-Isolated FFI | PROPOSED |
| DEC-040 | Capability-Typed FFI Modules | PROPOSED |

### Syntax Details — [08.md](08.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-041 | Multi-line Comments, Strings & Text Literals | PROPOSED |

### Data Layout — [09.md](09.md), [10.md](10.md)

| DEC | Topic | File | Status |
|-----|-------|------|--------|
| DEC-042 | Endianness, Packing & Alignment | [09.md](09.md) | PROPOSED |
| DEC-043 | MMIO & Bitfield Access | [10.md](10.md) | PROPOSED |

### Serialization — [11.md](11.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-044 | Dynamic Unmarshalling & Proto Any | PROPOSED |

### Bare-Metal & Boot — [12.md](12.md), [13.md](13.md), [14.md](14.md), [15.md](15.md)

| DEC | Topic | File | Status |
|-----|-------|------|--------|
| DEC-045 | Inline Assembly & Bare-Metal Primitives | [12.md](12.md) | PROPOSED |
| DEC-046 | Boot Sequences — Capability Annotations | [13.md](13.md) | PROPOSED |
| DEC-047 | Vector Tables | [14.md](14.md) | PROPOSED |
| DEC-048 | SVD as First-Class Compiler Input | [15.md](15.md) | PROPOSED |

### Runtime Architecture — [16.md](16.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-049 | Allocator Architecture | PROPOSED |
| DEC-050 | Cross-Compilation Model | PROPOSED |
| DEC-051 | Standard Library Tiers | PROPOSED |
| DEC-052 | Runtime Profiles — OS / Bare-Metal / WASM | PROPOSED |

### Compiler & Tooling — [17.md](17.md), [18.md](18.md), [19.md](19.md)

| DEC | Topic | File | Status |
|-----|-------|------|--------|
| DEC-053 | Custom LLVM IR Passes | [17.md](17.md) | PROPOSED |
| DEC-054 | Profiling, Instrumentation & PGO | [18.md](18.md) | PROPOSED |
| DEC-055 | Benchmark Strategy | [19.md](19.md) | PROPOSED |

### Platform Targets — [20.md](20.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-056 | Android Platform Target & JVM Interop | PROPOSED |

### Build System & VelaOS — [21.md](21.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-057 | Compilation Caching | PROPOSED |
| DEC-058 | Bazel Integration & Hermetic Builds | PROPOSED |
| DEC-059 | Gazelle Plugin — Auto BUILD Files | PROPOSED |
| DEC-060 | VelaOS Package Model | PROPOSED |
| DEC-061 | Layer Architecture (Yocto-Inspired) | PROPOSED |
| DEC-062 | Kconfig Distribution Config | PROPOSED |
| DEC-063 | End-to-End Build Pipeline | PROPOSED |

### Dependency Management — [22.md](22.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-064 | Manifest Format — `vela.mod` | PROPOSED |
| DEC-065 | Lockfile — `vela.lock` | PROPOSED |
| DEC-066 | Version Resolution — MVS | PROPOSED |
| DEC-067 | Rich Version Semantics | PROPOSED |
| DEC-068 | Variant-Aware Resolution | PROPOSED |
| DEC-069 | Supply-Chain Security | PROPOSED |
| DEC-070 | Namespace Verification | PROPOSED |
| DEC-071 | Vendoring & Mirroring | PROPOSED |
| DEC-072 | Dependency Permissions | PROPOSED |
| DEC-073 | Sandboxed Code Generation | PROPOSED |
| DEC-074 | BOM / Version Catalogs | PROPOSED |
| DEC-075 | Kconfig Build Configuration (`.velaconfig`, `feature`/`target`/`choice`) | PROPOSED |
| DEC-076 | Component Metadata Patching | PROPOSED |

### Safety-Critical Profiles — [23.md](23.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-077 | `no_panic` — Panic Freedom Effect | PROPOSED |
| DEC-078 | Safety Profiles (SIL / ASIL / DAL) | PROPOSED |
| DEC-079 | Range / Constrained Types | PROPOSED |
| DEC-080 | Contract-Based Programming | PROPOSED |
| DEC-081 | Bounded Loops — Termination Proof | PROPOSED |
| DEC-082 | Safe-State Transitions | PROPOSED |
| DEC-083 | WCET Annotations | PROPOSED |
| DEC-084 | Traceability Annotations | PROPOSED |
| DEC-085 | Fixed-Point Arithmetic Types | PROPOSED |
| DEC-086 | Deterministic Concurrency Profile | PROPOSED |
| DEC-087 | Certified Stdlib Subset — `std.safety` | PROPOSED |
| DEC-088 | Watchdog Integration | PROPOSED |

### Firmware & UEFI — [24.md](24.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-089 | Compiler-Assisted Measured Boot | PROPOSED |
| DEC-090 | UEFI Security Architecture | PROPOSED |
| DEC-091 | Cross-Domain Code Loading | PROPOSED |
| DEC-092 | Automatic RIM & DICE Integration | PROPOSED |
| DEC-093 | UEFI Boot Phase Typestate | PROPOSED |

### Object-Oriented Programming & Type Dispatch — [25.md](25.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-094 | Struct Embedding & Delegation | PROPOSED |
| DEC-095 | Generic Trait Bounds on Methods | PROPOSED |
| DEC-096 | Operator Overloading | PROPOSED |
| DEC-097 | Method Receivers & Reference Semantics | PROPOSED |

### GPU & Accelerator Programming — [26.md](26.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-098 | GPU Kernel Declaration & Effect Annotation | PROPOSED |
| DEC-099 | GPU Launch Queues & Device Selection | PROPOSED |
| DEC-100 | Thread & Block Coordinates — Built-in Functions | PROPOSED |
| DEC-101 | Memory Tiers & Device Allocation | PROPOSED |
| DEC-102 | Synchronization & Thread Barriers | PROPOSED |
| DEC-103 | Host-Device Communication & Signaling | PROPOSED |
| DEC-104 | Platform-Specific Compilation & Optimization Hints | PROPOSED |

### JavaScript Transpilation Backend — [27.md](27.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-105 | JavaScript Transpilation Backend — Architecture & Rationale | PROPOSED |
| DEC-106 | Vela-to-JavaScript Construct Mapping | PROPOSED |
| DEC-107 | Arena Semantics in JavaScript | PROPOSED |
| DEC-108 | FFI Bridge via WASM | PROPOSED |
| DEC-109 | Standard Library JS Shim Layer | PROPOSED |

### Compiler-Essential Standard Library Primitives — [28.md](28.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-110 | String — One Type, No Confusion | PROPOSED |
| DEC-111 | Collections — Arena-Backed, Generic, in Prelude | PROPOSED |
| DEC-112 | Core Traits — Minimal Composition Backbone | PROPOSED |
| DEC-113 | Formatting and Diagnostics — `std.fmt` | PROPOSED |
| DEC-114 | File I/O — `std.os.file` | PROPOSED |
| DEC-115 | Process and Environment — `std.os` | PROPOSED |
| DEC-116 | Hashing and String Interning — `std.hash` / `std.intern` | PROPOSED |
| DEC-117 | Bytes and Unicode — `std.bytes` / `std.unicode` | PROPOSED |

### Threading, Synchronization, TLS & IPC — [29.md](29.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-118 | Threading Model — Scoped Threads, Join & Thread Builder | PROPOSED |
| DEC-119 | Synchronization Primitives — Mutex, RwLock, Condvar, Semaphore, Futex, Barriers | PROPOSED |
| DEC-120 | Thread-Local Storage & Arena Integration | PROPOSED |
| DEC-121 | Inter-Process Communication (IPC) | PROPOSED |

### Runtime Implementation & MMU-less Memory Safety — [30.md](30.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-122 | Runtime Implementation — OS vs. Bare-Metal/Embedded Lifecycle | PROPOSED |
| DEC-123 | MMU-less Memory Safety — MPU, PMP, TrustZone, CHERI | PROPOSED |
| DEC-124 | Thread-Aware Arena Strategies for Embedded Multi-Core | PROPOSED |
| DEC-125 | Async Runtime on Bare-Metal — Interrupt-Driven Executor Detail | PROPOSED |

### Compiler Source Organization — [31.md](31.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-126 | Compiler Source Tree Organization for LLM/Agent Ergonomics | PROPOSED |

### String Encoding, Conversion & Embedded Profiles — [32.md](32.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-127 | String Encoding, Bytes↔String Conversion & Embedded String Profiles | PROPOSED |

### Error Model — Trait, Wrapping & Error Chains — [33.md](33.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-128 | Error Model — `Error` Trait, Wrapping, and Error Chains | PROPOSED |

### Debugging, Unwinding & Multi-Language FFI — [34.md](34.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-129 | Debug Information — DWARF / CodeView Symbol Generation | PROPOSED |
| DEC-130 | Stack Unwinding and Panic Diagnostics | PROPOSED |
| DEC-131 | Multi-Language FFI Binding Generation (C, C++, Rust) | PROPOSED |
| DEC-132 | Runtime Sanitizer Integration (ASan, TSan, MSan, Vela-native) | PROPOSED |

### Type Layout Intrinsics & Pointer-Width Integers — [36.md](36.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-133 | Type Layout Intrinsics (`size_of`, `align_of`, `offset_of`, `stride_of`) & `usize`/`isize` | PROPOSED |

### Generic Trait Implementations — [37.md](37.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-134 | Generic Trait Implementations — `impl<T: Bound> Trait for Type<T>` (HIR preservation, vtable/mono mangling) | PROPOSED |

### Async Generators — [135.md](135.md)

| DEC | Topic | Status |
|-----|-------|--------|
| DEC-135 | Async Generators — `async gen fn` yielding `Stream<T>` | PROPOSED |

---

## Research Documents & Strategic Designs

| Document | Topic |
|----------|-------|
| [GPU_ACCELERATOR_DESIGN.md](GPU_ACCELERATOR_DESIGN.md) | Strategic design for GPU/accelerator programming (overview + implementation notes) |
| [research/test-framework.md](research/test-framework.md) | Test Framework & Struct Encoding |
| [research/measured-boot.md](research/measured-boot.md) | Compiler-Assisted Measured Boot & UEFI Security |
| [research/safety-critical.md](research/safety-critical.md) | Safety-Critical Software Across Nine Domains |
| [research/dead-stores.md](research/dead-stores.md) | Dead Stores, PVS-Studio & Compiler Safety Lessons |
| [research/compiler-safety-draft.md](research/compiler-safety-draft.md) | Superseded draft of compiler safety DECs |
