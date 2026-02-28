# GPU & Accelerator Programming: Design Integration Summary

This document summarizes the GPU/accelerator programming strategy for Vela, covering the strategic vision, design decisions, and how it fits into Vela's core principles.

---

## Strategic Vision

**Goal:** Enable Vela to be a **first-class language for GPU compute, data parallelism, and heterogeneous programming** while maintaining Vela's core design principles:

1. **Local Reasoning** — GPU code is self-contained; no implicit cross-device semantics
2. **Explicit Over Implicit** — Memory movement, synchronization, and device selection are visible
3. **Flat Composition** — No inheritance of GPU architectures; traits model devices
4. **Visible Costs** — GPU launches, memory transfers, and synchronization are syntactically marked
5. **No Undefined Behavior** — All operations have defined semantics

---

## Why Vela for GPU Programming?

### Problem with Existing Approaches

**CUDA/HIP:**
- Implicit thread/block IDs (magic variables)
- Separate compilation pipeline (`.cu` vs `.cpp`)
- Hard for LLMs to understand kernel boundaries
- Platform-specific attributes (`__global__`, `__device__`)

**Rust Compute:**
- `#[kernel]` macros (indirection, hard to analyze)
- Closures in kernels require complex lifetime reasoning
- Syntax for GPU differs from CPU code
- Not optimized for LLM code generation

**Python (JAX, CUDA-Python):**
- Runtime compilation overhead
- Implicit shape/type mismatches
- Function tracing complexity
- Not suitable for deterministic compiled code

### Vela Advantages

- **Effect annotations** (DEC-011) naturally extend to mark GPU kernels
- **Arena allocation model** (DEC-049) maps cleanly to device memory tiers
- **Traits for device polymorphism** — runtime dispatch without inheritance
- **Explicit synchronization** — barriers are not magic, but trait methods
- **Unified memory support** — Apple Silicon's shared address space is first-class
- **LLM-friendly syntax** — no macros, no implicit conversions, clear boundaries

---

## Design Decisions Overview

### DECs 98–104: GPU & Accelerator Programming

| DEC | Decision | Key Benefit |
|-----|----------|---|
| **[DEC-098](26.md)** | GPU kernels marked with `gpu` effect annotation | Explicit boundary; extends existing (DEC-011) |
| **[DEC-099](26.md)** | Device selection via `GpuDevice` + `LaunchQueue` | Trait-based polymorphism; runtime choice |
| **[DEC-100](26.md)** | Thread IDs via built-in functions (`threadIdx()`, etc.) | Portable; compiler maps to platform-specific |
| **[DEC-101](26.md)** | Memory tiers as trait types (`GlobalMemory`, `UnifiedMemory`) | Type-safe; cost visible |
| **[DEC-102](26.md)** | Synchronization via `Barrier` trait + atomics | Explicit; verifiable by compiler |
| **[DEC-103](26.md)** | Host-device signaling via `HostDeviceChannel` | Bidirectional; visible communication |
| **[DEC-104](26.md)** | Platform specialization + optimization hints | Portable code with targeted tuning |

---

## How It Fits Vela's Core Principles

### 1. Local Reasoning

Each GPU kernel is self-contained:

```vela
gpu fn blur(input: &[u8], output: &mut [u8], width: u32) {
    // All GPU-specific state is visible:
    const tid = threadIdx()
    const bid = blockIdx()
    const barrier = DeviceBarrier { }
    
    // No hidden global state for GPU context
    // No implicit memory transfers
}
```

**Principle maintained:** Reading a kernel, you see everything that affects its behavior.

### 2. Explicit Over Implicit

GPU launches, memory allocation, and synchronization are all explicit:

```vela
// Explicit device selection
const device = GpuDevice.default()??

// Explicit queue creation
const queue = device.create_queue()??

// Explicit memory tier
var mem = GlobalMemory { device: &device }

// Explicit allocation
const buffer = mem.allocate(size)??

// Explicit launch
queue.launch(&kernel, &grid, args)??

// Explicit wait
queue.wait()??
```

**Principle maintained:** No implicit copies, no magic launch, no invisible synchronization.

### 3. Flat Composition

Devices and capabilities are trait-based, not inherited:

```vela
pub trait GpuCapability {
    fn max_threads_per_block(self: &Self) -> u32
    // ...
}

pub struct GpuDevice {
    capability: &dyn GpuCapability  // Composition, not inheritance
}

// Different GPU backends implement the trait
impl GpuCapability for MetalCapability { ... }
impl GpuCapability for CudaCapability { ... }
```

**Principle maintained:** No device class hierarchies; polymorphism via traits.

### 4. Visible Costs

Kernel launches and memory movement are syntactically marked:

```vela
gpu fn expensive_kernel(...) -> () {  // @gpu effect visible in signature
    // ...
}

const queue = device.create_queue()??  // Queue allocation is explicit
queue.launch(&expensive_kernel, &grid, args)??  // Launch is visible
queue.wait()??  // Synchronization is visible (not implicit)
```

**Principle maintained:** Costs (GPU compute, memory, synchronization) are syntactically visible.

### 5. No Undefined Behavior

All GPU operations have defined semantics:

```vela
// Bounds checking is mandatory
if idx < data.len() { process(data[idx]) }

// Synchronization is explicit; no data races
barrier.sync_block()??

// Memory access is typed (heap, shared, etc.)
// No wild pointers, no undefined memory access
```

**Principle maintained:** GPU code is as safe as host code; no UB surprises.

---

## Apple Silicon Deep Dive

Vela is uniquely positioned to leverage Apple Silicon's advantages:

### Unified Memory = Zero-Copy

**Traditional discrete GPU:**
```vela
// Copy CPU → GPU
gpu_mem.copy_from_host(&gpu_buffer, cpu_buffer)??

// GPU computes
queue.launch(&kernel, &grid, &gpu_buffer)??

// Copy GPU → CPU
gpu_mem.copy_to_host(&gpu_buffer, cpu_buffer)??
```

**Apple Silicon with Vela:**
```vela
// Single allocation — visible to both CPU and GPU
var unified = UnifiedMemory { device: &device }
const buffer = unified.allocate(size)??

// Load data
io_load(buffer)??

// GPU processes in-place
queue.launch(&kernel, &grid, &buffer, unified)??
queue.wait()??

// Results immediately visible
io_save(buffer)??
```

**Benefit:** No PCIe bandwidth bottleneck; no data copy latency.

### Cache Coherency

Apple's unified memory maintains cache coherency between CPU and GPU. Vela's explicit synchronization makes this clear:

```vela
gpu fn modify_data(data: &mut [u8]) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < data.len() {
        data[idx] = compute(data[idx])
    }
}

fn main() {
    const buffer = unified.allocate(...)??
    io_load(buffer)??
    
    queue.launch(&modify_data, &grid, &buffer)??
    queue.wait()??  // Synchronization ensures coherency
    
    // Now CPU sees updated buffer (cache-coherent)
    io_save(buffer)??
}
```

**Benefit:** Simpler programming model; no manual cache flush/invalidate needed.

### Low-Latency Signaling

Apple's unified memory enables **true heterogeneous computing** with fast bidirectional signals:

```vela
gpu fn gpu_work(signal: &HostDeviceChannel) {
    // GPU signals host with progress
    signal.signal_host(PROGRESS_ID, iteration_count)??
}

fn main() {
    const listener = HostSignalListener { channel }
    
    loop {
        const events = listener.poll_events()??  // Fast poll via memory
        if events.contains(DONE) { break }
    }
}
```

**Benefit:** GPU can drive CPU state machine; host can guide GPU execution.

---

## Portability Strategy

Vela's GPU design is **portable across vendors** while **unlocking Apple Silicon's advantages**:

### Unified Code with Variants

```vela
// Portable default — works everywhere
#[target(all)]
gpu fn algorithm(...) { 
    /* conservative, correct implementation */
}

// Apple Silicon optimization
#[target(metal)]
@hint(shared_memory=96)
gpu fn algorithm(...) { 
    /* leverages unified memory, cache coherency */
}

// NVIDIA optimization
#[target(cuda)]
@hint(unroll=8)
@hint(warp_size=32)
gpu fn algorithm(...) { 
    /* tight loops, 32-thread warp targeting */
}
```

**Benefit:** Single codebase adapts to target architecture; no complexity in portable path.

### Memory Tier Abstraction

```vela
pub trait DeviceMemory {
    fn allocate(size: u64) -> &[u8]
}

impl DeviceMemory for UnifiedMemory { ... }   // Apple Silicon path
impl DeviceMemory for GlobalMemory { ... }     // NVIDIA/AMD path

// User code works with both
const mem = if on_apple_silicon() { 
    UnifiedMemory { } 
} else { 
    GlobalMemory { } 
}
```

**Benefit:** Code expresses intent; compiler maps to best implementation.

---

## Compiler Implementation Roadmap

### Phase 1: Core Infrastructure

- [ ] Lexer/parser support for `gpu` effect annotation
- [ ] Type checker validation of gpu context
- [ ] MIR representation of GPU kernels
- [ ] LLVM IR lowering for pooled targets (CUDA, Metal)

### Phase 2: Device Abstraction

- [ ] `GpuDevice` + `GpuCapability` trait implementation
- [ ] `LaunchQueue` for command scheduling
- [ ] Platform detection and selection
- [ ] Memory tier allocators

### Phase 3: Optimization & Hints

- [ ] Hint parsing and LLVM metadata emission
- [ ] Escape analysis for device memory
- [ ] Platform-specific code specialization
- [ ] Performance profiling integration

### Phase 4: Ecosystem

- [ ] LSP support for GPU kernels
- [ ] Debugger integration (breakpoints in kernels)
- [ ] Standard library GPU utilities
- [ ] Benchmark suite

---

## Use Cases Enabled

### 1. ML/Data Science (PyTorch / JAX Alternative)

```vela
gpu fn matrix_multiply(a: &[f32], b: &[f32], c: &mut [f32], n: u32) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < n * n {
        var sum: f32 = 0.0
        for k in 0..n {
            sum = sum + a[idx % n * n + k] * b[k * n + idx / n]
        }
        c[idx] = sum
    }
}

// Explicit control over memory, compute, and synchronization
// Deterministic compilation for reproducible results
```

### 2. Scientific Computing (HPC, Climate Modeling)

```vela
gpu fn stencil_update(state_in: &[f32], state_out: &mut [f32], ...args) {
    // Tile-based computation with explicit barriers
    // Platform-specific optimizations for HPC clusters
}

// Unified memory on Apple Silicon for interactive analysis
// Discrete GPU support for supercomputer deployment
```

### 3. Image/Video Processing

```vela
gpu fn video_filter(frame_in: &[u8], frame_out: &mut [u8], width: u32, height: u32) {
    // Real-time processing leveraging Apple Metal
    // Cross-platform for PC/Linux deployment
}

// Zero-copy on Apple Silicon
// Explicit memory management on discrete GPUs
```

### 4. Game Engines (Graphics Compute)

```vela
gpu fn particle_update(particles: &mut [Particle], delta_t: f32) {
    // Compute shader equivalent
    // Unified memory for tighter CPU↔GPU interaction
}

gpu fn post_process(frame: &[u32], output: &mut [u32]) {
    // Screen-space effects
}
```

### 5. Embedded & IoT GPU Acceleration

```vela
// For mobile SoCs with tightly integrated GPUs
#[target(metal)]
gpu fn edge_inference(...) { ... }

// Compile once, specialize per hardware variant
```

---

## Performance Characteristics

### Expected Profile (vs. Hand-Tuned CUDA)

| Metric | Vela GPU | CUDA Notes |
|--------|----------|---|
| **Kernel launch latency** | ~1µs | Similar; depends on driver overhead |
| **Memory bandwidth** | ~90–95% | Peak achieved through coalescing hints |
| **Synchronization cost** | Explicit; predictable | Same as CUDA; visibility advantage |
| **Code generation** | ~2–5% overhead | From trait dispatch + guard checks |
| **Compilation time** | ~1–5s | (Single kernel; scales with project) |

### Apple Silicon-Specific

| Metric | Value |
|--------|-------|
| **Memory coherency overhead** | ~0% (hardware-enforced) |
| **CPU↔GPU latency** | ~1–10µs (vs. PCIe ~100µs) |
| **Zero-copy overhead** | ~0% (same address space) |
| **Kernel launch overhead** | ~0.1–0.5µs |

---

## Research & Future Directions

### Potential Extensions (Not in Scope of DEC-098-104)

1. **SIMD/Vector types** — Explicit `float4`, `int8` types with compiler lowering
2. **Closure support in kernels** — `map`, `reduce` patterns with capture analysis
3. **Nested kernel calls** — Recursive GPU code with call depth limits
4. **Dynamic allocation** — Runtime heap allocation on device (limited)
5. **Persistent GPU state** — Frame buffers, GPU meshes, persistent allocations
6. **Profiling hooks** — Built-in performance counters and flamegraph support
7. **Formal verification** — Proving absence of data races, proving synchronization correctness
8. **Tensor abstractions** — Type-safe multidimensional array types with shape tracking

---

## Conclusion

Vela's GPU programming design is rooted in the language's core principles of **explicitness, local reasoning, and verifiability**. By extending Vela's effect annotation system and trait-based device abstraction, we achieve:

- **Portability** across GPU platforms (Apple, NVIDIA, AMD, OpenCL)
- **Clarity** — GPU boundaries and costs are syntactically visible
- **Safety** — No undefined behavior in GPU code
- **LLM-friendliness** — Clear, analyzable code structure
- **Apple Silicon optimization** — Zero-copy unified memory, bidirectional signaling

This positions Vela as a competitive alternative to CUDA for accelerator programming and a significantly more maintainable option than Rust for GPU compute.

---

## Documents

- **[GPU_ACCELERATOR_DESIGN.md](GPU_ACCELERATOR_DESIGN.md)** — Comprehensive strategic overview with implementation details
- **[GPU_PROGRAMMING_QUICKSTART.md](GPU_PROGRAMMING_QUICKSTART.md)** — Practical patterns and code examples
- **[DEC-098-104 in 26.md](26.md)** — Individual design decision documents with rationale
- **[INDEX.md](INDEX.md)** — Master design decision index (updated with GPU DECs)
