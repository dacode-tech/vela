# GPU Programming in Vela — Quickstart & Patterns

A practical reference for developers and LLM code generation using Vela's GPU capabilities.

---

## Quick Reference

| Concept | Vela Construct | Notes |
|---------|---|---|
| **Mark GPU code** | `gpu fn kernel_name(...)` | Effect annotation (extends DEC-011) |
| **Select device** | `GpuDevice.default()??` or `.enumerate()??` | Returns trait object with capabilities |
| **Launch work** | `queue.launch(&kernel, &grid, args)??` | Async; non-blocking |
| **Wait for result** | `queue.wait()??` | Blocks until GPU work completes |
| **Thread ID** | `threadIdx()` | Returns `Coord3D { x, y, z }` |
| **Block ID** | `blockIdx()` | Returns `Coord3D { x, y, z }` |
| **Memory (unified)** | `UnifiedMemory { device }` | Apple Silicon: zero-copy, cache-coherent |
| **Memory (discrete)** | `GlobalMemory { device }` | NVIDIA/AMD: explicit copy required |
| **Shared memory** | `var tile: [32][32]u8 = undefined` | Fast, block-local; use `Barrier.sync_block()` |
| **Synchronize** | `barrier.sync_block()??` | All threads in block reach before proceeding |
| **Atomic ops** | `barrier.atomic_add(&mut var, value)??` | Thread-safe increment/CAS |
| **Platform variant** | `#[target(metal)] gpu fn ...` | Compile-time selection per GPU |
| **Hint compiler** | `@hint(unroll=8) gpu fn ...` | Advisory; doesn't change semantics |

---

## Pattern 1: Simple Vector Operation (LLM-Friendly)

**Use case:** Element-wise operation on GPU arrays; portable across platforms.

```vela
// Device kernel
gpu fn vector_add(
    a: &[f32],
    b: &[f32],
    result: &mut [f32],
) {
    // Compute global thread ID (standard pattern)
    const global_id = blockIdx().x * blockDim().x + threadIdx().x

    // Bounds check
    if global_id >= a.len() {
        return
    }

    // Compute and store result
    result[global_id] = a[global_id] + b[global_id]
}

// Host code
fn add_vectors(a: &[f32], b: &[f32]) -> Result<Vec<f32>> {
    const device = GpuDevice.default()??
    var gpu_mem = GlobalMemory { device: &device }

    // Allocate GPU memory
    const result = gpu_mem.allocate(a.len() * sizeof(f32))??
    defer gpu_mem.deallocate(&result)??

    // Create launch queue
    const queue = device.create_queue()??

    // Configure grid (256 threads per block, ~1024/256 = 4 blocks for 1024 elements)
    const threads_per_block = 256u32
    const num_blocks = (a.len() + threads_per_block - 1) / threads_per_block
    const grid = GridSpec {
        blocks: num_blocks,
        threads_per_block: threads_per_block,
    }

    // Launch kernel
    queue.launch(&vector_add, &grid, a, b, &result)??

    // Wait for completion
    queue.wait()??

    // Copy results back to host (if discrete GPU) or read directly (if unified)
    // (Simplified; actual implementation would handle unified vs. discrete)
    let result_doc = gpu_mem.copy_to_host(&result)??

    Ok(result_doc)
}
```

---

## Pattern 2: Tile-Based Computation with Shared Memory

**Use case:** Blocked algorithms (convolution, stencil); leverages high-bandwidth shared memory.

```vela
gpu fn convolution_2d(
    input: &[u8],      // Flat array, row-major
    output: &mut [u8],
    width: u32,
    height: u32,
) {
    const TILE_SIZE = 32u32  // 32x32 tiles

    // Thread coordinates within block
    const tx = threadIdx().x
    const ty = threadIdx().y

    // Block coordinates in grid
    const bx = blockIdx().x * TILE_SIZE
    const by = blockIdx().y * TILE_SIZE

    // Global coordinates
    const gx = bx + tx
    const gy = by + ty

    // Shared memory tile (block-local, fast access)
    var tile: [TILE_SIZE][TILE_SIZE]u8 = undefined

    // Load tile from global memory (coalesced access pattern)
    if gx < width && gy < height {
        tile[ty][tx] = input[gy * width + gx]
    }

    // BARRIER: Ensure all threads have loaded their tile corners
    const barrier = DeviceBarrier { }
    barrier.sync_block()??

    // Apply convolution (uses cached tile data)
    if gx > 0 && gx < width - 1 && gy > 0 && gy < height - 1 {
        var sum: u32 = 0
        for dy in -1..=1 {
            for dx in -1..=1 {
                const ky = ty + u32(dy) as i32
                const kx = tx + u32(dx) as i32
                if ky >= 0 && ky < TILE_SIZE && kx >= 0 && kx < TILE_SIZE {
                    sum = sum + u32(tile[ky as u32][kx as u32])
                }
            }
        }
        output[gy * width + gx] = u8(sum / 9)
    }

    // BARRIER: Ensure all threads have written results
    barrier.sync_block()??
}

fn convolve_image(image: &[u8], width: u32, height: u32) -> Result<Vec<u8>> {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??

    // 2D grid for 2D kernel (future: 2D GridSpec support)
    const TILE = 32u32
    const blocks_x = (width + TILE - 1) / TILE
    const blocks_y = (height + TILE - 1) / TILE

    const grid = GridSpec {
        blocks: blocks_x * blocks_y,
        threads_per_block: TILE * TILE,
        shared_memory_bytes: TILE * TILE,  // Tile size
    }

    // Launch and wait
    const output = gpu_mem.allocate(image.len())??
    queue.launch(&convolution_2d, &grid, image, &output, width, height)??
    queue.wait()??

    gpu_mem.copy_to_host(&output)??
}
```

---

## Pattern 3: Reduction with Atomic Operations

**Use case:** Parallel reduction (sum, max, histogram); demonstrates synchronization and atomics.

```vela
gpu fn histogram_kernel(
    data: &[u8],
    histogram: &mut [256]u32,
) {
    const barrier = DeviceBarrier { }

    // Global thread ID
    const tid = threadIdx().x
    const bid = blockIdx().x
    const total = blockDim().x * gridDim().x
    const idx = bid * blockDim().x + tid

    // All threads process different parts of the input
    if idx < data.len() {
        const bin = u32(data[idx])
        const prev_count = barrier.atomic_add(&mut histogram[bin], 1)??
        // prev_count contains the old value before increment
    }

    // Synchronize (ensures updates are visible)
    barrier.sync_block()??
}

fn compute_histogram(data: &[u8], num_bins: u32) -> Result<Vec<u32>> {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??

    // Allocate histogram on GPU
    var gpu_mem = GlobalMemory { device: &device }
    const hist_data = gpu_mem.allocate(num_bins * sizeof(u32))??
    defer gpu_mem.deallocate(&hist_data)??

    // Zero-initialize on host (before transfer to GPU)
    var host_hist: [256]u32 = undefined
    for i in 0..256 {
        host_hist[i] = 0
    }

    // Copy to GPU
    gpu_mem.copy_from_host(&hist_data, &host_hist)??

    // Launch with 256 threads per block
    const grid = GridSpec { blocks: 64, threads_per_block: 256 }
    queue.launch(&histogram_kernel, &grid, data, &hist_data)??
    queue.wait()??

    // Copy results back
    gpu_mem.copy_to_host(&hist_data)??
}
```

---

## Pattern 4: Apple Silicon Unified Memory (Zero-Copy)

**Use case:** Leverage cache coherency and shared address space; no explicit transfers.

```vela
fn process_with_unified_memory(input: &[f32]) -> Result<Vec<f32>> {
    const device = GpuDevice.default()??

    // Create unified memory arena (Metal/Apple Silicon)
    var unified = UnifiedMemory { device: &device }

    // Single allocation — visible to both CPU and GPU
    const input_gpu = unified.allocate(input.len() * sizeof(f32))??
    defer unified.deallocate(&input_gpu)??

    // Copy data (single operation, no device synchronization)
    io_copy_into(&input_gpu, input)??

    // Launch computation (GPU sees current data immediately)
    const queue = device.create_queue()??
    const grid = GridSpec { blocks: 256, threads_per_block: 128 }
    queue.launch(&some_kernel, &grid, &input_gpu)??

    // Synchronize
    queue.wait()??

    // Results visible immediately (no copy back needed)
    return Ok(unified.as_vec(&input_gpu)??))
}

gpu fn some_kernel(data: &mut [f32]) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < data.len() {
        data[idx] = data[idx] * 2.0  // In-place modification
    }
}
```

---

## Pattern 5: Platform-Specific Optimization

**Use case:** Different strategies for NVIDIA vs. Apple; compile-time selection.

```vela
// NVIDIA: 32-thread warp size, high shared memory
#[target(cuda)]
@hint(unroll=8)
@hint(warp_size=32)
gpu fn optimized_for_cuda(
    input: &[f32],
    output: &mut [f32],
) {
    // Detailed unrolling and register usage hints for NVIDIA
    const warp_id = threadIdx().x / warp_size()
    const lane = threadIdx().x % warp_size()
    // CUDA-specific optimizations...
}

// Apple Metal: TBD warp size, different memory hierarchy
#[target(metal)]
@hint(shared_memory=32)
gpu fn optimized_for_metal(
    input: &[f32],
    output: &mut [f32],
) {
    // Metal-specific tile sizes and memory patterns
    var tile: [16][16]f32 = undefined  // Smaller tile for Metal memory limits
    // Metal-specific optimizations...
}

// Portable fallback — compiles everywhere
#[target(all)]
gpu fn portable_implementation(
    input: &[f32],
    output: &mut [f32],
) {
    // Conservative, works on all platforms
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < input.len() {
        output[idx] = input[idx] * 2.0
    }
}
```

---

## Pattern 6: Bidirectional Host↔Device Signaling

**Use case:** Long-running computations with progress updates or virtual syscalls.

```vela
gpu fn computation_with_progress(
    data: &[u8],
    output: &mut [u8],
    signal: &HostDeviceChannel,
) {
    const tid = threadIdx().x
    const bid = blockIdx().x
    const idx = bid * blockDim().x + tid

    // Process data
    for i in 0..1000000 {
        output[idx] = expensive_compute(data, i)

        // Report progress every 100K iterations (thread 0 only to avoid contention)
        if i % 100000 == 0 && tid == 0 && bid == 0 {
            signal.signal_host(PROGRESS_EVENT, u64(i))??
        }
    }

    // Final completion signal
    if tid == 0 && bid == 0 {
        signal.signal_host(DONE_EVENT, 1)??
    }
}

io fn main() -> Result<()> {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??

    var event_buffer: [256]u64 = undefined
    const channel = HostDeviceChannel {
        queue: &queue,
        event_buffer: &mut event_buffer,
    }
    const listener = HostSignalListener { channel: &channel }

    // Launch long-running kernel
    const grid = GridSpec { blocks: 256, threads_per_block: 128 }
    queue.launch(&computation_with_progress, &grid, &input, &mut output, &channel)??

    // Monitor progress
    loop {
        const events = listener.poll_events()??

        for (event_id, data) in events {
            if event_id == PROGRESS_EVENT {
                print("GPU progress: {data} / 1000000")
            } else if event_id == DONE_EVENT {
                print("✓ GPU computation complete")
                queue.wait()??
                return Ok(())
            }
        }

        // Avoid busy-waiting
        thread.sleep_millis(50)
    }
}
```

---

## Common Patterns Summary

| Pattern | Use Case | Key Points |
|---------|----------|---|
| **Vector operation** | Element-wise: add, multiply, filter | Global ID = `blockIdx().x * blockDim().x + threadIdx().x` |
| **Tiled computation** | Convolution, stencil, matrix ops | Use shared memory + barriers |
| **Reduction** | Sum, max, histogram, count | Use atomic operations + synchronization |
| **Unified memory (Apple)** | Zero-copy, cache-coherent | No explicit transfers; single address space |
| **Platform variants** | Optimize for specific GPU | `#[target(...)]` + hints |
| **Progress reporting** | Long GPU jobs | Host-device channels + non-blocking polls |

---

## Compiler Specialization & Code Generation

### From Vela Source to Native Code

```
Vela GPU Source
    ↓
Type Checker: Verify @gpu context, effect annotations
    ↓
HIR: Desugar, resolve memory tiers
    ↓
MIR: Control flow analysis, synchronization verification
    ↓
Platform Selection: Pick implementation based on -target and #[target(...)]
    ↓
LLVM IR Generation:
  - NVIDIA CUDA: LLVM NVPTX target, __syncthreads() intrinsics
  - Metal: LLVM → MSL (Metal Shading Language)
  - OpenCL: LLVM → SPIR-V
  - Bare-metal GPU: Custom lowering
    ↓
LLVM Backend: Optimization, native code generation
    ↓
Native GPU Kernel
```

### Compiler Hints Mapping

| Vela Hint | LLVM Equivalent | Effect |
|-----------|---|---|
| `@hint(inline)` | `#[inline]` | Request function inlining |
| `@hint(unroll=N)` | Loop unroll metadata | Unroll by factor N |
| `@hint(fast_math)` | Relaxed FP semantics | Skip NaN/Inf checks |
| `@hint(register_limit=N)` | Register budget | Request ≤ N registers/thread |
| `@hint(warp_size=32)` | Target hint | Optimize for 32-thread warp |

---

## Error Handling in GPU Context

### Can I use `??` inside gpu functions?

**Current design:** GPU kernels return `void` (or results via output parameters). The `??` operator can propagate errors to `HostDeviceSignal` instead of the caller.

```vela
gpu fn error_handling_kernel(
    input: &[u8],
    output: &mut [u8],
    signal: &HostDeviceChannel,
) {
    const value = parse_value(input) ?? {
        signal.signal_host(ERROR_EVENT, 1)??
        return
    }
    // Use value...
}
```

**or:** Errors are returned as status codes via output parameters:

```vela
gpu fn kernel_with_status(
    input: &[u8],
    output: &mut [u8],
    status: &mut u8,  // 0 = success, non-zero = error code
) {
    *status = if is_valid(input) { 0 } else { 1 }
}
```

---

## Testing GPU Code

Vela's test blocks (DEC-006) work with GPU kernels:

```vela
gpu fn my_kernel(input: &[u8], output: &mut [u8]) {
    const idx = blockIdx().x * blockDim().x + threadIdx().x
    if idx < input.len() {
        output[idx] = input[idx] + 1
    }
}

test "my_kernel produces correct output" {
    const device = GpuDevice.default()??
    const queue = device.create_queue()??

    const input = [1u8, 2, 3, 4]
    var output: [4]u8 = undefined

    const grid = GridSpec { blocks: 1, threads_per_block: 4 }
    queue.launch(&my_kernel, &grid, &input, &mut output)??
    queue.wait()??

    assert_eq(output[0], 2)
    assert_eq(output[1], 3)
    assert_eq(output[2], 4)
    assert_eq(output[3], 5)
}
```

**Note:** Tests run on host (CPU); GPU execution is hardware-validated. For GPU-only testing, compile with `-target nvptx64` to run on GPU simulator (if available).

---

## Performance Considerations

### Memory Hierarchy on Different Platforms

| Memory Tier | NVIDIA A100 | Apple M4 | Bandwidth | Latency |
|---|---|---|---|---|
| **Registers** | 256 KB/thread | N/A | ∞ | 0 |
| **Shared** | 96 KB/block | Implicit | 5+ TB/s | 2–30 cycles |
| **Global** | Video RAM | Unified | 500 GB/s | 200–400 cycles |
| **Host RAM** | PCIe 4.0 | Unified | 32 GB/s | Same as global |

### Optimization Tips

1. **Coalesce memory access:** Sequential threads should access sequential memory
2. **Use shared memory:** Move data from global to shared for repeated access
3. **Minimize synchronization:** Barriers are expensive; use sparingly
4. **Avoid branch divergence:** Keep branches similar across warp/wave
5. **Apple Silicon advantage:** Unified memory eliminates copy bottleneck

---

## References

- **[DEC-098](26.md)** — GPU Kernel Declaration & Effect Annotation
- **[DEC-099](26.md)** — GPU Launch Queues & Device Selection
- **[DEC-100](26.md)** — Thread & Block Coordinates
- **[DEC-101](26.md)** — Memory Tiers & Device Allocation
- **[DEC-102](26.md)** — Synchronization & Thread Barriers
- **[DEC-103](26.md)** — Host-Device Communication & Signaling
- **[DEC-104](26.md)** — Platform-Specific Compilation & Hints
- **[gpu-accelerator-design.md](GPU_ACCELERATOR_DESIGN.md)** — Strategic overview
