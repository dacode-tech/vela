# Vela Programming Language

A compiled language designed for **LLM-friendly generation and analysis**, while remaining readable and productive for humans. Compiles to LLVM IR targeting x86-64, ARM64, WASM, RISC-V, and AVR.

**Status**: Bootstrap phase — stage1 self-hosting compiler operational, stage2 production compiler in progress.

---

## Quick Start

### Prerequisites (macOS native)

- LLVM 22+ (`brew install llvm`)
- Go 1.25+ (`brew install go`)
- Bazel 9+ (via Bazelisk: `brew install bazelisk`)

### Prerequisites (Docker — recommended for CI and Linux)

```bash
# Build the Docker image (includes LLVM 22, Go 1.25, Bazel 9)
docker build -t vela-builder docker/

# Supports both ARM64 and x86-64 via --platform
docker build --platform linux/arm64 -t vela-builder:arm64 docker/
docker build --platform linux/amd64 -t vela-builder:amd64 docker/
```

### Build

```bash
# Native (macOS)
bazel build //bootstrap/stage1:velac1          # stage1 compiler
bazel build //bootstrap/stage1:velac1_self     # self-hosted compiler
bazel build //bootstrap/stage2:velac2          # stage2 compiler

# Docker (Linux ARM64 — recommended for resource-limited builds)
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel build //bootstrap/stage1:velac1 --disk_cache=

# Docker (Linux x86-64)
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:amd64 \
  bazel build //bootstrap/stage1:velac1 --disk_cache=
```

> **Note**: Use `--disk_cache=` (empty) inside Docker to avoid conflicts with
> the host Bazel cache directory.

### Test

```bash
# Native — full suite (178+ tests)
bazel test //bootstrap/...

# Docker — full suite with resource limits
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=

# Individual test suites
bazel test //bootstrap/tests:stage0_all        # stage0 (velac1)
bazel test //bootstrap/tests:stage0_velac0_all # stage0 (velac0 dual-compiler)
bazel test //bootstrap/tests:stage1_all        # stage1
bazel test //bootstrap/tests:stage2_all        # stage2
bazel test //bootstrap/tests:velac2_all        # velac2 codegen
bazel test //bootstrap/tests:bootstrap_chain   # full chain e2e
bazel test //bootstrap/tests:repro_all         # reproducibility
```

### Compile a Vela program

```bash
# Emit LLVM IR
bazel-bin/bootstrap/stage1/velac1 hello.vl > hello.ll

# Compile to native
llc -filetype=obj hello.ll -o hello.o
clang hello.o -o hello
./hello
```

---

## Docker Build Environment

The Docker image provides a reproducible build environment with resource limits
to prevent runaway allocations from crashing the host OS.

### Image contents

| Tool | Version | Purpose |
|------|---------|---------|
| LLVM | 22 | Backend: `llc`, `clang`, `lld`, `opt` |
| Go | 1.25 | Stage0 bootstrap compiler (velac0) |
| Bazel | 9.0.0 | Build system (via Bazelisk) |
| Python | 3 | Bazel Starlark tooling |

### Resource limits

Docker's `--memory` flag caps physical RAM. The entrypoint also applies:

| Limit | Default | Purpose |
|-------|---------|---------|
| `VELA_ULIMIT_NPROC` | 2048 | Max processes (prevents fork bombs) |
| `VELA_ULIMIT_NOFILE` | 8192 | Open file descriptors (Bazel + LLVM need many) |
| `VELA_ULIMIT_VMEM` | 0 (disabled) | Virtual memory in KB (disabled for Bazel JVM) |

```bash
# Override limits
docker run --rm --memory=16g --cpus=12 \
  -e VELA_ULIMIT_NPROC=4096 \
  -e VELA_ULIMIT_NOFILE=16384 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=
```

> **Warning**: Do not set `VELA_ULIMIT_VMEM` when running Bazel — its JVM
> needs large virtual address space for thread stacks. Use Docker's `--memory`
> flag for physical RAM limits instead.

### Platform support

| Platform | Host arch | Docker `--platform` | Status |
|----------|-----------|---------------------|--------|
| macOS ARM64 | native | — | ✅ Primary dev |
| Linux ARM64 | OrbStack/Docker | `linux/arm64` | ✅ Verified |
| Linux x86-64 | Docker | `linux/amd64` | ✅ Image ready |

---

## Project Structure

```
vela/
├── bootstrap/
│   ├── stage0/              # Go bootstrap compiler (velac0)
│   ├── stage1/              # Self-hosting compiler in Vela (velac1)
│   │   └── stdlib0/         # Stage1 runtime (.ll files)
│   └── stage2/              # Production compiler (velac2)
│       ├── src/             # Vela source files
│       └── runtime/         # Stage2 runtime + LLVM C API shims
├── docs/
│   ├── DEC/                 # Design Decision documents (131 DECs)
│   └── stage2/              # Stage2 planning & tech debt tracking
├── docker/                  # Docker build environment
│   ├── Dockerfile           # Image definition
│   ├── docker-entrypoint.sh # Resource limit entrypoint
│   └── buildbarn/           # Remote Build Execution config
├── bazel/                   # Bazel rules and toolchains
│   ├── rules_vela/          # Custom Vela build rules
│   └── toolchains/          # LLVM toolchain definitions
├── .agents/                 # AI agent skill definitions
│   ├── skills/              # Language spec, orchestrator
│   └── stage2/              # Worker/reviewer instructions
├── linter/                  # Vela linter (Go)
└── tmp/                     # Scratch files (gitignored, never commit)
```

---

## Design Philosophy

1. **Local Reasoning** — Any code block is understandable without global context
2. **Explicit Over Implicit** — Allocation, I/O, mutation are syntactically visible
3. **Flat Composition** — Structs + traits, no inheritance hierarchies
4. **No Undefined Behavior** — Every operation has defined semantics

See [docs/DEC/overview.md](docs/DEC/overview.md) for the full rationale.

---

## Documentation

| Document | Description |
|----------|-------------|
| [DEC Index](docs/DEC/INDEX.md) | Master index of all 131 design decisions |
| [Language Spec](.agents/skills/vela-language/SKILL.md) | Complete syntax & semantics reference |
| [Compiler Architecture](docs/DEC/compiler.md) | Pipeline stages, LLVM mapping |
| [Bootstrap Plan](bootstrap/BOOTSTRAP.md) | Three-stage bootstrap strategy |
| [Stage2 Execution](docs/stage2/EXECUTION_PLAN.md) | Stage2 implementation roadmap |
| [Tech Debt](docs/stage2/TECH_DEBT.md) | Known issues and priorities |

---

## License

Dual-licensed under [MIT](LICENSE-MIT) and [Apache 2.0](LICENSE-APACHE-2.0).
