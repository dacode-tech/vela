# GPU & Accelerator Programming in Vela — Strategic Design

## Overview

Vela targets GPU and accelerator programming (CUDA, Metal, HIP, SYCL) with **explicit memory tiers, trait-based device capabilities, and unified IPC primitives** that leverage Apple Silicon's unified memory advantages while remaining portable to discrete GPUs.

**Key insight:** Apple Silicon's unified memory means host and device share address space at low latency. Vela should expose this without forcing discrete GPUs into the same model.

---

## Core Design Principles

1. **Kernel Execution is Explicit** — marked in function signature via effect annotation
2. **Memory Tiers Are Typed** — different memory regions (global, shared, local) are expressed through the type system
3. **Thread Coordination Is Visible** — thread IDs, block IDs, synchronization are explicit in code
4. **Host-Device Communication Is Structured** — launch queues, events, signals use trait-based design
5. **LLM-Friendly** — no implicit GPU launch, no magic thread scheduling, costs are visible

---

## Design Decisions (to be captured in DECs)

### DEC-098: GPU Kernel Declaration & Effect Annotation

**Effect Annotation Extended:**

```vela
// Existing effect annotations (DEC-011)
io fn save_file(data: &[u8], path: string) -> Result<()>
alloc fn allocate(arena: &Arena, size: u64) -> &[u8]
async fn fetch(url: string) -> Result<Response>
blocking fn read_stdin() -> Result<string>

// NEW: GPU kernel effect annotation
gpu fn blur_kernel(data: &[u8], output: &mut [u8], kernel_size: u32) {
    // Runs on GPU
}

// Platform-specific variants (compile-time selection)
metal fn foo_kernel(...) { ... }        // Apple/iOS only
cuda fn bar_kernel(...) { ... }         // NVIDIA only
cl fn baz_kernel(...) { ... }           // OpenCL compatible
```

**Semantics:**
- `gpu` functions are unreachable from CPU; compiler errors on direct CPU calls
- Must be called via **launch queue** (see DEC-099)
- Access to thread/block IDs implicit in environment (see DEC-100)
- No `alloc` effect inside `gpu` functions (arena doesn't exist on device)
- Return type must be `()` (void) or passed through output parameters

---

### DEC-099: GPU Launch Queues & Device Selection

**Device & Queue Types:**

```vela
// Device representation — traits encode capabilities
pub struct GpuDevice {
    name: string            // "Apple M4 GPU" / "NVIDIA RTX 4090"
    capability: GpuCapability  // Trait object
}

pub struct LaunchQueue {
    device: &GpuDevice
    // Internal: command buffer, event tracking, etc.
}

// Capability trait — polymorphic device selection
pub trait GpuCapability {
    fn max_threads_per_block(self: &Self) -> u32
    fn shared_memory_size(self: &Self) -> u64
    fn max_blocks(self: &Self) -> u32
    fn memory_model(self: &Self) -> MemoryModel  // See DEC-101
}

// Platform-specific implementations
pub struct MetalCapability { ... }
pub struct CudaCapability { ... }
pub struct ClCapability { ... }

impl GpuCapability for MetalCapability { ... }
impl GpuCapability for CudaCapability { ... }
impl GpuCapability for ClCapability { ... }
```

**Queue Operations (host-side only):**

```vela
fn main() {
    // Select device (automatic on single-GPU systems)
    const device = GpuDevice.enumerate()?? .first()??
    const queue = device.create_queue()??
    defer queue.destroy()

    // Launch kernel with explicit grid/block dimensions
    const grid = GridSpec { blocks: 256, threads_per_block: 128 }
    queue.launch(&blur_kernel, &grid, &input_data, &mut output_data)??

    // Wait for completion (explicit synchronization)
    queue.wait()??

    // Access results (on unified memory, visible immediately; discrete GPU requires copy)
    print(output_data[0])
}
```

**Specialization:** Compiler generates platform-specific launch code based on target triple (e.g., `-target aarch64-apple-darwin` → Metal backend).

---

### DEC-100: Thread & Block Coordinates — Built-in Functions

Threads cannot be parameterized; instead use built-in coordinate functions inside `gpu` functions.

```vela
gpu fn blur_kernel(input: &[u8], output: &mut [u8], width: u32) {
    // Thread/block coordinates — only valid in gpu context
    const thread_id = threadIdx()      // Returns (x, y, z) triple
    const block_id = blockIdx()         // Returns (x, y, z) triple
    const thread_cnt = blockDim()       // Threads per block
    const block_cnt = gridDim()         // Grid size

    // Global thread ID computation (LLM-friendly pattern)
    const global_x = block_id.x * thread_cnt.x + thread_id.x
    const global_y = block_id.y * thread_cnt.y + thread_id.y

    if global_x >= width {
        return  // Out of bounds
    }

    // Compute and write result
    const idx = global_y * width + global_x
    output[idx] = compute_pixel(input, idx, width)
}
```

**Type Signature:**

```vela
pub struct Coord3D { x: u32, y: u32, z: u32 }

// Built-in functions — only valid in @gpu context
pub builtin fn threadIdx() -> Coord3D
pub builtin fn blockIdx() -> Coord3D
pub builtin fn blockDim() -> Coord3D
pub builtin fn gridDim() -> Coord3D
pub builtin fn warp_size() -> u32        // Platform-dependent (32 for CUDA, 32 for Apple M1+)
```

---

### DEC-101: Memory Tiers & Device Allocation

Memory in Vela GPU programs is explicitly typed by tier. Inspired by arena allocation, but hierarchical.

```vela
// Memory tier trait — encodes semantics + access rules
pub trait DeviceMemory {
    fn allocate(self: &Self, size: u64) -> Result<&[u8]>
    fn deallocate(self: &Self, ptr: &[u8]) -> Result<()>
    fn latency_nanoseconds(self: &Self) -> u64
    fn bandwidth_gbps(self: &Self) -> u32
}

// Concrete implementations
pub struct GlobalMemory { device: &GpuDevice }     // ~500 GB/s, high latency
pub struct SharedMemory { device: &GpuDevice }     // ~5+ TB/s, low latency, limited size
pub struct LocalMemory { device: &GpuDevice }      // Registers, zero latency

// Usage pattern (host side)
fn compute() {
    const device = GpuDevice.default()??
    var global_mem = GlobalMemory { device: &device }
    var shared_mem = SharedMemory { device: &device }

    const input = global_mem.allocate(1024 * 1024)??
    defer global_mem.deallocate(input)??

    // Launch with explicit memory tier awareness
    queue.launch(&process, &grid, &input, &global_mem, &shared_mem)??
}

// Device-side code
gpu fn process(
    input: &[u8],
    global_mem: &GlobalMemory,
    shared_mem: &SharedMemory,
) {
    // Allocation hints are advisory — compiler optimizes
    var tile: [256]u8 = undefined
    // (tile lives in fast local storage; compiler decides registers vs. shared)

    // Explicit shared memory allocation (if device supports it)
    const shared_buffer = shared_mem.allocate(256)?? // May fail if < 256B available
    ...
}
```

**Special Case: Apple Silicon Unified Memory**

On Metal (Apple Silicon), all memory is logically unified. Vela's model adapts:

```vela
pub struct UnifiedMemory {
    // Metadata only — no actual allocation/deallocation code generated
    // Compiler treats as CPU->GPU with zero-copy semantics
}

// Usage is identical but codegen differs
const unified = UnifiedMemory { device: &m4_gpu }
const buffer = unified.allocate(4096)??
// On Metal: returns CPU-allocated buffer; GPU accesses directly
// On CUDA: GPU allocates in device memory; requires cudaMemcpy for host access
```

---

### DEC-102: Synchronization & Thread Barriers

GPU kernels support explicit synchronization via barrier trait.

```vela
pub trait Barrier {
    // Block-level barrier — every thread must reach before continuing
    fn sync_block(self: &Self) -> Result<()>

    // Warp-level barrier (GPU-specific, may not be available)
    fn sync_warp(self: &Self) -> Result<()>

    // Atomic operations
    fn atomic_add(self: &Self, addr: &mut i32, value: i32) -> Result<i32>
    fn atomic_cas(self: &Self, addr: &mut i32, expected: i32, new: i32) -> Result<bool>
}

pub struct DeviceBarrier { device: &GpuDevice }

impl Barrier for DeviceBarrier {
    // Compiler generates platform-specific sync code
    // Metal: threadgroup_barrier(mem_flags::mem_device)
    // CUDA: __syncthreads()
    // OpenCL: barrier(CLK_GLOBAL_MEM_FENCE)
}
```

**Usage (tile-based convolution example):**

```vela
gpu fn convolution_kernel(
    input: &[u8],
    output: &mut [u8],
    width: u32,
    kernel_size: u32,
) {
    const barrier = DeviceBarrier { ... }
    const block_id = blockIdx()
    const thread_id = threadIdx()

    // Load input tile into shared memory
    var tile: [32][32]u8 = undefined

    const tile_x = block_id.x * 32 + thread_id.x
    const tile_y = block_id.y * 32 + thread_id.y

    if tile_x < width {
        tile[thread_id.y][thread_id.x] = input[tile_y * width + tile_x]
    }

    // Synchronize all threads — ensure tile is loaded
    barrier.sync_block()??

    // Now compute convolution (all threads see shared tile data)
    const result = apply_kernel(&tile, thread_id.x, thread_id.y, kernel_size)
    if tile_x < width {
        output[tile_y * width + tile_x] = result
    }
}
```

---

### DEC-103: Host-Device Communication & Signaling

For host-to-accelerator IPC (virtual syscalls, progress polling).

```vela
pub trait HostDeviceSignal {
    // Device → Host: notify (completion, error, progress)
    fn signal_host(self: &Self, event_id: u32, data: u64) -> Result<()>

    // Host → Device: notify (task ready, new input)
    fn signal_device(self: &Self, event_id: u32, data: u64) -> Result<()>

    // Return values from kernel (alternative to writing to output buffer)
    fn return_value(self: &Self, value: u64) -> Result<()>
}

pub struct HostDeviceChannel {
    queue: &LaunchQueue
}

impl HostDeviceSignal for HostDeviceChannel {
    // Compiler generates IPC mechanism based on platform
    // Metal: device -> host via shared atomic counter + callback
    // CUDA: GPU -> CPU via host callback / CUDA events
    // Bare-metal GPU: memory-mapped I/O, interrupts, or polling
}
```

**Example: GPU Offloads Work, Periodically Reports Progress**

```vela
gpu fn long_computation(
    input: &[u8],
    output: &mut [u8],
    signal: &HostDeviceChannel,
) {
    const thread_id = threadIdx().x
    const block_id = blockIdx().x

    for chunk in 0..NUM_CHUNKS {
        // Compute chunk
        output[block_id * CHUNK_SIZE + chunk] = process(input, chunk)

        // Every 1000 iterations, signal host with progress
        if chunk % 1000 == 0 && thread_id == 0 {
            signal.signal_host(PROGRESS_EVENT, u64(chunk))??
        }
    }

    // Notify host: done
    signal.signal_host(DONE_EVENT, 1)??
}

// Host side
io fn main() {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??
    const channel = HostDeviceChannel { queue: &queue }

    queue.launch(&long_computation, &grid, &input, &mut output, &channel)??

    // Wait with progress callback
    loop {
        const done = queue.poll_event()?? 
        if done {
            print("GPU computation complete")
            break
        }
        print("GPU progress: still working...")
        // Sleep, do other work, etc.
    }
}
```

---

### DEC-104: Platform-Specific Compilation & Hints

Fine-grained control over which platform each kernel targets, and optimization hints.

```vela
// Specialize by platform (compile-time selection)
#[target(metal)]
gpu fn blur_metal(...) { ... }

#[target(cuda)]
gpu fn blur_cuda(...) { ... }

// Fallback — compiles on all platforms
gpu fn blur_generic(...) { ... }

// Optimization hints (advisory, not semantic)
@hint(inline)       // Request inlining
@hint(unroll=4)     // Loop unrolling factor
@hint(fast_math)    // Relax floating-point strictness
@hint(warp_size=32) // Assume warp size (platform hint)
gpu fn optimized_kernel(...) { ... }
```

---

## Memory Management Patterns

### Pattern 1: Unified Memory (Apple Silicon)

**Advantage:** No explicit copy, cache-coherent, single address space.

```vela
fn blur_image() {
    const device = GpuDevice.default()??
    var unified = UnifiedMemory { device: &device }

    const image = unified.allocate(WIDTH * HEIGHT)??
    defer unified.deallocate(image)??

    // Load image into shared buffer
    io_load_into(&image)??

    // GPU processes in-place
    queue.launch(&blur_kernel, ..., &image)??

    // Results immediately visible to CPU
    io_save_from(&image)??
}
```

### Pattern 2: Discrete GPU with Explicit Transfer

**Advantage:** Portable, explicit data movement cost.

```vela
fn blur_image_discrete() {
    const device = GpuDevice.default()??
    var device_mem = GlobalMemory { device: &device }
    var cpu_mem = HostMemory { }  // CPU-side accessible

    // Copy in
    const gpu_data = device_mem.allocate(size)??
    defer device_mem.deallocate(gpu_data)??
    device_mem.copy_from_host(&gpu_data, cpu_mem.data())??

    // GPU processes
    queue.launch(&blur_kernel, ..., &gpu_data)??

    // Copy out
    device_mem.copy_to_host(&gpu_data, cpu_mem.data_mut())??

    // Process results on CPU
    process_results(cpu_mem.data())
}
```

### Pattern 3: Persistent GPU State (Frame Buffer)

```vela
struct GpuFrameBuffer {
    device: &GpuDevice
    texture: &GpuTexture          // GPU-resident
    memory: &GlobalMemory
}

impl GpuFrameBuffer {
    pub fn render(self: &mut GpuFrameBuffer, scene: &Scene) -> Result<()> {
        self.memory.queue.launch(&render_kernel, ..., self.texture, scene)??
        self.memory.queue.wait()??
        Ok(())
    }

    pub fn read_back(self: &GpuFrameBuffer) -> Result<&[u8]> {
        // Transfer texture to host-accessible buffer
        self.memory.copy_to_host(...)??
    }
}
```

---

## LLM Code Generation Examples

### Simple Vector Add

```vela
gpu fn vector_add(
    a: &[f32],
    b: &[f32],
    result: &mut [f32],
) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < a.len() {
        result[idx] = a[idx] + b[idx]
    }
}

fn main() {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??

    const a = [1.0, 2.0, 3.0, 4.0]
    const b = [5.0, 6.0, 7.0, 8.0]
    var result: [4]f32 = undefined

    const grid = GridSpec { blocks: 1, threads_per_block: 256 }
    queue.launch(&vector_add, &grid, &a, &b, &mut result)??
    queue.wait()??

    print("Result: {result}")
}
```

### Histogram with Atomic Operations

```vela
gpu fn histogram_kernel(
    input: &[u8],
    histogram: &mut [256]u32,
    barrier: &DeviceBarrier,
) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x

    if idx < input.len() {
        const bin = u32(input[idx])
        barrier.atomic_add(&mut histogram[bin], 1)??
    }
}
```

---

## Compiler Implementation Notes

1. **IR Generation:** Kernels lower to platform-specific LLVM IR or intermediate representation
   - CUDA: LLVM NVPTX target
   - Metal: LLVM IR → Metal Shading Language (via intermediate pass)
   - OpenCL: LLVM IR → SPIR-V
   - Bare-metal: Custom lowering with memory-mapped I/O

2. **Device Selection:** Traits enable polymorphic device dispatch at runtime; compiler can specialize for known targets

3. **Memory Layout:** Shared memory and local allocation sizes are known at compile time; can be embedded as kernel metadata

4. **Optimization:** Escape analysis can prove some `GlobalMemory` allocations are actually block-local or thread-local

---

## Questions for Design Review

1. **Unified Memory Semantics:** Should Apple Silicon expose atomic coherency guarantees differently than discrete GPUs?
2. **Error Handling:** Can `??` operator work inside GPU kernels, or should errors be signaled differently?
3. **Closures in Kernels:** Should GPU kernels support closures, or stay pure functions only?
4. **Vectorization:** Should SIMD/vector types be explicit, or handled transparently by the compiler?
5. **Debugging:** How should breakpoints/debugging work inside GPU kernels?

---

## Related Existing DECs

- **DEC-011** (Effect Annotations) — foundation for `gpu` effect
- **DEC-049** (Allocator Architecture) — arena model inspiration
- **DEC-050** (Cross-Compilation Model) — how GPU targets fit
- **DEC-052** (Runtime Profiles) — GPU variants (e.g., "Metal", "CUDA")
