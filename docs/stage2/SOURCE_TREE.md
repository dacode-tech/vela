# Stage 2 — Source Tree Layout

---

## 1. Top-Level Structure

```
bootstrap/stage2/
├── README.md                    # Build instructions, quick start
├── vela.mod                     # Module manifest for the compiler itself
├── build.sh                     # Bootstrap build script (text IR mode)
├── src/                         # Compiler source (Vela)
├── stdlib/                      # Standard library (Vela)
├── runtime/                     # Runtime support (per-platform, Vela + asm)
├── tools/                       # Toolchain commands (fmt, mod, audit, bind, lsp)
├── tests/                       # Compiler test suite
└── scripts/                     # Build/CI helper scripts
```

Stage2 lives under `bootstrap/stage2/` alongside stage0 and stage1.
When stage2 is mature, the top-level `vela` command is built from this tree.

---

## 2. Compiler Source Tree (`src/`)

Per DEC-126: 200–500 LOC per file, one level of subdirectories,
split by AST node category across phases.

```
src/
├── main.vl                      # CLI driver, argument dispatch        (~200 LOC)
├── driver/                      # Compilation orchestration
│   ├── driver.vl                # Main compilation pipeline            (~350 LOC)
│   ├── incremental.vl           # Incremental compilation logic        (~400 LOC)
│   ├── cache.vl                 # Compilation cache (DEC-057)          (~300 LOC)
│   ├── parallel.vl              # Parallel module compilation          (~300 LOC)
│   └── config.vl                # Build profiles, target config        (~250 LOC)
│
├── token/
│   └── token.vl                 # Token types, keyword table           (~350 LOC)
│
├── lexer/
│   ├── lexer.vl                 # Main lexer loop, tokenization        (~400 LOC)
│   ├── string.vl                # String/interpolation lexing          (~300 LOC)
│   └── number.vl                # Numeric literal lexing               (~200 LOC)
│
├── ast/
│   ├── decl.vl                  # Declaration nodes                    (~400 LOC)
│   ├── stmt.vl                  # Statement nodes                      (~300 LOC)
│   ├── expr.vl                  # Expression nodes                     (~400 LOC)
│   ├── type_expr.vl             # Type expression nodes                (~250 LOC)
│   ├── pattern.vl               # Match pattern nodes                  (~200 LOC)
│   └── visitor.vl               # AST visitor trait                    (~200 LOC)
│
├── parser/
│   ├── parser.vl                # Parser entry, error recovery         (~400 LOC)
│   ├── decl.vl                  # Parse declarations                   (~450 LOC)
│   ├── stmt.vl                  # Parse statements                     (~350 LOC)
│   ├── expr.vl                  # Parse expressions (pratt/precedence) (~450 LOC)
│   ├── type_expr.vl             # Parse type expressions               (~300 LOC)
│   ├── pattern.vl               # Parse match patterns                 (~250 LOC)
│   └── annotation.vl            # Parse annotations (#[...])           (~200 LOC)
│
├── resolver/
│   ├── resolver.vl              # Name resolution entry                (~350 LOC)
│   ├── scope.vl                 # Scope tree, symbol table             (~400 LOC)
│   ├── import.vl                # Import resolution, module graph      (~350 LOC)
│   └── visibility.vl            # pub/private visibility checking      (~200 LOC)
│
├── types/
│   ├── types.vl                 # Type representation                  (~400 LOC)
│   ├── builtin.vl               # Primitive types, built-in traits     (~300 LOC)
│   ├── display.vl               # Type pretty-printing                 (~200 LOC)
│   ├── generics.vl              # Generic type handling                (~350 LOC)
│   └── traits.vl                # Trait definitions, bounds            (~300 LOC)
│
├── checker/
│   ├── checker.vl               # Type checker entry, context          (~400 LOC)
│   ├── decl.vl                  # Check declarations                   (~450 LOC)
│   ├── stmt.vl                  # Check statements                     (~350 LOC)
│   ├── expr.vl                  # Check expressions                    (~450 LOC)
│   ├── resolve.vl               # Trait resolution, method lookup      (~400 LOC)
│   ├── generics.vl              # Monomorphization, constraint solving (~400 LOC)
│   ├── effects.vl               # Effect annotation checking           (~300 LOC)
│   ├── exhaustive.vl            # Exhaustive match checking            (~250 LOC)
│   └── init.vl                  # Definite initialization analysis     (~300 LOC)
│
├── hir/
│   ├── hir.vl                   # HIR node definitions                 (~400 LOC)
│   ├── lower.vl                 # AST → HIR lowering                   (~450 LOC)
│   └── desugar.vl               # Syntactic desugaring                 (~350 LOC)
│
├── mir/
│   ├── mir.vl                   # MIR node definitions, basic blocks   (~400 LOC)
│   ├── builder.vl               # HIR → MIR lowering                   (~450 LOC)
│   ├── cfg.vl                   # Control flow graph construction      (~350 LOC)
│   └── analysis.vl              # Dataflow analysis framework          (~400 LOC)
│
├── analysis/
│   ├── escape.vl                # Escape analysis (arena → stack)      (~350 LOC)
│   ├── borrow.vl                # Borrow checking (shared/exclusive)   (~400 LOC)
│   ├── lifetime.vl              # Arena lifetime validation            (~300 LOC)
│   └── dead_code.vl             # Dead code elimination                (~250 LOC)
│
├── codegen/
│   ├── backend.vl               # Backend trait (text IR / LLVM C API) (~200 LOC)
│   ├── codegen.vl               # Codegen orchestration, module emit   (~400 LOC)
│   ├── decl.vl                  # Emit declarations (functions, types) (~450 LOC)
│   ├── stmt.vl                  # Emit statements                      (~350 LOC)
│   ├── expr.vl                  # Emit expressions                     (~450 LOC)
│   ├── intrinsics.vl            # Built-in function codegen            (~300 LOC)
│   ├── text_ir.vl               # Text-based LLVM IR emission          (~450 LOC)
│   ├── llvm_api.vl              # LLVM C API bindings (FFI)            (~450 LOC)
│   ├── target.vl                # Target-specific codegen (data layout)(~350 LOC)
│   └── asm.vl                   # Inline assembly emission (DEC-045)   (~300 LOC)
│
├── optimize/
│   ├── passes.vl                # Optimization pass manager            (~300 LOC)
│   ├── inline.vl                # Inlining heuristics                  (~300 LOC)
│   └── const_fold.vl            # Constant folding/propagation         (~250 LOC)
│
├── diagnostic/
│   ├── diagnostic.vl            # Diagnostic types, severity levels    (~300 LOC)
│   ├── report.vl                # Error/warning formatting & output    (~350 LOC)
│   ├── span.vl                  # Source location spans                (~200 LOC)
│   └── suggestion.vl            # Fix suggestions, machine-applicable  (~250 LOC)
│
├── debug/
│   ├── dwarf.vl                 # DWARF debug info generation (DEC-129)(~400 LOC)
│   ├── codeview.vl              # CodeView/PDB for Windows (DEC-129)   (~350 LOC)
│   ├── source_map.vl            # Source location tracking across IRs   (~250 LOC)
│   └── pretty_printer.vl        # LLDB/GDB type pretty-printers        (~300 LOC)
│
├── platform/
│   ├── target_spec.vl           # Target triple parsing, data layouts  (~350 LOC)
│   ├── abi.vl                   # Calling convention / ABI details     (~300 LOC)
│   └── features.vl              # CPU feature detection/gating         (~250 LOC)
│
└── query/
    ├── database.vl              # Query-based compilation database     (~350 LOC)
    └── keys.vl                  # Query keys for incremental builds    (~200 LOC)
```

**Total compiler source: ~50 files, ~16,000–17,000 estimated LOC**

---

## 3. Standard Library (`stdlib/`)

Organized by DEC-051 tier system. Each module is a directory with one or
more `.vl` files, each under 500 LOC.

```
stdlib/
├── core/                        # Tier 0: portable, no OS, no allocator
│   ├── types.vl                 # Primitive type traits (Copy, Clone, etc.)
│   ├── option.vl                # Option<T> implementation
│   ├── result.vl                # Result<T,E> implementation
│   ├── error.vl                 # Error trait (DEC-128)
│   ├── traits.vl                # Eq, Ord, Hash, Format (DEC-112)
│   ├── format.vl                # Formatting engine (DEC-113)
│   ├── fmt_write.vl             # Write trait for formatters
│   ├── ops.vl                   # Operator traits (Add, Sub, etc.) (DEC-096)
│   ├── convert.vl               # From/Into/TryFrom conversion traits
│   ├── math.vl                  # Pure math functions (no alloc)
│   ├── cmp.vl                   # Comparison utilities
│   ├── iter.vl                  # Iterator trait and combinators
│   ├── iter_adapt.vl            # Iterator adaptors (map, filter, etc.)
│   ├── slice.vl                 # Slice operations
│   ├── range.vl                 # Range types and iteration
│   ├── ascii.vl                 # ASCII utilities
│   ├── fixed.vl                 # Fixed-point arithmetic (DEC-085)
│   └── bitwise.vl               # Bit manipulation utilities
│
├── mem/                         # Tier 0: memory management
│   ├── arena.vl                 # Arena allocator (bump pointer)
│   ├── allocator.vl             # Allocator trait (DEC-049)
│   ├── pool.vl                  # Pool allocator (fixed-size blocks)
│   ├── static_pool.vl           # Static pool (bare-metal, no OS)
│   ├── stack.vl                 # Stack allocator (LIFO)
│   └── secret.vl                # Secret<T> sensitive data (DEC-030)
│
├── string/                      # Tier 0: string operations
│   ├── string.vl                # String type (DEC-110)
│   ├── builder.vl               # String builder (arena-backed)
│   ├── search.vl                # String searching/matching
│   ├── split.vl                 # String splitting
│   ├── convert.vl               # String encoding conversion (DEC-127)
│   └── intern.vl                # String interning (DEC-116)
│
├── bytes/                       # Tier 0: byte-level operations
│   ├── bytes.vl                 # Byte buffer type (DEC-117)
│   ├── reader.vl                # Byte reader
│   └── writer.vl                # Byte writer
│
├── unicode/                     # Tier 0: configurable (DEC-127 profiles)
│   ├── tables.vl                # Unicode property tables (~500 LOC)
│   ├── utf8.vl                  # UTF-8 encode/decode
│   ├── grapheme.vl              # Grapheme cluster boundaries
│   └── normalize.vl             # Normalization forms (NFC, NFD)
│
├── collections/                 # Tier 0.5: requires allocator
│   ├── list.vl                  # Vec<T> / List<T> (DEC-111)
│   ├── map.vl                   # HashMap<K,V> (DEC-111)
│   ├── set.vl                   # HashSet<T>
│   ├── ring.vl                  # Ring buffer
│   ├── btree.vl                 # B-tree map (ordered)
│   └── deque.vl                 # Double-ended queue
│
├── hash/                        # Tier 0: hashing
│   ├── hash.vl                  # Hash trait, Hasher interface
│   ├── fxhash.vl                # FxHash (fast, low entropy) (DEC-116)
│   ├── siphash.vl               # SipHash (DOS-resistant default)
│   └── crc.vl                   # CRC-32, CRC-16 (embedded/networking)
│
├── sync/                        # Tier 1: OS-hosted synchronization
│   ├── mutex.vl                 # Mutex<T> (DEC-119)
│   ├── rwlock.vl                # RwLock<T>
│   ├── condvar.vl               # Condition variable
│   ├── semaphore.vl             # Counting semaphore
│   ├── barrier.vl               # Thread barrier
│   ├── once.vl                  # One-time initialization
│   ├── atomic.vl                # Atomic types and operations
│   └── futex.vl                 # Futex (Linux) / os_unfair_lock (macOS)
│
├── thread/                      # Tier 1: OS-hosted threading
│   ├── thread.vl                # Scoped threads (DEC-118)
│   ├── builder.vl               # Thread builder (stack size, name)
│   ├── tls.vl                   # Thread-local storage (DEC-120)
│   └── pool.vl                  # Thread pool
│
├── async/                       # Tier 1: async runtime
│   ├── task.vl                  # Task<T> type, spawn
│   ├── taskgroup.vl             # Structured concurrency (DEC-022)
│   ├── executor.vl              # Executor trait (DEC-024)
│   ├── channel.vl               # Typed channels (DEC-023)
│   ├── select.vl                # Select multiplexer
│   ├── timer.vl                 # Async timers
│   └── waker.vl                 # Waker mechanism
│
├── io/                          # Tier 1: I/O operations
│   ├── io.vl                    # Reader/Writer traits
│   ├── buffered.vl              # Buffered reader/writer
│   ├── stdout.vl                # Standard streams
│   └── pipe.vl                  # Pipe-based I/O
│
├── fs/                          # Tier 1: file system
│   ├── file.vl                  # File type, open/read/write (DEC-114)
│   ├── path.vl                  # Path operations
│   ├── dir.vl                   # Directory operations
│   └── temp.vl                  # Temporary files/directories
│
├── os/                          # Tier 1: OS interaction
│   ├── process.vl               # Process management (DEC-115)
│   ├── env.vl                   # Environment variables
│   ├── signal.vl                # Signal handling
│   └── args.vl                  # Command-line argument parsing
│
├── net/                         # Tier 1: networking
│   ├── tcp.vl                   # TCP sockets
│   ├── udp.vl                   # UDP sockets
│   ├── listener.vl              # TCP listener
│   ├── addr.vl                  # IP address types
│   └── dns.vl                   # DNS resolution
│
├── ipc/                         # Tier 1: inter-process communication
│   ├── unix_socket.vl           # Unix domain sockets (DEC-121)
│   ├── pipe.vl                  # Named pipes
│   ├── mqueue.vl                # POSIX message queues
│   └── shm.vl                   # Shared memory
│
├── crypto/                      # Tier 1: cryptographic primitives
│   ├── sha256.vl                # SHA-256
│   ├── sha512.vl                # SHA-512
│   ├── hmac.vl                  # HMAC
│   ├── aes.vl                   # AES (using hardware intrinsics)
│   ├── random.vl                # Cryptographic RNG
│   └── constant_time.vl         # Constant-time comparisons
│
├── time/                        # Tier 1: time and duration
│   ├── time.vl                  # Monotonic time, Instant
│   ├── duration.vl              # Duration type
│   └── system.vl                # System clock (wall time)
│
├── encoding/                    # Tier 1: serialization (planned, C/Go refs)
│   ├── json.vl                  # JSON encode/decode (reference: Go encoding/json)
│   ├── json_parse.vl            # JSON parser
│   ├── json_emit.vl             # JSON emitter
│   ├── base64.vl                # Base64 encode/decode
│   ├── hex.vl                   # Hex encode/decode
│   ├── toml.vl                  # TOML parser (for vela.mod)
│   └── toml_parse.vl            # TOML lexer/parser
│
├── proto/                       # Tier 1: protocol buffers (planned, C/Go refs)
│   ├── proto.vl                 # Protobuf wire format (reference: Go protobuf)
│   ├── encode.vl                # Protobuf encoder
│   ├── decode.vl                # Protobuf decoder
│   └── any.vl                   # Proto Any support (DEC-044)
│
├── embedded/                    # Tier 2: bare-metal/RTOS
│   ├── gpio.vl                  # GPIO abstraction
│   ├── uart.vl                  # UART serial
│   ├── spi.vl                   # SPI bus
│   ├── i2c.vl                   # I2C bus
│   ├── dma.vl                   # DMA descriptor management
│   ├── interrupt.vl             # Interrupt handler registration
│   ├── mmio.vl                  # MMIO register access (DEC-043)
│   ├── bitfield.vl              # Bitfield types (DEC-043)
│   └── watchdog.vl              # Watchdog timer (DEC-088)
│
└── platform/                    # Tier 2: platform-specific
    ├── linux/                   # Linux-specific (seccomp, io_uring, etc.)
    │   ├── seccomp.vl           # Seccomp-BPF (DEC-038)
    │   ├── io_uring.vl          # io_uring async I/O
    │   └── epoll.vl             # epoll event loop
    ├── macos/                   # macOS-specific
    │   ├── kqueue.vl            # kqueue event loop
    │   └── dispatch.vl          # Grand Central Dispatch
    └── wasm/                    # WASM-specific
        ├── memory.vl            # Linear memory management
        ├── host.vl              # Host function imports
        └── exports.vl           # WASM export declarations
```

---

## 4. Runtime Support (`runtime/`)

Minimal runtime per target profile. Each platform has its own implementation.

```
runtime/
├── common/                      # Shared across all targets
│   ├── panic.vl                 # Panic handler (pluggable) (DEC-130)
│   ├── unwind.vl                # Stack unwinding interface (DEC-130)
│   ├── backtrace.vl             # Backtrace capture + formatting (DEC-130)
│   ├── intrinsics.vl            # Compiler intrinsics (memcpy, memset)
│   └── alloc_trait.vl           # Allocator interface
│
├── os/                          # OS-hosted runtime (DEC-122)
│   ├── start.vl                 # _start → main bootstrap
│   ├── tls_init.vl              # Thread-local storage setup
│   ├── arena_init.vl            # Default arena initialization
│   ├── signal.vl                # Signal handler installation
│   ├── stack_guard.vl           # Stack overflow detection
│   └── shutdown.vl              # Graceful shutdown sequence
│
├── bare_metal/                  # Bare-metal runtime (DEC-122)
│   ├── start.vl                 # Reset vector → hardware init
│   ├── vector_table.vl          # Interrupt vector table (DEC-047)
│   ├── static_alloc.vl          # Static memory pool allocator
│   ├── bss_init.vl              # .bss zeroing, .data copying
│   └── interrupt.vl             # Interrupt handler dispatch
│
├── rtos/                        # RTOS integration layer
│   ├── task.vl                  # RTOS task wrapper
│   ├── mutex.vl                 # RTOS mutex wrapper
│   ├── queue.vl                 # RTOS message queue
│   └── timer.vl                 # RTOS timer wrapper
│
├── wasm/                        # WASM runtime (DEC-122)
│   ├── start.vl                 # WASM _start entry
│   ├── memory.vl                # memory.grow allocator
│   ├── host_io.vl               # Host function bindings for I/O
│   └── exports.vl               # WASM export wrappers
│
├── libc/                        # libc FFI bindings (used by OS runtime)
│   ├── types.vl                 # C type definitions
│   ├── string.vl                # strlen, memcpy, etc.
│   ├── stdio.vl                 # write, read, etc.
│   ├── stdlib.vl                # malloc, free, mmap, etc.
│   ├── unistd.vl                # POSIX syscalls
│   └── errno.vl                 # errno handling
│
└── arch/                        # Architecture-specific (inline asm)
    ├── x86_64/
    │   ├── atomics.vl           # Atomic operations
    │   ├── tls.vl               # FS/GS-based TLS
    │   └── features.vl          # CPUID feature detection
    ├── aarch64/
    │   ├── atomics.vl           # LDXR/STXR atomics
    │   ├── tls.vl               # TPIDR_EL0 TLS
    │   └── features.vl          # ID register probing
    ├── riscv/
    │   ├── atomics.vl           # AMO atomics
    │   └── tls.vl               # TP register TLS
    ├── avr/
    │   ├── start.vl             # AVR reset vector
    │   ├── io.vl                # Port I/O macros
    │   └── interrupts.vl        # AVR interrupt vectors
    ├── msp430/
    │   ├── start.vl             # MSP430 reset
    │   └── interrupts.vl        # MSP430 interrupt vectors
    └── wasm32/
        ├── atomics.vl           # SharedArrayBuffer atomics
        └── memory.vl            # Linear memory intrinsics
```

---

## 5. Tools (`tools/`)

```
tools/
├── fmt/                         # Code formatter (canonical style)
│   ├── formatter.vl             # AST pretty-printer
│   └── style.vl                 # Formatting rules
│
├── mod/                         # Module/dependency manager
│   ├── manifest.vl              # vela.mod parser (DEC-064)
│   ├── lockfile.vl              # vela.lock generation (DEC-065)
│   ├── resolver.vl              # Version resolution — MVS (DEC-066)
│   ├── registry.vl              # Registry client
│   ├── vendor.vl                # Vendoring support (DEC-071)
│   └── security.vl              # Supply-chain checks (DEC-069)
│
├── audit/                       # Security auditing
│   ├── trust_audit.vl           # Trust tier enumeration (DEC-025)
│   ├── unsafe_report.vl         # Unsafe reason report
│   └── dep_audit.vl             # Dependency vulnerability check
│
├── bind/                        # FFI binding generator (DEC-131)
│   ├── c_parser.vl              # C header parser (simplified)
│   ├── cpp_bind.vl              # C++ binding via libclang FFI
│   ├── generator.vl             # Vela FFI binding output
│   ├── emit_header.vl           # Reverse binding: Vela → C header
│   └── svd.vl                   # SVD → peripheral definitions (DEC-048)
│
├── lsp/                         # Language server
│   ├── server.vl                # LSP protocol handler
│   ├── completion.vl            # Code completion
│   ├── diagnostics.vl           # Real-time diagnostics
│   ├── hover.vl                 # Hover information
│   ├── definition.vl            # Go-to-definition
│   └── references.vl            # Find references
│
├── test_runner/                 # Test framework
│   ├── runner.vl                # Test discovery and execution
│   ├── reporter.vl              # Test result reporting
│   └── fuzz.vl                  # Fuzz test driver (DEC-014)
│
└── lint/                        # Linter (velalint)
    ├── engine.vl                # Lint pass engine
    ├── rules.vl                 # Built-in lint rules
    └── profile.vl               # Lint profiles (default/strict/safety)
```

---

## 6. Tests (`tests/`)

```
tests/
├── run_tests.sh                 # Master test runner script
├── compiler/                    # Compiler-level tests
│   ├── lexer/                   # Lexer unit tests (token output)
│   ├── parser/                  # Parser tests (AST shape)
│   ├── checker/                 # Type checker tests (accept/reject)
│   ├── codegen/                 # Codegen tests (IR output)
│   └── error/                   # Error message snapshot tests
│
├── integration/                 # End-to-end tests
│   ├── basic/                   # Basic language features
│   ├── generics/                # Generic type tests
│   ├── async/                   # Async/await tests
│   ├── ffi/                     # FFI integration tests
│   ├── embedded/                # Bare-metal target tests
│   └── cross/                   # Cross-compilation tests
│
├── stdlib/                      # Standard library tests
│   ├── core/                    # Core type tests
│   ├── collections/             # Collection tests
│   ├── encoding/                # JSON/TOML/protobuf tests
│   └── platform/                # Platform-specific tests
│
├── regression/                  # Regression tests (numbered)
│   └── issue_NNN.vl             # One file per regression
│
├── corner_cases/                # Edge case tests (see TESTING.md)
│   ├── overflow/                # Integer overflow edge cases
│   ├── bounds/                  # Array bounds edge cases
│   ├── unicode/                 # Unicode string edge cases
│   ├── arena/                   # Arena lifetime edge cases
│   └── cross_platform/          # Platform-specific edge cases
│
├── fuzz/                        # Fuzz test corpus
│   ├── lexer/                   # Fuzz inputs for lexer
│   ├── parser/                  # Fuzz inputs for parser
│   └── codegen/                 # Fuzz inputs for codegen
│
└── benchmarks/                  # Performance benchmarks
    ├── compile_time/            # Compiler performance
    └── runtime/                 # Generated code performance
```

---

## 7. File Naming Conventions

| Pattern | Purpose | Example |
|---------|---------|---------|
| `*.vl` | Source files | `parser/expr.vl` |
| `*_test.vl` | Local test files (same-package) | `parser/expr_test.vl` |
| `*.test.vl` | Exportable test fixtures | `collections/list.test.vl` |
| `vela.mod` | Module manifest | `stdlib/vela.mod` |
| `README.md` | Human documentation | `stdlib/README.md` |

---

## 8. Size Budget

Target total LOC for stage2 compiler (excluding stdlib and tests):

| Component | Estimated Files | Estimated LOC |
|-----------|----------------|---------------|
| Compiler (`src/`) | ~50 | ~16,500 |
| Runtime (`runtime/`) | ~35 | ~8,000 |
| Stdlib (`stdlib/`) | ~80 | ~25,000 |
| Tools (`tools/`) | ~25 | ~7,500 |
| **Total** | **~190** | **~57,000** |

For context: Go compiler is ~500K LOC, Rust is ~700K LOC.
Stage2 targets 10× smaller by doing less (LLVM handles optimization)
and by keeping scope focused.
