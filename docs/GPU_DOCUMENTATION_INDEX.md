# Vela GPU & Accelerator Programming — Complete Documentation Index

This document indexes all GPU/accelerator programming resources created for Vela, organized by purpose and depth.

---

## Quick Start (5 minute read)

**For people who want to understand Vela GPU programming quickly:**

1. **Start here:** [GPU_PROGRAMMING_QUICKSTART.md](GPU_PROGRAMMING_QUICKSTART.md)
   - Quick reference table of GPU constructs
   - 6 practical code patterns (vector add, convolution, histogram, etc.)
   - Common patterns and compiler mapping
   - Performance tips

2. **Then read:** [GPU_INTEGRATION_SUMMARY.md](GPU_INTEGRATION_SUMMARY.md#why-vela-for-gpu-programming)
   - Why Vela is good for GPU programming
   - How it fits Vela's core principles
   - Apple Silicon deep dive
   - Use cases enabled

---

## Comprehensive Reference (30 minute read)

**For people implementing GPU support or writing complex kernels:**

1. **Strategic Design:** [GPU_ACCELERATOR_DESIGN.md](GPU_ACCELERATOR_DESIGN.md)
   - Problem statement
   - Core design decisions (DECs 98-104 overview)
   - Memory management patterns (unified vs. discrete)
   - LLM code generation examples
   - Compiler implementation notes
   - Open questions for design review

2. **Architecture & Relationships:** [GPU_ARCHITECTURE.md](GPU_ARCHITECTURE.md)
   - System architecture diagram
   - Type and trait hierarchy
   - Compilation pipeline
   - Memory layout examples
   - Code structure organization
   - Decision dependencies
   - Implementation roadmap

3. **Individual Design Decisions:** [docs/DEC/26.md](DEC/26.md)
   - **DEC-098** — GPU Kernel Declaration & Effect Annotation
   - **DEC-099** — GPU Launch Queues & Device Selection
   - **DEC-100** — Thread & Block Coordinates — Built-in Functions
   - **DEC-101** — Memory Tiers & Device Allocation
   - **DEC-102** — Synchronization & Thread Barriers
   - **DEC-103** — Host-Device Communication & Signaling
   - **DEC-104** — Platform-Specific Compilation & Optimization Hints

4. **Integration Summary:** [GPU_INTEGRATION_SUMMARY.md](GPU_INTEGRATION_SUMMARY.md)
   - How GPU design fits Vela's 5 core principles
   - Apple Silicon advantages
   - Portability strategy
   - Compiler implementation roadmap
   - Use cases enabled
   - Performance characteristics

---

## Design Decision Details

### DEC-098: GPU Kernel Declaration & Effect Annotation

**What:** Mark GPU kernels with `gpu` effect annotation (extends DEC-011)

**Key Syntax:**
```vela
gpu fn blur_kernel(input: &[u8], output: &mut [u8]) { ... }
#[target(metal)] gpu fn blur_metal(...) { ... }
```

**Key Points:**
- `gpu` functions unreachable from CPU; must call via `LaunchQueue`
- Return type must be `()` (void); output via parameters
- No `io`, `alloc`, or `async` effects allowed inside kernels
- Platform-specific variants via `#[target(...)]`

**File:** [DEC/26.md](DEC/26.md) — DEC-098 section

---

### DEC-099: GPU Launch Queues & Device Selection

**What:** Trait-based device discovery and work scheduling

**Key Types:**
```vela
struct GpuDevice { capability: &dyn GpuCapability }
struct LaunchQueue { device: &GpuDevice }
struct GridSpec { blocks: u32, threads_per_block: u32 }
```

**Key Pattern:**
```vela
const device = GpuDevice.default() ?? GpuDevice.enumerate()?.first()??
const queue = device.create_queue()??
queue.launch(&kernel, &grid, args)??
queue.wait()??
```

**Key Points:**
- Supports NVIDIA, AMD, Intel, Apple Metal
- Compile-time specialization via `-target` flag
- Runtime polymorphism via trait objects
- Queue is async; `wait()` blocks

**File:** [DEC/26.md](DEC/26.md) — DEC-099 section

---

### DEC-100: Thread & Block Coordinates

**What:** Built-in functions to access thread/block IDs (replaces magic variables)

**Key Functions:**
```vela
fn threadIdx() -> Coord3D
fn blockIdx() -> Coord3D
fn blockDim() -> Coord3D
fn gridDim() -> Coord3D
fn warp_size() -> u32
```

**Mapping to Platforms:**
- CUDA: Direct NVPTX intrinsics
- Metal: `thread_position_in_threadgroup()`, etc.
- OpenCL: `get_local_id()`, etc.

**Key Points:**
- Only callable inside `gpu fn` (compile-time check)
- Returns `Coord3D { x, y, z }`
- Zero-cost abstraction; compiler inlines

**File:** [DEC/26.md](DEC/26.md) — DEC-100 section

---

### DEC-101: Memory Tiers & Device Allocation

**What:** Type-safe memory abstraction for different GPU memory regions

**Key Types:**
```vela
trait DeviceMemory {
    fn allocate(size: u64) -> Result<&[u8]>
    fn deallocate(&mut buf) -> Result<()>
}

struct GlobalMemory { ... }      // GPU VRAM (discrete)
struct UnifiedMemory { ... }     // Shared CPU↔GPU (Apple)
struct HostMemory { ... }        // CPU RAM
```

**Key Patterns:**
- **Unified memory:** No copy needed; zero-latency access
- **Discrete GPU:** Explicit `copy_from_host()` / `copy_to_host()`
- **Shared memory in kernel:** `var tile: [32][32]u8 = undefined`

**File:** [DEC/26.md](DEC/26.md) — DEC-101 section

---

### DEC-102: Synchronization & Thread Barriers

**What:** Explicit synchronization via trait methods (not magic functions)

**Key Types:**
```vela
trait Barrier {
    fn sync_block(self: &Self) -> Result<()>
    fn sync_warp(self: &Self) -> Result<()>
    fn fence(self: &Self, scope: FenceScope) -> Result<()>
}

trait Atomic<T> {
    fn atomic_add(self: &Self, addr: &mut T, val: T) -> Result<T>
    fn atomic_cas(...) -> Result<bool>
}
```

**Key Pattern:**
```vela
const barrier = DeviceBarrier { }
barrier.sync_block()??  // All threads reach before proceeding
barrier.atomic_add(&mut histogram[bin], 1)??  // Thread-safe increment
```

**Implementation:**
- CUDA: `__syncthreads()`
- Metal: `threadgroup_barrier(mem_flags::mem_device)`
- OpenCL: `barrier(CLK_GLOBAL_MEM_FENCE)`

**File:** [DEC/26.md](DEC/26.md) — DEC-102 section

---

### DEC-103: Host-Device Communication & Signaling

**What:** Trait-based bidirectional IPC for GPU→Host notifications

**Key Types:**
```vela
pub trait HostDeviceSignal {
    fn signal_host(event_id: u32, data: u64) -> Result<()>
    fn signal_device(event_id: u32, data: u64) -> Result<()>
}

pub struct HostDeviceChannel { ... }
pub struct HostSignalListener { ... }
```

**Key Use Cases:**
1. GPU reports progress to host
2. Host responds to GPU requests (virtual syscalls)
3. Bidirectional task coordination

**Implementation:**
- Shared memory buffer between CPU and GPU
- Platform-specific delivery (callbacks vs. polling)

**File:** [DEC/26.md](DEC/26.md) — DEC-103 section

---

### DEC-104: Platform-Specific Compilation & Hints

**What:** Compile-time kernel selection and optimization hints

**Key Syntax:**
```vela
#[target(metal)]     gpu fn blur_metal(...) { ... }
#[target(cuda)]      gpu fn blur_cuda(...) { ... }
#[target(all)]       gpu fn blur_portable(...) { ... }

@hint(inline)                    // Request inlining
@hint(unroll=8)                  // Loop unroll factor
@hint(fast_math)                 // Relax floating-point
@hint(warp_size=32)              // Assume 32-thread warp
@hint(register_limit=64)         // Register budget
```

**Compiler Behavior:**
- `-target nvptx64` selects `#[target(cuda)]` implementation
- `-target aarch64-apple-darwin` selects `#[target(metal)]`
- Unknown targets use `#[target(all)]` fallback
- Hints passed to LLVM as metadata

**File:** [DEC/26.md](DEC/26.md) — DEC-104 section

---

## Practical Programming Guide

### Best For

| Document | Best For |
|----------|----------|
| **GPU_PROGRAMMING_QUICKSTART.md** | Writing GPU kernels; understanding patterns |
| **GPU_ACCELERATOR_DESIGN.md** | Understanding design rationale; implementation planning |
| **GPU_ARCHITECTURE.md** | Visual learners; system design overview |
| **GPU_INTEGRATION_SUMMARY.md** | Understanding how GPU fits Vela's vision |
| **DEC/26.md** | Detailed technical specification; design rationale |

### Example Workflows

**I want to... write a matrix multiply kernel**
1. Read [GPU_PROGRAMMING_QUICKSTART.md](GPU_PROGRAMMING_QUICKSTART.md#pattern-2-tile-based-computation-with-shared-memory)
2. Look at DEC-100 for `threadIdx()` API
3. Look at DEC-101 for shared memory patterns
4. Look at DEC-102 for `Barrier.sync_block()`

**I want to... support GPU operations in my compiler**
1. Read [GPU_ARCHITECTURE.md](GPU_ARCHITECTURE.md#compilation-pipeline)
2. Read all DECs in [DEC/26.md](DEC/26.md)
3. Review [GPU_ACCELERATOR_DESIGN.md](GPU_ACCELERATOR_DESIGN.md#compiler-implementation-notes)

**I want to... understand Apple Silicon advantages**
1. Read [GPU_INTEGRATION_SUMMARY.md](GPU_INTEGRATION_SUMMARY.md#apple-silicon-deep-dive)
2. Look at DEC-101 examples for `UnifiedMemory`
3. Look at DEC-103 for bidirectional signaling

**I want to... optimize GPU code for NVIDIA**
1. Read [GPU_PROGRAMMING_QUICKSTART.md](GPU_PROGRAMMING_QUICKSTART.md#pattern-5-platform-specific-optimization)
2. Look at DEC-104 for `#[target(cuda)]` syntax
3. Review DEC-104 hints: `@hint(warp_size=32)`, `@hint(unroll=N)`

---

## File Organization

```
docs/
├── DEC/
│   ├── 26.md ......................... DEC-098 through DEC-104 (7 decisions)
│   └── INDEX.md (updated) ............ Master index with GPU section
│
├── GPU_ACCELERATOR_DESIGN.md ........ Strategic overview + implementation
├── GPU_PROGRAMMING_QUICKSTART.md .... Practical patterns & code examples
├── GPU_INTEGRATION_SUMMARY.md ....... Design integration & principles
├── GPU_ARCHITECTURE.md .............. Visual system design & diagrams
└── GPU_DOCUMENTATION_INDEX.md ....... This file (navigation guide)
```

---

## Key Design Principles Reflected

### 1. Local Reasoning
- GPU kernels are self-contained (no implicit cross-device dependencies)
- Thread IDs are accessed via explicit functions, not magic variables
- Synchronization points are visible in source code

### 2. Explicit Over Implicit
- `gpu fn` effect is syntactically required
- Device selection via explicit trait methods
- Memory transfers via explicit `copy_from_host()`/`copy_to_host()`
- All synchronization is explicit trait method calls

### 3. Flat Composition
- No GPU class hierarchy; device polymorphism via traits
- Capabilities are trait implementations, not object inheritance
- Embedding/delegation for device types, not subclassing

### 4. Visible Costs
- GPU launches are explicit in source (`queue.launch(...)`)
- Memory allocation is explicit (`mem.allocate(...)`)
- Synchronization is explicit (`barrier.sync_block()`)
- Data movement is explicit (`mem.copy_*()`)

### 5. No Undefined Behavior
- Integer overflow is defined
- Array bounds are checked
- Null access impossible (no `null` type)
- All GPU operations have specified semantics

---

## Compiler Support Status

| Feature | Status | Location |
|---------|--------|----------|
| `gpu fn` effect annotation | Proposed | DEC-098 |
| Device discovery & traits | Proposed | DEC-099 |
| Thread coordinate built-ins | Proposed | DEC-100 |
| Memory tier traits | Proposed | DEC-101 |
| Barrier synchronization | Proposed | DEC-102 |
| Host-device signaling | Proposed | DEC-103 |
| Platform specialization | Proposed | DEC-104 |
| **LLVM NVPTX (CUDA) lowering** | Design ready | Compiler map |
| **LLVM Metal lowering** | Design ready | Compiler map |
| **LLVM SPIR-V (OpenCL)** | Design ready | Compiler map |

---

## Future Extensions (Post-DEC-104)

**Potential future DECs (not yet written):**

- **DEC-105** — SIMD/Vector types with compiler lowering
- **DEC-106** — Closures in GPU kernels
- **DEC-107** — Nested GPU kernel calls / Recursion
- **DEC-108** — Dynamic GPU memory allocation
- **DEC-109** — Persistent GPU state (frame buffers, meshes)
- **DEC-110** — Profiling & performance counter integration
- **DEC-111** — Formal verification of synchronization
- **DEC-112** — Tensor abstractions with shape tracking

---

## References & Related DECs

### Foundational DECs
- **[DEC-011](00.md)** — Effect Annotations (foundation for `gpu` effect)
- **[DEC-049](16.md)** — Allocator Architecture (inspiration for memory tiers)
- **[DEC-004](00.md)** — `defer` / `errdefer` (cleanup in GPU context)

### Related DECs
- **[DEC-050](16.md)** — Cross-Compilation Model (GPU as target)
- **[DEC-052](16.md)** — Runtime Profiles (GPU profiles)
- **[DEC-057](21.md)** — Compilation Caching (GPU code caching)

---

## Contact & Feedback

Design decisions are PROPOSED and open for feedback. Open questions from DEC-098-104:

1. Can `??` operator work inside `gpu` functions?
2. Should GPU kernels support closures?
3. Should kernels support nested/recursive calls?
4. Should kernels support dynamic memory allocation?
5. How should breakpoints/debugging work in kernels?
6. Should SIMD types be explicit or transparent?

---

## Document Map

```
START HERE
    ↓
[GPU_PROGRAMMING_QUICKSTART.md]
    ↓
    ├─→ Want one pattern? → Look at specific pattern (e.g., convolution)
    ├─→ Want reference table? → Quick Reference section
    └─→ Want to understand more? → Read GPU_INTEGRATION_SUMMARY.md
         ↓
    [GPU_INTEGRATION_SUMMARY.md]
         ↓
         ├─→ Why Vela for GPU? → Section: Why Vela for GPU Programming
         ├─→ How does it fit Vela's principles? → Section: Design Integration
         ├─→ Apple Silicon specifics? → Section: Apple Silicon Deep Dive
         └─→ Want implementation details? → Go to GPU_ARCHITECTURE.md
              ↓
         [GPU_ARCHITECTURE.md]
              ↓
              ├─→ System architecture? → Section: System Architecture
              ├─→ Type hierarchy? → Section: Type & Trait Hierarchy
              ├─→ Compilation pipeline? → Section: Compilation Pipeline
              ├─→ Implementation roadmap? → Section: Next Steps
              └─→ Want full technical spec? → Go to DEC/26.md
                   ↓
              [DEC/26.md] (7 design decisions)
                   ↓
                   ├─→ DEC-098: gpu fn syntax & semantics
                   ├─→ DEC-099: Device & Queue model
                   ├─→ DEC-100: threadIdx/blockIdx API
                   ├─→ DEC-101: Memory tier traits
                   ├─→ DEC-102: Barrier & atomic ops
                   ├─→ DEC-103: Host-device signaling
                   └─→ DEC-104: Platform specialization

DEEP DIVE (for implementers)
    ↓
[GPU_ACCELERATOR_DESIGN.md]
    ├─→ Strategic vision? → Section: Strategic Vision
    ├─→ Design decisions overview? → Section: Design Decisions Overview
    ├─→ Memory patterns? → Section: Memory Management Patterns
    ├─→ LLM code generation? → Section: LLM Code Generation Examples
    └─→ Compiler implementation? → Section: Compiler Implementation Notes
```

---

**Last Updated:** 28 February 2026  
**Status:** Complete GPU system design (DECs 98-104 proposed)  
**Next Step:** Compiler implementation & community feedback
