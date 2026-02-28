# GPU Architecture & Component Relationships

Visual guide to how Vela's GPU/accelerator system is organized.

---

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     Vela GPU Programming Model                  │
└─────────────────────────────────────────────────────────────────┘

┌─ HOST SIDE (CPU) ────────────────────────────────────────────┐
│                                                                │
│  fn main() {                                                 │
│    ┌──────────────────────────────────────────────────────┐  │
│    │ Device Selection (DEC-099)                           │  │
│    │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │  │
│    │ const device = GpuDevice.default()??                │  │
│    │ const queue = device.create_queue()??              │  │
│    └──────────────────────────────────────────────────────┘  │
│                           │                                    │
│    ┌──────────────────────▼──────────────────────────────┐  │
│    │ Memory Allocation (DEC-101)                         │  │
│    │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │  │
│    │ var gpu_mem = GlobalMemory { ... }                 │  │
│    │ const buffer = gpu_mem.allocate(size)??           │  │
│    └──────────────────────────────────────────────────────┘  │
│                           │                                    │
│    ┌──────────────────────▼──────────────────────────────┐  │
│    │ Kernel Launch (DEC-098, 099)                       │  │
│    │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │  │
│    │ const grid = GridSpec { ... }                      │  │
│    │ queue.launch(&my_gpu_kernel, &grid, args)??      │  │
│    │ queue.wait()??  ← Synchronization                │  │
│    └──────────────────────────────────────────────────────┘  │
│  }                                                             │
│                                                                │
└────────────────────────┬─────────────────────────────────────┘
                         │
                    Command Queue
                         │
┌────────────────────────▼─────────────────────────────────────┐
│                  GPU DEVICE RUNTIME                           │
│                                                                │
│  ┌──────────────────────────────────────────────────────┐    │
│  │ Device Capability (DEC-099)                          │    │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │    │
│  │ struct GpuDevice {                                 │    │
│  │   capability: &dyn GpuCapability              │    │
│  │   // Trait object → runtime polymorphism      │    │
│  │ }                                              │    │
│  │ ┌─────────────────┬──────────────────────┐   │    │
│  │ │ Metal Backend   │ CUDA Backend         │   │    │
│  │ │ (Apple Silicon) │ (NVIDIA)             │   │    │
│  │ └─────────────────┴──────────────────────┘   │    │
│  └──────────────────────────────────────────────────────┘    │
│                                                                │
│  ┌──────────────────────────────────────────────────────┐    │
│  │ Kernel Execution (DEC-098)                           │    │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │    │
│  │                                                       │    │
│  │  gpu fn my_kernel(...) {  ← @gpu effect annotation  │    │
│  │    const tid = threadIdx()    ← DEC-100             │    │
│  │    const bid = blockIdx()                           │    │
│  │    const barrier = DeviceBarrier { }               │    │
│  │    barrier.sync_block()??  ← DEC-102               │    │
│  │  }                                                   │    │
│  │                                                       │    │
│  │  Platform Specialization (DEC-104):                │    │
│  │  #[target(metal)] gpu fn kernel_metal(...) {...}  │    │
│  │  #[target(cuda)]  gpu fn kernel_cuda(...)  {...}  │    │
│  │  #[target(all)]   gpu fn kernel_portable(...){ } │    │
│  └──────────────────────────────────────────────────────┘    │
│                                                                │
│  ┌──────────────────────────────────────────────────────┐    │
│  │ Memory Hierarchy (DEC-101)                           │    │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │    │
│  │                                                       │    │
│  │  Registers (per-thread) ──>> Fast, limited         │    │
│  │  Shared Memory (per-block) ──>> Fast, synced       │    │
│  │  Global Memory (all threads) ──>> Slow, persistent │    │
│  │  Unified Memory (CPU+GPU) ──>> Apple Silicon only  │    │
│  │                                                       │    │
│  │  var tile: [32][32]u8 = undefined  // Shared      │    │
│  │  const global_buf = mem.allocate(4096)??          │    │
│  └──────────────────────────────────────────────────────┘    │
│                                                                │
│  ┌──────────────────────────────────────────────────────┐    │
│  │ Host-Device Signaling (DEC-103)                      │    │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │    │
│  │ signal.signal_host(EVENT_ID, data)??              │    │
│  │ listener.poll_events()??                           │    │
│  │ (Bidirectional communication via shared memory)    │    │
│  └──────────────────────────────────────────────────────┘    │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

---

## Type & Trait Hierarchy

```
┌────────────────────────────────────────────────────────────────┐
│               Device / Capability Abstraction                   │
└────────────────────────────────────────────────────────────────┘

GpuDevice                                    LaunchQueue
┌─────────────────────┐                    ┌──────────────────┐
│ name: string        │───┬─────────────────│ device: &GpuDevice
│ capability:         │   │                │ (command buffer)
│   &dyn             │   │                └──────────────────┘
│   GpuCapability    │   │
└─────────────────────┘   │
                          │
                    ┌─────▼──────────────────────────┐
                    │       GpuCapability            │
                    │        (Trait)                 │
                    ├────────────────────────────────┤
                    │ max_threads_per_block()        │
                    │ shared_memory_per_block()      │
                    │ memory_model()                 │
                    │ ...                            │
                    └──────────────────────────────┬─┘
                                                  │
                    ┌─────────────────────────────┼─────────────────┐
                    │                             │                 │
        ┌───────────▼─────────┐     ┌────────────▼────────┐  ┌─────▼──────────┐
        │MetalCapability      │     │ CudaCapability      │  │ ClCapability   │
        ├─────────────────────┤     │ (NVIDIA)            │  │ (OpenCL)       │
        │impl GpuCapability   │     │ impl GpuCapability  │  │ impl           │
        │for MetalCapability  │     │ for CudaCapability  │  │ GpuCapability  │
        └─────────────────────┘     └─────────────────────┘  └────────────────┘
        (Apple M1/M2/M3/M4)         (NVIDIA RTX/A100/L40)   (AMD HIP, Intel)


┌────────────────────────────────────────────────────────────────┐
│                   Memory Tier Abstraction                        │
└────────────────────────────────────────────────────────────────┘

DeviceMemory (Trait)
┌─────────────────────────────────────┐
│ allocate(size) -> &[u8]             │
│ deallocate(&mut buf)                │
│ tier_name() -> string               │
│ latency_estimate_ns() -> u32        │
└────────────────────────────────────┬┘
         │                           │
┌────────▼──────────┐       ┌────────▼──────────┐
│ GlobalMemory      │       │UnifiedMemory      │
│ (GPU VRAM)        │       │ (Apple/UVA)       │
│ Copy-heavy model  │       │ Zero-copy model   │
└───────────────────┘       └───────────────────┘

         │                           │
         └──────────┬────────────────┘
                    │
         ┌──────────▼────────────────┐
         │  HostMemory               │
         │  (CPU RAM)                │
         └───────────────────────────┘


┌────────────────────────────────────────────────────────────────┐
│              Synchronization & Atomic Operations                │
└────────────────────────────────────────────────────────────────┘

Barrier (Trait)                    Atomic<T> (Trait)
├─ sync_block()                    ├─ atomic_add(addr, val)
├─ sync_warp()                     ├─ atomic_sub(addr, val)
└─ fence(scope)                    ├─ atomic_cas(addr, exp, new)
                                   └─ atomic_xchg(addr, val)

DeviceBarrier (Concrete)           (Implemented for i32, u32, u64)
└─ Compiler lowers to:
   - CUDA: __syncthreads()
   - Metal: threadgroup_barrier(...)
   - OpenCL: barrier(CLK_GLOBAL_MEM_FENCE)


┌────────────────────────────────────────────────────────────────┐
│              Host-Device Communication                          │
└────────────────────────────────────────────────────────────────┘

HostDeviceSignal (Trait)
├─ signal_host(event_id, data)       ← GPU→Host notification
├─ signal_device(event_id, data)     ← Host→GPU notification
└─ return_value(data)                ← GPU result signaling

HostDeviceChannel (Concrete)        HostSignalListener
├─ queue: &LaunchQueue              ├─ wait_for_event(id, timeout)
├─ event_buffer: &mut [u64]         └─ poll_events()
└─ (Shared memory region)
```

---

## Compilation Pipeline

```
┌─────────────────────────────────────────────────────────────────┐
│                  Vela GPU Compilation Flow                      │
└─────────────────────────────────────────────────────────────────┘

VELA SOURCE
    │
    ├─ Host Code (CPU)           GPU Code (Kernels)
    │   fn main() { ... }         gpu fn blur(...) { ... }
    │
    ▼
LEXER / PARSER
    │
    ├─ Identify @gpu effect      Mark GPU context
    │                             Parse built-ins (threadIdx, etc.)
    │
    ▼
AST (Abstract Syntax Tree)
    │
    ├─ Separate CPU AST          Separate GPU AST
    │
    ▼
TYPE CHECKER
    │
    ├─ Verify CPU types          Verify GPU context:
    │   Check function calls      - threadIdx/blockIdx only in @gpu
    │   Resolve traits            - No @io/@async in kernels
    │                             - Memory tiers are valid
    │
    ▼
HIR (High-level IR)
    │
    ├─ CPU: Desugar normal IR    GPU: Arena/memory tier resolution
    │        (DEC-004: defer)           (DEC-101)
    │
    ▼
MIR (Mid-level IR)
    │
    ├─ CPU: Build CFG            GPU: Synchronization analysis
    │        (DEC-020: async)            (DEC-102)
    │
    ▼
PLATFORM SELECTION (DEC-104)
    │
    ├─ Read -target flag         Select best GPU implementation:
    │ e.g., -target nvptx64      #[target(cuda)] ✓
    │                            #[target(all)] (fallback)
    │
    ▼
LLVM IR GENERATION
    │
    ◄─ CPU Path                 ├─► GPU Path
    │                           │
    │                           ├─ CUDA:
    │                           │  - Target: LLVM NVPTX
    │                           │  - Lower threadIdx() → @nvvm intrinsics
    │                           │  - Lower sync_block() → __syncthreads()
    │                           │
    │                           ├─ Metal:
    │                           │  - Generate Metal IR intermediate
    │                           │  - Lower threadIdx → thread_position_in_threadgroup()
    │                           │  - Lower sync → threadgroup_barrier()
    │                           │
    │                           └─ OpenCL:
    │                              - Target: SPIR-V
    │                              - Lower threadIdx → get_local_id()
    │                              - Lower sync → barrier(CLK_GLOBAL_MEM_FENCE)
    │
    ▼
LLVM OPTIMIZATION
    │
    ├─ Apply standard passes      Apply GPU-specific passes
    │  (inlining, loop unroll,    - Warp/wave analysis
    │   constant folding, etc.)   - Register allocation
    │                             - Shared memory optimization
    │                             (Hints from @hint(...) DEC-104)
    │
    ▼
LLVM BACKEND
    │
    ├─ x86-64 / ARM64            CUDA: NVIDIA PTX
    │ (Host executable)           Metal: MSL (Metal Shading Language)
    │                            OpenCL: Device binary
    │
    ▼
LINKING & BINARY
    │
    ├─ Single executable with:
    │  - CPU code (host)
    │  - GPU code (embedded or loaded)
    │  - Device selection logic
    │  - Runtime dispatch
    │
    ▼
RESULT: Native executable with GPU support
    - macOS + Metal: Optimized for M-series
    - Linux + CUDA: Optimized for NVIDIA
    - Cross-platform: Portable with specialization
```

---

## Memory Layout Example

```
┌────────────────────────────────────────────────────────────────┐
│  Memory Tiers on Different Platforms                           │
└────────────────────────────────────────────────────────────────┘

DISCRETE GPU (NVIDIA A100)
┌─────────────────────────────┐
│ Host CPU Memory             │  ← HostMemory trait
│ (DDR4/DDR5 RAM)             │  ~200 GB/s bandwidth
│ 128 GB                      │  ~100 ns latency
└──────────┬──────────────────┘
           │
      [PCIe 4.0]
    32 GB/s bandwidth
           │
           ▼
┌──────────────────────────────┐
│ GPU Memory (A100)            │  ← GlobalMemory trait
├──────────────────────────────┤
│ Global Memory: 80 GB         │  500 GB/s bandwidth
│ Per-block shared: 96 KB      │  ← SharedMemory trait
│ Per-thread registers: 256 KB │  (implicit, in kernel)
└──────────────────────────────┘


UNIFIED MEMORY (Apple M4)
┌──────────────────────────────┐
│ Unified CPU/GPU Memory       │  ← UnifiedMemory trait
│ (LPDDR5X)                    │  450 GB/s bandwidth
│ 24 GB shared                 │  ~50 ns latency
│ Cache-coherent               │  (cross-device)
│                              │
│ ┌────────────────────────┐   │
│ │ CPU cores can access  │   │
│ │ GPU-allocated memory  │   │
│ │ without explicit copy │   │
│ └────────────────────────┘   │
│                              │
│ ┌────────────────────────┐   │
│ │ GPU cores can access  │   │
│ │ CPU-allocated memory  │   │
│ │ without explicit copy │   │
│ └────────────────────────┘   │
└──────────────────────────────┘


Code Path Selection:

on_apple_silicon() {
    var mem = UnifiedMemory { }  // Zero-copy path
    const buf = mem.allocate(1GB)
    // No copy needed!
}

on_nvidia() {
    var mem = GlobalMemory { }   // Must copy
    const buf_gpu = mem.allocate(1GB)
    mem.copy_from_host(buf_gpu, host_buf)  // PCIe transfer
    mem.copy_to_host(buf_gpu, host_buf)    // PCIe transfer
}
```

---

## Code Structure Example

```
vela-gpu-project/
├── src/
│   ├── kernels.vl          (GPU kernels: gpu fn declarations)
│   ├── device.vl           (Device selection, queue management)
│   ├── memory.vl           (Memory tier implementations)
│   └── main.vl             (Host code: fn main)
│
├── tests/
│   └── gpu_tests.vl        (test "kernel produces X output" { ... })
│
└── build.vl                (Build configuration, target selection)


kernels.vl (GPU code):
┌───────────────────────────────────┐
│ @hint(unroll=4)                   │
│ @hint(shared_memory=96)           │
│                                   │
│ #[target(metal)]                  │
│ gpu fn blur_metal(...) { ... }   │
│                                   │
│ #[target(cuda)]                   │
│ gpu fn blur_cuda(...) { ... }    │
│                                   │
│ #[target(all)]                    │
│ gpu fn blur_portable(...) { ... }│
└───────────────────────────────────┘

device.vl (Host code):
┌───────────────────────────────────┐
│ fn select_device() ->              │
│   Result<GpuDevice> { ... }       │
│                                   │
│ fn launch_blur(                   │
│   img_in: &[u8],                 │
│   img_out: &mut [u8],            │
│ ) -> Result<()> { ... }          │
└───────────────────────────────────┘

main.vl (Entry point):
┌───────────────────────────────────┐
│ io fn main() -> Result<()> {      │
│   const img = io_load("img.raw")??│
│   launch_blur(img, output)??      │
│   io_save("output.raw", output)  │
│ }                                 │
└───────────────────────────────────┘
```

---

## Decision Dependencies

```
DEC-011 (Effect Annotations)
       │
       └──────────────────────────────────┐
                                          │
DEC-098 (GPU Kernel @effect)              │
├─ Extends DEC-011                        │
┤                                         │
├─ Depends on: Effect system              │
└─ Enables DEC-099, 100, 102, 103, 104    │
                                          │
       ┌─────────────────────────────────┘
       │
DEC-099 (Device Selection & Queues)
├─ Trait-based polymorphism
├─ Depends on: Trait system (DEC-005)
└─ Enables DEC-101, 103
                                          
DEC-100 (Thread Coordinates)
├─ Built-in functions
├─ Type checker: Only in @gpu context
└─ Depends on: DEC-098


DEC-049 (Allocator Architecture)          DEC-004 (defer)
       │                                         │
       │                                         │
DEC-101 (Memory Tiers)  ◄─────────────────────┘
├─ DeviceMemory trait
├─ UnifiedMemory vs GlobalMemory
└─ Integrates with DEC-099


DEC-102 (Synchronization)
├─ Barrier trait
├─ Atomic operations
├─ Depends on: Trait system
└─ Must be used in @gpu functions (DEC-098)


DEC-103 (Host-Device Signaling)
├─ Bidirectional IPC via shared memory
├─ Depends on: DEC-099 (queues)
└─ Builds on: DEC-101 (unified memory)


DEC-104 (Platform Specialization)
├─ #[target(...)] attributes
├─ Optimization hints
└─ Depends on: Build system (DEC-057)
```

---

## Next Steps for Implementation

### Compiler Changes Required

1. **Parser:** Recognize `gpu fn` syntax (similar to existing `io fn`)
2. **Type Checker:** Add `@gpu` context; prevent CPU↔GPU boundary violations
3. **HIR:** Desugar GPU memory allocations to device-specific calls
4. **MIR:** Analyze synchronization barriers; detect data races
5. **Code Gen:** Platform-specific lowering (CUDA → NVPTX, Metal → MSL, etc.)

### Standard Library Additions

- `std.gpu.device::GpuDevice`, `GpuCapability`
- `std.gpu.queue::LaunchQueue`
- `std.gpu.memory::GlobalMemory`, `UnifiedMemory`, `SharedMemory`
- `std.gpu.sync::Barrier`, `DeviceBarrier`
- `std.gpu.signal::HostDeviceChannel`, `HostSignalListener`
- `std.gpu.builtin::threadIdx()`, `blockIdx()`, etc.

### Documentation & Examples

- [ ] Quickstart guides (vector add, convolution, histogram)
- [ ] Performance tuning guide
- [ ] Platform-specific optimization tips
- [ ] Best practices for LLM code generation
- [ ] Debugging GPU kernels

---

## Cross-References

| Component | DEC | Document |
|-----------|-----|----------|
| GPU Kernel Declaration | DEC-098 | [26.md](26.md) |
| Device Selection | DEC-099 | [26.md](26.md) |
| Thread Coordinates | DEC-100 | [26.md](26.md) |
| Memory Tiers | DEC-101 | [26.md](26.md) |
| Synchronization | DEC-102 | [26.md](26.md) |
| Host-Device Signaling | DEC-103 | [26.md](26.md) |
| Platform Specialization | DEC-104 | [26.md](26.md) |
| **Strategic Overview** | — | [GPU_ACCELERATOR_DESIGN.md](GPU_ACCELERATOR_DESIGN.md) |
| **Practical Patterns** | — | [GPU_PROGRAMMING_QUICKSTART.md](GPU_PROGRAMMING_QUICKSTART.md) |
| **Integration Summary** | — | [GPU_INTEGRATION_SUMMARY.md](GPU_INTEGRATION_SUMMARY.md) |
