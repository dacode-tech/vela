# Stage 2 — Security Features

---

## 1. Trust Tier System (DEC-025)

### Four Levels

```
Level 0: Safe Vela (default)     — no annotation needed
Level 1: @trust(internal)        — stdlib building blocks
Level 2: @trust(syscall)         — OS kernel calls
Level 3: @trust(ffi)             — foreign native code
```

Every `@trust` block requires a mandatory reason string:

```vela
@trust(syscall)
unsafe("linux read() on validated fd for file reading") {
    syscall3(SYS_READ, fd.raw(), buf.ptr() as u64, buf.len() as u64)
}
```

### Compiler Enforcement

- Level 0 code cannot call code at levels 1–3 without a `@trust` block
- Trust levels are transitive: a function containing `@trust(ffi)` is itself
  tainted and must be called through appropriate wrappers
- The `vela audit --security` command enumerates all trust blocks
- The `vela audit --unsafe-reasons` command lists all reason strings

### Auditing Report

```
$ vela audit --security

Trust Tier Report for myproject v1.0.0
══════════════════════════════════════

Level 0 (safe):       2,847 functions, 12,340 LOC
Level 1 (internal):      43 blocks in 12 files
Level 2 (syscall):       18 blocks in 5 files
Level 3 (ffi):           31 blocks in 8 files

Dependencies:
  std                  Level 2 (syscall) — OS interaction
  libpng-vela          Level 3 (ffi) — libpng bindings
  my-crypto            Level 0 (safe) — pure Vela

Risk Assessment:
  ⚠ 3 FFI blocks lack pre/post validation (libpng-vela/decode.vl:42,78,103)
  ⚠ 1 syscall block has broad permission (runtime/os/start.vl:15)
```

---

## 2. FFI Security (DEC-037, DEC-039, DEC-040)

### Arena Isolation

FFI calls operate in an isolated arena. The foreign code cannot access
the caller's arena:

```vela
pub io fn decode_png(caller_arena: &Arena, data: &[u8]) -> Result<Image, PngError> {
    // Create isolated arena for FFI work
    var ffi_arena = Arena.create()
    defer ffi_arena.destroy()

    @trust(ffi)
    unsafe("libpng: png_decode reads from bounded input buffer") {
        const result = png_decode(data.ptr(), data.len(), &mut out_ptr, &mut out_len)
    }

    // Validate FFI output before copying to caller's arena
    if result != 0 { return Err(PngError.decode_failed(result)) }
    const pixels = caller_arena.alloc_slice<u8>(out_len)
    mem.copy(pixels, out_ptr, out_len)
    return Ok(Image.from_raw(pixels, width, height))
}
```

### Pre/Post Validation

The compiler inserts (or requires manual) validation at FFI boundaries:

```vela
@extern("C", lib: "sqlite3")
fn sqlite3_step(stmt: *Sqlite3Stmt) -> i32

// Safe wrapper validates inputs and outputs
pub io fn step(stmt: &Statement) -> Result<StepResult, DbError> {
    // Pre-validation: stmt pointer is non-null, from our arena
    assert(stmt.raw_ptr() != null)

    @trust(ffi)
    unsafe("sqlite3_step on validated statement handle") {
        const rc = sqlite3_step(stmt.raw_ptr())
    }

    // Post-validation: return code is in expected range
    match rc {
        SQLITE_ROW  => Ok(StepResult.Row)
        SQLITE_DONE => Ok(StepResult.Done)
        _           => Err(DbError.from_code(rc))
    }
}
```

### Process-Isolated FFI (DEC-039)

For untrusted C libraries, run the FFI call in a separate process:

```vela
@trust(ffi, isolated: true)
unsafe("untrusted image decoder — crash-isolated") {
    decode_image(data.ptr(), data.len())
}
```

The compiler generates:
1. Fork a child process (or spawn via IPC)
2. Pass input data via shared memory or pipe
3. Execute the FFI call in the child
4. If child crashes: return `Err(FfiCrash)` instead of crashing the host
5. If child succeeds: copy output back to caller's arena

**Overhead:** ~100μs per isolated call (process fork + IPC).
Only used for untrusted code paths.

### Capability-Typed FFI (DEC-040)

Modules declare what system capabilities they need:

```vela
// In vela.mod:
[capabilities]
network = false          // This module does not need network access
filesystem = "read"      // Read-only filesystem
ffi = ["libpng"]         // Only calls libpng

// Compiler rejects:
// - Any @extern not in the allowed list
// - Any syscall not matching declared capabilities
```

---

## 3. Syscall Sandboxing (DEC-038)

### Linux: Seccomp-BPF

The compiler generates a seccomp-BPF filter from module capability declarations.

```vela
// Declarative: specify allowed syscalls
@sandbox(allow: [read, write, mmap, munmap, close, exit_group])
io fn process_untrusted(data: &[u8]) -> Result<Output, Error> {
    // Only these 6 syscalls are permitted inside this scope
    // Any other syscall → SIGKILL
}
```

**Implementation:**
1. Compiler collects all `@sandbox` annotations
2. Generates BPF program that allows only listed syscalls
3. Installs filter via `prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER)`
4. Filter is per-thread (does not affect other threads)

### macOS: sandbox_init

macOS equivalent using Apple's sandboxing framework:

```vela
@sandbox(profile: "network-client")  // macOS sandbox profile
io fn fetch(url: string) -> Result<Response, Error> { ... }
```

### WASM: Capability-Based by Default

WASM targets are sandboxed by the runtime. The compiler only exposes
declared host imports:

```vela
// WASM module declares what it needs from the host
@wasm_import("wasi_snapshot_preview1", "fd_write")
fn fd_write(fd: i32, iovs: i32, iovs_len: i32, nwritten: i32) -> i32
```

---

## 4. Hardened Binary Defaults (DEC-036)

All binaries compiled by stage2 have security hardening enabled by default.

| Protection | Default | Flag to Disable |
|-----------|---------|----------------|
| PIE (Position-Independent Executable) | ✅ ON | `-no-pie` |
| ASLR (Address Space Layout Randomization) | ✅ ON | (OS-level) |
| Stack canaries | ✅ ON | `-fno-stack-protector` |
| W^X (Write XOR Execute) | ✅ ON | Cannot disable |
| RELRO (Relocation Read-Only) | ✅ Full | `-no-relro` |
| CFI (Control-Flow Integrity) | ✅ ON | `-no-cfi` |
| Shadow stack (where available) | ✅ ON | `-no-shadow-stack` |
| Fortify source | ✅ ON | (via bounds checking) |

### Verification

```sh
vela audit --binary ./myapp

Binary Hardening Report:
  PIE:            ✅ enabled
  Stack canary:   ✅ enabled
  W^X:            ✅ enforced
  RELRO:          ✅ full
  CFI:            ✅ enabled
  Shadow stack:   ⚠ not available (target: aarch64-linux, requires hardware)
```

---

## 5. IPC Security (DEC-121)

### Unix Domain Sockets

```vela
// Server
const listener = ipc.unix.listen(arena, "/var/run/myapp.sock")??
const conn = listener.accept() await??

// Peer credential verification (SO_PEERCRED)
const cred = conn.peer_credentials()??
if cred.uid != expected_uid {
    return Err(IpcError.unauthorized())
}
```

### Named Pipes

```vela
const pipe = ipc.pipe.create(arena, "/tmp/myapp.fifo", mode: 0o600)??
```

### Message Queues

```vela
const mq = ipc.mqueue.open(arena, "/myapp-queue", max_msg: 10, msg_size: 4096)??
mq.send(data) await??
const msg = mq.recv(arena) await??
```

### Shared Memory

```vela
// Create shared memory segment with arena integration
const shm = ipc.shm.create(arena, "/myapp-shm", size: 1024 * 1024)??
defer shm.unlink()

// Map into current process
const mapped = shm.map(arena)??

// Synchronize access via mutex in shared memory
const lock = sync.Mutex.in_shared_memory(mapped.ptr())
lock.lock()
defer lock.unlock()
// ... access shared data ...
```

**Security considerations:**
- Shared memory is always created with restrictive permissions (0o600)
- Peer credentials checked on Unix domain sockets
- Message queues have configurable max sizes (prevent DoS)
- All IPC operations require `io` effect annotation

---

## 6. Secret<T> Implementation (DEC-030)

### Compiler Enforcement

```vela
const password = Secret<string>.new(read_password())

// COMPILE ERROR: Secret<T> does not implement Format
// print("{password}")

// COMPILE ERROR: Secret<T> does not implement Eq (use expose)
// if password == "admin" { ... }

// Correct usage:
const matches = password.expose(|p| p == expected)
```

### Runtime Enforcement

1. **Volatile zeroing on drop:**
   ```
   ; Generated assembly (x86-64)
   mov rdi, [secret_ptr]
   mov rcx, [secret_len]
   xor eax, eax
   rep stosb               ; zero the memory
   ; Volatile barrier — optimizer cannot remove
   ```

2. **Memory locking (OS targets):**
   ```vela
   // On creation, Secret<T> calls mlock() to prevent swap
   // On drop, calls munlock() after zeroing
   ```

3. **Move zeroes source:**
   When `Secret<T>` is moved, the source location is zeroed.

---

## 7. Dependency Permission Model (DEC-072)

### Manifest Declaration

```toml
# In vela.mod
[dependencies."github.com/someone/image-lib"]
version = "2.0"
permissions = {
    ffi = ["libpng", "libjpeg"],
    filesystem = "none",
    network = "none",
    capabilities = ["decode-images"]
}
```

### Compiler Enforcement

If `image-lib` tries to:
- Call FFI to a library not in its `ffi` list → **compile error**
- Open a file → **compile error** (filesystem = "none")
- Make a network call → **compile error** (network = "none")

### Transitive Dependencies

Each dependency's permissions are the **intersection** of:
1. What the dependency declares it needs
2. What the parent grants it

A dependency cannot escalate beyond its grant.

---

## 8. Security Testing Checklist

| Category | Test | Milestone |
|----------|------|-----------|
| Trust tiers | Level 0 cannot call level 1+ without @trust | M6 |
| Trust tiers | Missing reason string → compile error | M6 |
| FFI isolation | FFI cannot access caller's arena | M6 |
| FFI isolation | Process-isolated FFI crash → Err, not crash | M6 |
| Seccomp | Disallowed syscall → SIGKILL | M6 |
| Hardening | PIE/canary/RELRO/CFI verified via checksec | M6 |
| Secret<T> | Format → compile error | M2 |
| Secret<T> | Memory zeroed on drop (asm inspection) | M2 |
| Secret<T> | mlock called on creation | M2 |
| IPC | Peer credential verification | M9 |
| IPC | Restrictive permissions on creation | M9 |
| Dependency perms | Unauthorized FFI → compile error | M8 |
| Dependency perms | Unauthorized filesystem → compile error | M8 |
| Bounds checking | Buffer overflow impossible | M2 |
| Integer overflow | Defined behavior (no UB) | M2 |
