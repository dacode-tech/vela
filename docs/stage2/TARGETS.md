# Stage 2 — Target Platforms, Runtime Profiles, and Allocators

---

## 1. Target Platform Matrix

The stage2 compiler is a **single binary** that cross-compiles to all targets.
Compiler host is strictly 64-bit (per Go stage0 constraint).

### Host Platforms (Compiler Runs Here)

| OS | Architecture | Notes |
|----|-------------|-------|
| Linux | x86-64, aarch64 | Primary development |
| macOS | x86-64, aarch64 (Apple Silicon) | Primary development |
| Windows | x86-64 | Via MSYS2/MinGW or WSL |

### Target Platforms (Compiler Emits Code For)

#### 64-bit Targets

| Target Triple | Architecture | Runtime Profile | Notes |
|--------------|-------------|-----------------|-------|
| `x86_64-linux-gnu` | x86-64 | OS | Primary |
| `x86_64-linux-musl` | x86-64 | OS | Static linking |
| `aarch64-linux-gnu` | AArch64 | OS | ARM servers, RPi 4+ |
| `aarch64-linux-musl` | AArch64 | OS | Static ARM |
| `x86_64-apple-darwin` | x86-64 | OS | macOS Intel |
| `aarch64-apple-darwin` | AArch64 | OS | macOS Apple Silicon |
| `x86_64-windows-msvc` | x86-64 | OS | Windows |
| `riscv64-linux-gnu` | RISC-V 64 | OS | RISC-V boards |

#### 32-bit Targets

| Target Triple | Architecture | Runtime Profile | Notes |
|--------------|-------------|-----------------|-------|
| `arm-linux-gnueabihf` | ARM Cortex-A | OS | RPi 2/3 (32-bit mode) |
| `armv7-none-eabihf` | ARM Cortex-M4/M7 | Bare-metal | STM32F4, STM32H7 |
| `armv6m-none-eabi` | ARM Cortex-M0/M0+ | Bare-metal | STM32L0, nRF51 |
| `riscv32-none-elf` | RISC-V 32 | Bare-metal | ESP32-C3 |
| `wasm32-unknown-unknown` | WASM | WASM | Browser/WASI |
| `wasm32-wasi` | WASM + WASI | WASM | Server-side WASM |
| `xtensa-none-elf` | Xtensa | Bare-metal | ESP32 (if LLVM adds) |

#### 16-bit Targets

| Target Triple | Architecture | Runtime Profile | Notes |
|--------------|-------------|-----------------|-------|
| `msp430-none-elf` | MSP430 | Bare-metal (minimal) | Ultra-low power |

#### 8-bit Targets

| Target Triple | Architecture | Runtime Profile | Notes |
|--------------|-------------|-----------------|-------|
| `avr-none-elf` | AVR | Bare-metal (minimal) | Arduino, ATmega |

#### Future Targets (Generic Planning)

New 8/16-bit targets can be added when LLVM gains support. The tier system
below ensures the runtime and stdlib scale correctly regardless of word size.

---

## 2. Target Tier System

Not all targets receive equal support. Tiers define testing and guarantees.

| Tier | Guarantee | Testing | Example Targets |
|------|-----------|---------|-----------------|
| **Tier 1** | "It works" — CI-tested, release binaries | Full test suite on real/emulated hardware | x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin, wasm32-wasi |
| **Tier 2** | "It compiles" — CI cross-compiles, basic tests | Compilation + smoke tests | armv7-none-eabihf, riscv64-linux, riscv32-none-elf, wasm32-unknown |
| **Tier 3** | "It might work" — best-effort | Manual testing only | avr-none-elf, msp430-none-elf, xtensa-none-elf |

### Tier Promotion Path

A target advances tiers when:
1. CI infrastructure exists for that platform (QEMU/hardware)
2. Test suite passes at the required level
3. A maintainer volunteers for ongoing support

---

## 3. Runtime Profiles (DEC-052, DEC-122–125)

Each target selects a runtime profile that determines available features.

### Profile: OS (Full-Featured)

**Targets:** Linux, macOS, Windows, OS-hosted RISC-V  
**Capabilities:** Full stdlib, threading, async, IPC, networking, file I/O  
**Allocator:** VelaAlloc (arena → mmap/sbrk) or system malloc  

```
Boot: OS loader → _start → libc init → vela runtime init → main()
Stack: OS-managed, configurable size, guard pages
Heap: Arena backed by mmap(MAP_ANONYMOUS)
TLS: pthread_key / FS/GS register / TPIDR_EL0
Threads: OS threads (pthread / Windows threads)
Async: epoll/kqueue/io_uring → executor → task queue
Signals: Handler installation, async-signal-safe cleanup
Shutdown: defer stack → arena destroy → process exit
```

### Profile: Bare-Metal (No OS)

**Targets:** ARM Cortex-M, RISC-V bare-metal, custom SoCs  
**Capabilities:** Tier 0 stdlib, static tasks, interrupts, hardware access  
**Allocator:** Static pool (compile-time sized) or bump arena from RAM region  

```
Boot: Reset vector → stack init → .bss zero → .data copy → runtime init → main()
Stack: Fixed size, linker-placed (with MPU guard if available)
Heap: Static arena from RAM region (no dynamic growth)
TLS: Not available (single-core) or core-local storage (multi-core)
Threads: Not available — use interrupt-driven tasks or cooperative scheduling
Async: Interrupt-driven waker bitmap → static task queue
Interrupts: Vector table with registered handlers (DEC-047)
No exit: main() runs forever or enters low-power sleep
```

### Profile: RTOS

**Targets:** ARM Cortex-M/A with FreeRTOS, Zephyr, NuttX, etc.  
**Capabilities:** Tier 0 stdlib + RTOS threading/sync wrappers  
**Allocator:** RTOS-provided or static arena  

```
Boot: RTOS bootstrap → task creation → vela main task starts
Stack: RTOS-managed per task (fixed at creation)
Heap: Arena per task, backed by RTOS memory pool
TLS: RTOS task-local storage API
Threads: RTOS tasks (preemptive scheduling)
Async: Map to RTOS timers/events or use vela async with RTOS executor
Sync: Wrapper around RTOS mutex/semaphore/queue
```

### Profile: WASM

**Targets:** wasm32-unknown-unknown, wasm32-wasi  
**Capabilities:** Tier 0 stdlib + host-provided I/O  
**Allocator:** Bump arena over WASM linear memory (`memory.grow`)  

```
Boot: _start → arena init (from linear memory) → main()
Stack: WASM shadow stack (compiler-managed)
Heap: Arena from linear memory, grows via memory.grow
TLS: Not available (single-threaded) or SharedArrayBuffer (with threads)
Threads: Not available (standard) or Web Workers (with shared memory)
Async: Event loop executor (browser) or WASI poll_oneoff
No signals: WASM traps instead of signals
I/O: Host-imported functions (WASI or custom)
```

### Profile: Minimal (8/16-bit)

**Targets:** AVR, MSP430  
**Capabilities:** Tier 0 core only (no allocator, no formatting, no strings)  
**Allocator:** None or fixed static buffers  

```
Boot: Reset vector → stack pointer init → .bss → main()
Stack: Hardware stack, very small (256 bytes–4 KB)
Heap: None (all data statically allocated)
Types: i8, i16 native; i32 emulated; i64 not available or very expensive
Strings: Byte arrays only (no UTF-8 processing)
No floating point: f32/f64 not available or software-emulated
No async: Interrupt handlers only
```

### Feature Availability by Profile

| Feature | OS | Bare-Metal | RTOS | WASM | Minimal |
|---------|:--:|:----------:|:----:|:----:|:-------:|
| i8/i16/i32 | ✅ | ✅ | ✅ | ✅ | ✅ |
| i64 | ✅ | ✅ | ✅ | ✅ | ⚠️ emulated |
| f32/f64 | ✅ | ✅ | ✅ | ✅ | ❌ or ⚠️ |
| Arena allocator | ✅ | ✅ static | ✅ | ✅ | ❌ |
| String (UTF-8) | ✅ | ✅ | ✅ | ✅ | ❌ |
| Formatting | ✅ | ✅ limited | ✅ limited | ✅ | ❌ |
| Collections | ✅ | ✅ static | ✅ | ✅ | ❌ |
| File I/O | ✅ | ❌ | ❌ | ✅ WASI | ❌ |
| Networking | ✅ | ❌ | ❌ | ✅ host | ❌ |
| Threads | ✅ | ❌ | ✅ RTOS | ⚠️ workers | ❌ |
| Async/Await | ✅ | ✅ interrupt | ✅ RTOS | ✅ event loop | ❌ |
| Channels | ✅ | ✅ static | ✅ | ✅ | ❌ |
| Mutex/Sync | ✅ | ✅ IRQ-based | ✅ RTOS | ⚠️ | ❌ IRQ-disable |
| IPC | ✅ | ❌ | ❌ | ❌ | ❌ |
| FFI | ✅ | ✅ | ✅ | ✅ host | ✅ limited |
| Inline Asm | ✅ | ✅ | ✅ | ❌ | ✅ |
| MMIO/Bitfields | ❌ | ✅ | ✅ | ❌ | ✅ |
| Interrupts | ❌ | ✅ | ✅ | ❌ | ✅ |
| Seccomp sandbox | ✅ Linux | ❌ | ❌ | ❌ | ❌ |
| Secret<T> | ✅ | ✅ | ✅ | ⚠️ | ❌ |
| Test blocks | ✅ | ✅ | ✅ | ✅ | ✅ |

---

## 4. Allocator Architecture (DEC-049)

### Four-Layer Allocation Model

```
Layer 3: User Code        arena.alloc(T)       — typed, safe, fast (O(1) bump)
              │
Layer 2: Arena Impl       Arena manages chunks  — requests chunks from Layer 1
              │
Layer 1: System Allocator VelaAlloc / mimalloc  — manages memory regions
              │
Layer 0: OS / Platform    mmap / sbrk / static  — raw memory from hardware
```

### Layer 0: Platform Memory Source

| Platform | Memory Source | Growth | Notes |
|----------|-------------|--------|-------|
| Linux/macOS | `mmap(MAP_ANONYMOUS)` | Dynamic (on demand) | 64KB–2MB chunks |
| Windows | `VirtualAlloc` | Dynamic | 64KB granularity |
| Bare-metal (MMU) | Memory map regions | Static (linker script) | Known at compile time |
| Bare-metal (no MMU) | RAM address range | Static | Fixed pool |
| RTOS | RTOS heap or RAM regions | Static or limited | Per-task pools |
| WASM | `memory.grow()` | Grows by pages (64KB) | Linear memory |
| AVR/MSP430 | SRAM | Static | 256 bytes–64 KB |

### Layer 1: System Allocator Variants

```
stdlib/mem/allocator.vl — trait definition:

pub trait Allocator {
    alloc fn allocate(self: &mut Self, size: u64, align: u64) -> Result<&mut [u8], AllocError>
    fn deallocate(self: &mut Self, ptr: &mut [u8])
    alloc fn grow(self: &mut Self, ptr: &mut [u8], new_size: u64) -> Result<&mut [u8], AllocError>
}
```

| Allocator | Platform | Strategy |
|-----------|----------|----------|
| `VelaAlloc` | OS (default) | Arena-optimized: bump + chunk pool. Pure Vela. |
| `SystemMalloc` | OS (fallback) | Thin wrapper around libc `malloc`/`free` |
| `StaticPool` | Bare-metal | Fixed-size blocks from compile-time pool |
| `BumpOnly` | Bare-metal/WASM | Bump pointer, no individual free |
| `WasmAlloc` | WASM | Bump over linear memory with `memory.grow` |
| `NullAlloc` | Minimal (8/16-bit) | Always fails — forces static allocation |

### Layer 2: Arena Variants

All arenas implement the same interface but differ in backing strategy:

| Arena Type | Use Case | Backing |
|-----------|----------|---------|
| `Arena` | General purpose | VelaAlloc (OS), StaticPool (embedded) |
| `ScopedArena` | Function-local scratch | Stack or small static buffer |
| `ThreadArena` | Per-thread allocation | TLS-backed arena |
| `SharedArena` | Cross-thread (with sync) | Mutex-protected or lock-free |
| `CoreArena` | Multi-core embedded (DEC-124) | Core-local memory region |

### Memory Safety Without MMU (DEC-123)

For targets without MMU/MPU, safety comes from software:

| Tier | Mechanism | Overhead | Targets |
|------|-----------|----------|---------|
| SW-1 | Software bounds checks | ~15% runtime | All bare-metal |
| SW-2 | Arena canary words | ~5% memory | Cortex-M, RISC-V |
| HW-1 | MPU region protection | ~0% runtime | Cortex-M3/M4/M7 |
| HW-2 | PMP (Physical Memory Protection) | ~0% runtime | RISC-V |
| HW-3 | TrustZone (Secure/Non-Secure) | ~0% runtime | ARMv8-M |
| HW-4 | CHERI capabilities | ~0% runtime | Future hardware |

Compiler selects the best available tier per target and inserts checks
accordingly. `@platform` annotations gate platform-specific safety code.

---

## 5. Data Layout Considerations by Word Size

### 8-bit Targets (AVR, 8051)

- Pointer size: 16-bit (64 KB address space)
- `i32`: 4 bytes, emulated with multi-byte operations
- `i64`: 8 bytes, very expensive — warn or error by default
- `f32`/`f64`: Software-only, disabled by default
- Stack: 256 bytes–2 KB typical
- String: Byte array only, no UTF-8 processing
- Collections: Fixed-size arrays only

### 16-bit Targets (MSP430)

- Pointer size: 16-bit (64 KB) or 20-bit (1 MB extended)
- `i32`: Native pair operations
- `i64`: Emulated, expensive
- `f32`: Software float available
- Stack: 2–8 KB typical
- String: Possible with restrictions (small arena)

### 32-bit Targets (ARM Cortex-M, RISC-V 32, WASM)

- Pointer size: 32-bit (4 GB address space)
- All integer types native (i64 via register pairs)
- `f32`: Hardware FPU on Cortex-M4F+, software elsewhere
- `f64`: Software on Cortex-M, hardware on Cortex-A
- Stack: 8–64 KB (embedded), unlimited (OS-hosted), WASM shadow stack
- Full language support

### 64-bit Targets (x86-64, AArch64, RISC-V 64)

- All types native
- Full hardware FPU
- Full language support
- Maximum optimization opportunities (SIMD, etc.)

---

## 6. Cross-Compilation Model (DEC-050)

### Single Command Cross-Compile

```sh
vela build -target armv7-none-eabihf    # Cross-compile to ARM Cortex-M
vela build -target wasm32-wasi          # Cross-compile to WASM
vela build -target avr-none-elf         # Cross-compile to AVR
```

### What Varies Per Target

| Component | How Selected |
|-----------|-------------|
| Data layout (pointer size, alignment) | Target triple → `platform/target_spec.vl` |
| Runtime profile | Target triple → `runtime/{os,bare_metal,wasm,...}/` |
| Stdlib tier | Target triple → gated at compile time |
| Allocator | Runtime profile → `stdlib/mem/` |
| Calling convention | Target triple → `platform/abi.vl` |
| Linker | Target triple → `lld` variant or external |
| Inline assembly | Target triple → `codegen/asm.vl` |

### Target Specification

Each target has a specification (TOML or built-in):

```toml
[target.armv7-none-eabihf]
arch = "arm"
word_size = 32
endian = "little"
os = "none"
runtime = "bare_metal"
stdlib_tier = 0
features = ["thumb2", "vfp4"]
data_layout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
linker = "arm-none-eabi-ld"
has_mmu = false
has_mpu = true
has_fpu = true
max_stack = 65536
```
