# Stage 2 — Toolchain Commands, Build Pipeline, and Module Management

---

## 1. The `vela` Command

Stage2 produces a single `vela` binary that serves as compiler, build tool,
package manager, formatter, and development server.

```
vela <command> [flags] [arguments]

Commands:
  build       Compile a Vela project or file
  run         Build and execute
  test        Run tests (inline blocks + test files)
  fmt         Format source code (canonical style)
  mod         Module and dependency management
  audit       Security and trust tier auditing
  bind        Generate FFI bindings from C headers or SVD files
  lsp         Start the language server
  lint        Run the linter (velalint)
  doc         Generate documentation
  cache       Manage compilation cache
  rbe         Remote build execution
  version     Print compiler version and target info
```

---

## 2. Build Pipeline (`vela build`)

### Command Syntax

```sh
vela build                           # Build current module (native target)
vela build -target armv7-none-eabihf # Cross-compile
vela build -target wasm32-wasi       # WASM target
vela build -profile release          # Release profile
vela build -profile fast             # Maximum optimization
vela build -debug-info full          # Full DWARF/CodeView symbols (DEC-129)
vela build -debug-info line-only     # Line tables only (backtraces)
vela build -split-debug              # Separate .dSYM/.debug file
vela build -emit-llvm                # Emit .ll text IR (debugging)
vela build -emit-asm                 # Emit assembly
vela build -emit-obj                 # Emit object files only (no link)
vela build -S                        # Alias for -emit-asm (gcc compat)
vela build -v                        # Verbose (show pipeline steps)
```

### Internal Pipeline (No Intermediate Files by Default)

```
                    ┌─────────────────────────────────────────┐
                    │            In-Memory Pipeline            │
                    │                                         │
Source (.vl) ──────►│ Lex → Parse → Resolve → Check → HIR    │
                    │ → MIR → Escape Analysis → LLVM IR       │
                    │ (in-memory via LLVM C API)              │
                    │ → Optimization Passes → Machine Code    │
                    │ → Object File (in-memory)               │
                    └──────────────┬──────────────────────────┘
                                   │
                                   ▼
                          Linker (lld / platform ld)
                                   │
                                   ▼
                          Native Binary / WASM / Firmware
```

When `-emit-llvm` or `-S` is specified, the pipeline writes intermediate
files instead of keeping everything in memory:

```sh
vela build -emit-llvm    # Writes .ll files (like gcc -S but IR)
vela build -emit-asm     # Writes .s assembly files
vela build -emit-obj     # Writes .o object files (no linking)
```

### Build Profiles (DEC-055)

Defined in `vela.mod` or command line:

```toml
[build.profiles.debug]
optimization = 0
debug_info = "full"              # Full DWARF/CodeView (DEC-129)
overflow = "panic"               # Runtime panic on overflow
bounds_check = "always"          # Always check bounds
panic = "unwind"                 # Unwind stack, run defers (DEC-130)
assertions = true

[build.profiles.release]
debug_info = "line-only"         # Line tables for backtraces (DEC-129)
optimization = 2
overflow = "trap"                # Hardware trap on overflow
bounds_check = "smart"           # Elide when proven safe
panic = "abort"                  # Print trace then abort (DEC-130)
assertions = false
lto = true

[build.profiles.fast]
optimization = 3
debug_info = "none"
overflow = "wrap"                # Wrapping (for perf-critical code)
bounds_check = "smart"
panic = "abort"
lto = "thin"

[build.profiles.size]
optimization = "z"               # Optimize for size
debug_info = "none"
overflow = "trap"
panic = "abort"
strip = true

[build.profiles.bare_metal]
optimization = 2
debug_info = "line-only"         # For JTAG/SWD debugging
overflow = "trap"
bounds_check = "always"
panic = "halt"                   # Halt CPU on panic (DEC-130)
```

### Incremental Compilation (DEC-057)

```
Module Graph:
  main.vl ──► parser/ ──► lexer/
           ──► checker/ ──► types/
           ──► codegen/

Change in lexer/string.vl:
  1. Recompile lexer/string.vl → check if exported interface changed
  2. If interface unchanged (symbol hash stable) → stop, use cached object
  3. If interface changed → recompile dependents (parser/) → cascade check
```

**Cache storage:** Content-addressed cache in `.vela-cache/` (local) or
shared cache server (CI/team).

```sh
vela cache status            # Show cache statistics
vela cache clear             # Clear local cache
vela cache gc                # Garbage collect old entries
```

---

## 3. Module Management (`vela mod`)

### Module Manifest (`vela.mod`)

```toml
[module]
name = "github.com/myorg/myapp"
version = "1.2.0"
vela = ">=0.1.0"              # Minimum compiler version

[dependencies]
"github.com/vela-lang/std" = "0.1.0"
"github.com/someone/http" = "^2.0"
"github.com/someone/json" = { version = "1.5", features = ["streaming"] }

[dev-dependencies]
"github.com/someone/testutil" = "1.0"

[build]
default_target = "native"
default_profile = "debug"

[build.profiles.release]
optimization = 2
lto = true

[features]
default = ["unicode"]
unicode = []                   # Full unicode tables
ascii = []                     # ASCII-only (embedded)
streaming = []                 # Streaming JSON parser
```

### Commands

```sh
vela mod init                    # Create vela.mod in current directory
vela mod init github.com/me/pkg # Create with module path

vela mod add github.com/x/y     # Add dependency (latest compatible)
vela mod add github.com/x/y@2.1 # Add specific version
vela mod remove github.com/x/y  # Remove dependency

vela mod tidy                    # Remove unused, add missing deps
vela mod graph                   # Print dependency graph
vela mod why github.com/x/y     # Explain why dependency is needed

vela mod vendor                  # Copy dependencies to vendor/
vela mod vendor --verify         # Verify vendor matches lockfile

vela mod update                  # Update all to latest compatible
vela mod update github.com/x/y  # Update specific dependency
```

### Version Resolution (DEC-066 — MVS)

Minimal Version Selection (from Go):
- Always select the **minimum** version that satisfies all constraints
- No SAT solver needed — deterministic, fast, reproducible
- Lockfile (`vela.lock`) records exact resolved versions

### Supply-Chain Security (DEC-069)

```sh
vela mod verify                  # Verify all dependency hashes
vela mod audit                   # Check for known vulnerabilities
```

Every dependency in `vela.lock` has a content hash:

```toml
[[package]]
name = "github.com/someone/http"
version = "2.1.0"
hash = "sha256:a1b2c3d4e5..."
```

---

## 4. Remote Build Execution (`vela rbe`)

### Architecture

```
Developer Machine                    RBE Cluster
┌────────────┐                 ┌──────────────────┐
│ vela build  │ ─── actions ──►│ Scheduler        │
│ --rbe      │                 │   ├── Worker 1   │
│            │◄── results ─────│   ├── Worker 2   │
│            │                 │   └── Worker N   │
│            │                 │                   │
│            │ ─── cache  ────►│ Content-Addressed │
│            │◄── cache  ──────│ Storage (CAS)     │
└────────────┘                 └──────────────────┘
```

### Commands

```sh
vela rbe status                  # Check RBE cluster connection
vela rbe config                  # Configure RBE endpoint
vela build --rbe                 # Build with remote execution
vela test --rbe                  # Run tests remotely
```

### RBE Action Model

Each compilation unit (module) becomes an action:
- **Inputs:** Source files + dependency interfaces + target spec + profile
- **Outputs:** Object file + interface metadata
- **Cache key:** Hash of (inputs + compiler version + flags)

Actions are hermetic — same inputs always produce same outputs.
This enables both local caching and remote cache sharing across teams.

### Configuration (`~/.vela/rbe.toml`)

```toml
[rbe]
endpoint = "grpc://rbe.myorg.com:8980"
instance = "default"
auth = "oauth2"
cache_only = false              # true = only use remote cache, execute locally
max_concurrent = 16
timeout = "5m"
```

---

## 5. Test Framework (`vela test`)

### Commands

```sh
vela test                        # Run all tests
vela test ./parser/...           # Run tests in parser/ and subdirs
vela test -run "parse_int"       # Filter by test name pattern
vela test -v                     # Verbose output
vela test --fuzz                 # Run fuzz tests (default: 1000 iters)
vela test --fuzz -t 60           # Fuzz for 60 seconds per target
vela test --bench                # Run benchmarks
vela test --cover                # Generate coverage report
vela test --cover --mc-dc        # MC/DC coverage (DEC-054)
vela test -target wasm32-wasi    # Run tests for specific target
```

### Test Discovery

The test runner discovers tests in this order:
1. `test "name" { ... }` blocks in source files
2. `*_test.vl` files in the same package
3. `*.test.vl` files (exportable fixtures)

### Output Formats

```sh
vela test -format human          # Human-readable (default)
vela test -format json           # Machine-parseable JSON
vela test -format junit          # JUnit XML (CI integration)
```

---

## 6. Formatter (`vela fmt`)

### Commands

```sh
vela fmt                         # Format all .vl files in module
vela fmt ./parser/               # Format specific directory
vela fmt -check                  # Check without modifying (CI mode)
vela fmt -diff                   # Show diff of changes
```

### Formatting Rules (Canonical)

- Indent: 4 spaces (no tabs)
- Max line width: 100 characters
- Trailing newline: required
- Trailing whitespace: removed
- Brace style: K&R (opening brace on same line)
- Import grouping: stdlib first, then external, then internal (alphabetical)

One canonical style — no configuration. Like `gofmt`.

---

## 7. Security Auditing (`vela audit`)

### Commands

```sh
vela audit                       # Full audit (all categories)
vela audit --security            # Trust tier enumeration
vela audit --unsafe-reasons      # List all unsafe blocks with reasons
vela audit --deps                # Dependency vulnerability check
vela audit --supply-chain        # Verify dependency provenance
vela audit --binary              # Check binary hardening (CFI, PIE, etc.)
vela audit -format sarif         # SARIF output for IDE/CI integration
```

### Example Output

```
Trust Tier Summary:
  Level 0 (safe):     2,847 functions
  Level 1 (internal):    43 blocks in 12 files
  Level 2 (syscall):     18 blocks in 5 files
  Level 3 (ffi):         31 blocks in 8 files

Unsafe Reasons:
  stdlib/mem/arena.vl:42  @trust(internal)
    "bump pointer arithmetic on arena chunk with validated bounds"
  runtime/os/start.vl:15  @trust(syscall)
    "linux write() on validated fd for panic output"
  ...
```

---

## 8. FFI Binding Generator (`vela bind`)

### Commands

```sh
vela bind sqlite3.h --lib sqlite3 --out ext/sqlite3.vl
vela bind --svd STM32F407.svd --out hw/stm32f407.vl
vela bind openssl/ssl.h --lib ssl --lib crypto --out ext/ssl.vl
vela bind --cpp Qt6Widgets.hpp --lib Qt6Widgets --out ext/qt.vl
vela bind --rust mylib.h --lib mylib --out ext/mylib.vl  # via cbindgen header
vela bind --emit-header mylib --out mylib.h              # Vela → C header
```

### C Header Binding Generation

Input (C header):
```c
int sqlite3_open(const char *filename, sqlite3 **ppDb);
int sqlite3_close(sqlite3 *pDb);
```

Output (Vela FFI):
```vela
@extern("C", lib: "sqlite3")
fn sqlite3_open(filename: *const byte, ppDb: *mut *Sqlite3) -> i32

@extern("C", lib: "sqlite3")
fn sqlite3_close(pDb: *Sqlite3) -> i32
```

### SVD Binding Generation (DEC-048)

Input: CMSIS SVD XML describing microcontroller peripherals  
Output: Vela `register`/`bitfield`/`periph` definitions

---

## 9. LSP Server (`vela lsp`)

### Capabilities (Stage2 — Basic)

| Feature | Status |
|---------|--------|
| Diagnostics (errors, warnings) | ✅ Real-time |
| Hover (type info, doc comments) | ✅ |
| Go-to-definition | ✅ |
| Find references | ✅ |
| Code completion | ✅ Basic |
| Signature help | ✅ |
| Document symbols | ✅ |
| Workspace symbols | ✅ |
| Rename symbol | ❌ Stage3 |
| Code actions / quick fix | ❌ Stage3 |
| Refactoring | ❌ Stage3 |

### Architecture

The LSP server reuses compiler frontend (lexer, parser, checker) as a library.
It maintains an incremental compilation state per-workspace, re-checking only
changed files and their dependents.

```sh
vela lsp                         # Start LSP server (stdio transport)
vela lsp --tcp :9257             # Start with TCP transport
```
