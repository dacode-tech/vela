# Vela Compiler Bootstrap

This directory contains the bootstrap compiler implementation plan and source code for building the Vela compiler from scratch.

## Strategy

```
Stage 0: Go bootstrap compiler (velac0)  — Go → LLVM IR text → native
Stage 1: Vela self-hosting compiler (velac1) — compiled by velac0, covers wider subset
Stage 2: Production compiler (velac)     — compiled by velac1, full language support
```

See [BOOTSTRAP.md](BOOTSTRAP.md) for the complete plan, syntax subsets, and rationale.

## Directory Structure (planned)

```
bootstrap/
├── BOOTSTRAP.md          # Full bootstrap plan and stage definitions
├── README.md             # This file
├── stage0/               # Go bootstrap compiler source
│   ├── cmd/velac0/       # Entry point
│   ├── lexer/            # Lexer for Vela subset
│   ├── parser/           # Parser for Vela subset
│   ├── types/            # Type checker
│   ├── codegen/          # LLVM IR text emitter
│   └── runtime/          # Minimal runtime (LLVM IR fragments)
├── stage1/               # Vela self-hosting compiler (written in Vela subset)
│   └── ...
└── stdlib0/              # Minimal standard library for bootstrap
    └── ...
```
