# stdlib0 & Runtime — Stage 1 Bootstrap Standard Library

## Overview

This is the **minimal** standard library and runtime needed for velac1 to 
compile and run as a native binary on host OS (Linux x86-64, Linux ARM64, 
macOS ARM64, macOS x86-64). No bare-metal, no WASM, no async.

### Design Constraints for Stage 1

1. **ASCII-only strings** — Stage 1 compiler sources are ASCII; full UTF-8 
   support deferred to Stage 2. `string` is `{ptr, len}` over ASCII bytes.
2. **Simplified allocator** — No arena hierarchy. A simple bump allocator 
   with page-backed chunks, plus a global heap fallback for oversized 
   allocations. No per-thread caching (compiler is single-threaded).
3. **No GC, no refcounting** — Memory is arena-scoped or leaked (acceptable 
   for a compiler that runs, emits output, and exits).
4. **libc-linked** — Stage 1 links against libc for file I/O, memory (mmap), 
   process spawning, and console output. Direct syscalls deferred to Stage 2.
5. **Host-only** — No cross-compilation of the runtime itself; targets the 
   build host's OS and architecture.
6. **200–500 LOC per file, hard limit 800** — per DEC-126.
7. **One directory level only** — `stdlib0/<module>/<file>.vl` or 
   `stdlib0/runtime/<file>.ll` for the C/asm glue.

### Relevant DECs

| DEC | Topic | Stage 1 Scope |
|-----|-------|---------------|
| DEC-049 | Allocator Architecture | Simplified: bump arena + libc malloc fallback |
| DEC-051 | Stdlib Tiers | Tier 0 + Tier 1 (OS) only |
| DEC-052 | Runtime Profiles | OS profile only, minimal |
| DEC-110 | String type | ASCII-only, `{ptr, len}` fat pointer |
| DEC-111 | Collections | `List<T>`, `Map<K,V>` — compiler builtins, arena-backed |
| DEC-113 | Formatting | Simple `StringBuilder`, string interpolation support |
| DEC-114 | File I/O | `read_file`, `write_file`, `File` via libc |
| DEC-115 | Process/Env | `Command`, `args`, `env`, `exit` via libc |
| DEC-116 | Hashing/Interning | `Hasher` (FNV-1a), `Interner` |
| DEC-117 | Bytes | `ByteBuffer`, ASCII char classification |
| DEC-122 | Runtime init | Minimal: init allocator, call main, teardown |
| DEC-127 | String encoding | ASCII profile (`string_encoding = "ascii"`) |
| DEC-128 | Error model | `Error` trait, `Wrapped` — simplified |

---

## Source Tree

```
stdlib0/
├── STDLIB0.md                  # This file — design & inventory
│
├── runtime/                    # Runtime startup, shutdown, platform glue
│   ├── entry.ll                # _main → _vela_start (LLVM IR, per-platform)
│   ├── panic.ll                # __vela_panic: print message + abort
│   ├── platform.ll             # mmap/munmap wrappers (per-platform)
│   └── runtime.vl              # Runtime init sequence, global arena
│
├── mem/                        # Memory allocation
│   ├── arena.vl                # Bump-pointer arena (primary allocator)
│   ├── alloc.vl                # Page allocator (mmap wrapper)
│   └── arena_test.vl           # Arena tests
│
├── string/                     # String type and operations
│   ├── string.vl               # string type, core methods
│   ├── builder.vl              # StringBuilder
│   ├── conv.vl                 # Integer-to-string, string-to-integer
│   └── string_test.vl          # String tests
│
├── ascii/                      # ASCII character classification
│   ├── ascii.vl                # is_letter, is_digit, is_whitespace, etc.
│   └── ascii_test.vl           # ASCII tests
│
├── collections/                # Generic collections
│   ├── list.vl                 # List<T> — dynamic array
│   ├── map.vl                  # Map<K,V> — hash map (open addressing)
│   └── collections_test.vl     # Collection tests
│
├── hash/                       # Hashing
│   ├── hash.vl                 # FNV-1a hasher + Hash trait
│   └── hash_test.vl            # Hash tests
│
├── intern/                     # String interning
│   ├── intern.vl               # Interner — deduplicating string table
│   └── intern_test.vl          # Interner tests
│
├── fmt/                        # Formatting
│   ├── fmt.vl                  # Format trait, Formatter, sprintf
│   └── fmt_test.vl             # Format tests
│
├── io/                         # Console I/O
│   ├── io.vl                   # stdout, stderr, print, println
│   └── writer.vl               # Writer trait
│
├── fs/                         # File system
│   ├── fs.vl                   # read_file, write_file, File
│   └── fs_test.vl              # File I/O tests
│
├── os/                         # OS interface
│   ├── os.vl                   # args, env, exit
│   ├── process.vl              # Command, process spawning
│   └── os_test.vl              # OS tests
│
├── path/                       # Path manipulation (pure string ops)
│   ├── path.vl                 # join, dir, base, ext
│   └── path_test.vl            # Path tests
│
└── math/                       # Basic math
    └── math.vl                 # min, max, abs, align_up
```

### File Count & Estimated LOC

| Directory | Files | Est. LOC | Notes |
|-----------|-------|----------|-------|
| runtime/ | 4 | ~400 | 3 .ll + 1 .vl |
| mem/ | 3 | ~500 | Core allocation |
| string/ | 4 | ~600 | ASCII string ops |
| ascii/ | 2 | ~200 | Character classification |
| collections/ | 3 | ~700 | List + Map |
| hash/ | 2 | ~200 | FNV-1a |
| intern/ | 2 | ~250 | String interning |
| fmt/ | 2 | ~350 | Formatting |
| io/ | 2 | ~200 | Console output |
| fs/ | 2 | ~350 | File I/O |
| os/ | 3 | ~400 | Args, env, process |
| path/ | 2 | ~200 | Path string ops |
| math/ | 1 | ~100 | Min, max, abs |
| **Total** | **32** | **~4,450** | |

---

## Module Specifications

### runtime/ — Process Lifecycle

**What it does:** Entry point glue, runtime initialization, panic handler.

**entry.ll** — Platform-specific entry point:
- macOS: `_main` → `_vela_runtime_init`
- Linux: `_start` → `_vela_runtime_init`  
- Calls `_vela_runtime_init()` which initializes the global arena, then 
  calls the user's `main()`, then calls `_vela_runtime_shutdown()`.

**panic.ll** — Panic handler:
- `__vela_panic(msg_ptr, msg_len)` — writes to stderr, calls `abort()`
- Used by bounds checks, assertion failures, integer overflow (debug mode).

**platform.ll** — OS memory interface:
- `__vela_page_alloc(size) → ptr` — `mmap` wrapper
- `__vela_page_free(ptr, size)` — `munmap` wrapper
- Platform-specific (darwin_arm64, linux_amd64, etc.)

**runtime.vl** — Runtime init in Vela:
```vela
pub fn _vela_runtime_init() void { ... }
pub fn _vela_runtime_shutdown() void { ... }
```

### mem/ — Allocator

**Design: Simplified Bump Arena**

```
┌──────────────────────────────────────┐
│  Arena                               │
│  ├── chunks: linked list of pages    │
│  ├── current chunk: bump pointer     │
│  ├── chunk_size: 256KB default       │
│  └── total_allocated: tracking       │
│                                      │
│  alloc(size, align) → ptr            │
│  reset() — reuse without freeing     │
│  destroy() — return pages to OS      │
└──────────────────────────────────────┘
```

No per-object deallocation. Allocations bump forward in the current chunk; 
when a chunk is full, allocate a new one. `destroy()` returns all chunks 
to the OS via `munmap`.

**Why this is sufficient for Stage 1:**
- The compiler processes one file at a time
- Allocations during lex/parse/check/codegen are all forward-only
- At the end, the whole arena is freed (or the process exits)
- Oversized allocations (> chunk_size) get their own dedicated mmap

**arena.vl API:**
```vela
pub struct Arena { ... }
pub fn Arena.create() Arena
pub fn Arena.create_with_size(chunk_size: u64) Arena
pub fn Arena.alloc(self: &mut Arena, size: u64, align: u64) &u8
pub fn Arena.alloc_zeroed(self: &mut Arena, size: u64, align: u64) &u8
pub fn Arena.reset(self: &mut Arena) void
pub fn Arena.destroy(self: &mut Arena) void
pub fn Arena.bytes_allocated(self: &Arena) u64
```

**alloc.vl API (page allocator):**
```vela
pub fn page_alloc(size: u64) Result<&u8, AllocError>
pub fn page_free(ptr: &u8, size: u64) void
pub fn page_size() u64
```

### string/ — ASCII String

**Representation:** `string = { ptr: &u8, len: u64 }`

- Immutable after creation (content doesn't change)
- Points to either static data (.rodata) or arena-allocated memory
- Cheap to copy (16 bytes)
- Equality by content comparison (`memcmp`)

**For Stage 1, `string` is ASCII-only:**
- `len()` = byte count = character count
- `char_at(i)` returns `u8` (no multi-byte decoding)
- `chars()` iterates bytes
- No Unicode tables, no case-mapping tables
- String literals in Vela source are always ASCII

**string.vl core methods:**
```vela
pub fn len(self: string) u64
pub fn is_empty(self: string) bool
pub fn byte_at(self: string, index: u64) u8       // bounds-checked
pub fn contains(self: string, needle: string) bool
pub fn starts_with(self: string, prefix: string) bool
pub fn ends_with(self: string, suffix: string) bool
pub fn find(self: string, needle: string) Option<u64>
pub fn slice(self: string, start: u64, end: u64) string  // zero-copy
pub fn trim(self: string) string
pub fn trim_start(self: string) string
pub fn trim_end(self: string) string
pub fn eq(self: string, other: string) bool
pub fn split(self: string, arena: &mut Arena, sep: string) List<string>
```

**builder.vl — StringBuilder:**
```vela
pub struct StringBuilder { ... }
pub fn StringBuilder.new(arena: &mut Arena) StringBuilder
pub fn StringBuilder.write(self: &mut StringBuilder, s: string) void
pub fn StringBuilder.write_byte(self: &mut StringBuilder, b: u8) void
pub fn StringBuilder.write_u64(self: &mut StringBuilder, n: u64) void
pub fn StringBuilder.to_string(self: &StringBuilder) string
pub fn StringBuilder.len(self: &StringBuilder) u64
pub fn StringBuilder.reset(self: &mut StringBuilder) void
```

**conv.vl — Number conversion:**
```vela
pub fn i64_to_string(arena: &mut Arena, value: i64) string
pub fn u64_to_string(arena: &mut Arena, value: u64) string
pub fn i64_to_hex(arena: &mut Arena, value: i64) string
pub fn string_to_i64(s: string) Result<i64, string>
pub fn string_to_u64(s: string) Result<u64, string>
```

### ascii/ — Character Classification

Pure functions, no allocation, no state.

```vela
pub fn is_letter(c: u8) bool        // a-z, A-Z
pub fn is_digit(c: u8) bool         // 0-9
pub fn is_hex_digit(c: u8) bool     // 0-9, a-f, A-F
pub fn is_whitespace(c: u8) bool    // space, tab, CR, LF
pub fn is_alphanumeric(c: u8) bool  // letter or digit
pub fn is_id_start(c: u8) bool      // letter or _
pub fn is_id_continue(c: u8) bool   // letter, digit, or _
pub fn is_upper(c: u8) bool         // A-Z
pub fn is_lower(c: u8) bool         // a-z
pub fn to_upper(c: u8) u8           // a→A, others unchanged
pub fn to_lower(c: u8) u8           // A→a, others unchanged
pub fn is_printable(c: u8) bool     // 0x20..0x7E
```

### collections/ — List and Map

**List<T>** — Arena-backed dynamic array:
```vela
pub struct List<T> { ... }
pub fn List<T>.new() List<T>
pub fn List<T>.with_capacity(cap: u64) List<T>
pub fn List<T>.push(self: &mut List<T>, item: T) void
pub fn List<T>.pop(self: &mut List<T>) Option<T>
pub fn List<T>.get(self: &List<T>, index: u64) Option<&T>
pub fn List<T>.len(self: &List<T>) u64
pub fn List<T>.is_empty(self: &List<T>) bool
pub fn List<T>.clear(self: &mut List<T>) void
pub fn List<T>.last(self: &List<T>) Option<&T>
pub fn List<T>.contains(self: &List<T>, item: &T) bool
pub fn List<T>.slice(self: &List<T>, start: u64, end: u64) &[T]
```

Note: In Stage 1, `List<T>` and `Map<K,V>` are **compiler builtins** — velac0 
monomorphizes them at each use site. They don't require Vela generics support.
The stdlib0 source defines the *interface*; the implementation is emitted by 
velac0's codegen as monomorphized LLVM IR.

**Map<K,V>** — Arena-backed hash map (open addressing, Robin Hood):
```vela
pub struct Map<K, V> { ... }
pub fn Map<K,V>.new() Map<K,V>
pub fn Map<K,V>.get(self: &Map<K,V>, key: &K) Option<&V>
pub fn Map<K,V>.set(self: &mut Map<K,V>, key: K, value: V) void
pub fn Map<K,V>.contains(self: &Map<K,V>, key: &K) bool
pub fn Map<K,V>.remove(self: &mut Map<K,V>, key: &K) Option<V>
pub fn Map<K,V>.len(self: &Map<K,V>) u64
pub fn Map<K,V>.is_empty(self: &Map<K,V>) bool
pub fn Map<K,V>.keys(self: &Map<K,V>) List<K>
pub fn Map<K,V>.values(self: &Map<K,V>) List<V>
```

### hash/ — FNV-1a Hasher

Simple, deterministic, sufficient for hash map use.

```vela
pub struct Hasher { ... }
pub fn Hasher.new() Hasher
pub fn Hasher.write_bytes(self: &mut Hasher, data: &[u8]) void
pub fn Hasher.write_u64(self: &mut Hasher, value: u64) void
pub fn Hasher.write_string(self: &mut Hasher, s: string) void
pub fn Hasher.finish(self: &Hasher) u64
pub fn hash_string(s: string) u64
pub fn hash_u64(v: u64) u64
```

### intern/ — String Interning

```vela
pub struct InternedStr { ... }     // Opaque: u32 id
pub struct Interner { ... }
pub fn Interner.new(arena: &mut Arena) Interner
pub fn Interner.intern(self: &mut Interner, s: string) InternedStr
pub fn Interner.resolve(self: &Interner, id: InternedStr) string
pub fn Interner.len(self: &Interner) u64
// InternedStr equality is u32 comparison — O(1)
```

### fmt/ — Formatting

Stage 1 formatting is simple: string interpolation support + sprintf.

```vela
pub fn sprintf(arena: &mut Arena, fmt_str: string, args: ...) string
pub fn fprintf(writer: &mut Writer, fmt_str: string, args: ...) void
```

The compiler desugars `"text {expr}"` to `StringBuilder` calls.
`sprintf` is the explicit function form.

### io/ — Console I/O

```vela
pub fn print(s: string) void           // stdout, no newline
pub fn println(s: string) void         // stdout + newline
pub fn eprint(s: string) void          // stderr, no newline
pub fn eprintln(s: string) void        // stderr + newline
```

**writer.vl:**
```vela
pub trait Writer {
    fn write(self: &mut Self, data: &[u8]) Result<u64, string>
    fn flush(self: &mut Self) Result<void, string>
}
```

### fs/ — File I/O

```vela
pub fn read_file(arena: &mut Arena, path: string) Result<string, string>
pub fn write_file(path: string, content: string) Result<void, string>
pub fn exists(path: string) bool

pub struct File { ... }
pub fn File.open(path: string, mode: FileMode) Result<File, string>
pub fn File.read(self: &mut File, buf: &mut [u8]) Result<u64, string>
pub fn File.write(self: &mut File, data: &[u8]) Result<u64, string>
pub fn File.close(self: &mut File) Result<void, string>

pub enum FileMode { Read, Write, Append, ReadWrite }
```

### os/ — OS Interface

**os.vl:**
```vela
pub fn args(arena: &mut Arena) List<string>
pub fn env_get(arena: &mut Arena, key: string) Option<string>
pub fn exit(code: i32) void   // noreturn
```

**process.vl:**
```vela
pub struct Command { ... }
pub fn Command.new(program: string) Command
pub fn Command.arg(self: &mut Command, arg: string) &mut Command
pub fn Command.args(self: &mut Command, args: &[string]) &mut Command
pub fn Command.cwd(self: &mut Command, dir: string) &mut Command
pub fn Command.run(self: &Command, arena: &mut Arena) Result<Output, string>

pub struct Output {
    status: i32
    stdout: string
    stderr: string
}
```

### path/ — Path Manipulation

Pure string operations, no I/O.

```vela
pub fn join(arena: &mut Arena, parts: &[string]) string
pub fn dir(path: string) string
pub fn base(path: string) string
pub fn ext(path: string) string
pub fn strip_ext(path: string) string
pub fn is_absolute(path: string) bool
```

### math/ — Basic Math

```vela
pub fn min_i64(a: i64, b: i64) i64
pub fn max_i64(a: i64, b: i64) i64
pub fn min_u64(a: u64, b: u64) u64
pub fn max_u64(a: u64, b: u64) u64
pub fn abs_i64(a: i64) i64
pub fn align_up(value: u64, alignment: u64) u64
pub fn is_power_of_two(n: u64) bool
```

---

## Build Integration

### How stdlib0 is compiled

stdlib0 modules are compiled by **velac0** (Go bootstrap compiler) and 
linked into the velac1 binary:

```bash
# 1. Compile .vl stdlib files with velac0
velac0 stdlib0/mem/arena.vl    -o build/stdlib0_mem_arena.ll
velac0 stdlib0/string/string.vl -o build/stdlib0_string_string.ll
# ... etc.

# 2. Assemble LLVM IR (.ll) files — both .vl-compiled and handwritten
llc -filetype=obj build/stdlib0_mem_arena.ll -o build/stdlib0_mem_arena.o
llc -filetype=obj stdlib0/runtime/entry.ll   -o build/runtime_entry.o
llc -filetype=obj stdlib0/runtime/panic.ll   -o build/runtime_panic.o
llc -filetype=obj stdlib0/runtime/platform.ll -o build/runtime_platform.o
# ... etc.

# 3. Link everything together
clang build/*.o -o velac1 -lc
```

The build script (`build.sh`) will be updated to include stdlib0 sources 
in the compilation list, before the compiler sources.

### Naming convention for .ll files

Handwritten LLVM IR files in `runtime/` use a `__vela_` prefix for all 
exported symbols to avoid collisions:

```
__vela_runtime_init
__vela_runtime_shutdown
__vela_panic
__vela_page_alloc
__vela_page_free
```

---

## What Stage 2 Adds

| Feature | Stage 1 | Stage 2 |
|---------|---------|---------|
| String encoding | ASCII only | Full UTF-8 + profiles (DEC-127) |
| Allocator | Simple bump arena | VelaAlloc with per-thread caching (DEC-049) |
| Arena features | create/alloc/destroy | reset, scoped, thread-local |
| Collections | Monomorphized builtins | Generic library types |
| Error model | `Result<T, string>` | `Error` trait + wrapping (DEC-128) |
| Hashing | FNV-1a | wyhash (faster, better distribution) |
| Process spawning | Basic `Command` | Full stdio piping, env inheritance |
| Platform | libc-linked | Direct syscalls (Linux/FreeBSD) |
| Targets | Host OS only | Cross-compilation (DEC-050) |
| Runtime profiles | OS only | OS + bare-metal + WASM (DEC-052) |
| Testing | Basic assert | Three-tier framework (DEC-013, DEC-014) |
| Formatting | Simple sprintf | Full `Format` trait + modes (DEC-113) |
| Interning | Basic | Concurrent interner option |
