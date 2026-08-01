# Stage 2 — Near-Production Compiler

## Document Index

| Document | Purpose |
|----------|---------|
| **[STATUS.md](STATUS.md)** | **Start here.** Current status, unfinished work, TOC for all docs. |
| [OVERVIEW.md](OVERVIEW.md) | Architecture vision, stage2/stage3 relationship, design constraints |
| [SOURCE_TREE.md](SOURCE_TREE.md) | Compiler source tree and stdlib layout |
| [TARGETS.md](TARGETS.md) | Target platforms (8-bit to 64-bit), runtime profiles, allocator tiers |
| [FEATURES.md](FEATURES.md) | Complete DEC feature matrix with prioritization and milestones |
| [TOOLCHAIN.md](TOOLCHAIN.md) | vela commands, build pipeline, module management, RBE |
| [STDLIB.md](STDLIB.md) | Standard library design, tiers, and extension modules |
| [TESTING.md](TESTING.md) | Test strategy, corner cases, verification methodology |
| [SECURITY.md](SECURITY.md) | Security features, sandboxing, IPC, FFI isolation |
| [STAGE3_DEFERRED.md](STAGE3_DEFERRED.md) | Features deferred to stage3 with extension points |
| [BOOTSTRAP_STAGES.md](BOOTSTRAP_STAGES.md) | Stage2.1 bootstrap ladder, compat layer, self-hosting plan |
| [SEEDLESS_BOOTSTRAP_PLAN.md](SEEDLESS_BOOTSTRAP_PLAN.md) | Seedless bootstrap design (Phase A–E complete) |
| [SELFHOST_ROADMAP.md](SELFHOST_ROADMAP.md) | Self-host completion roadmap |
| [TECH_DEBT.md](TECH_DEBT.md) | Known tech debt, priorities, bootstrap completion plan |
| [ROADMAP.md](ROADMAP.md) | Unified roadmap aggregating all sub-docs |
| [PREEXISTING_FAILURES_TODO.md](PREEXISTING_FAILURES_TODO.md) | Pre-existing test failure investigation & fix plan |
| [JSON_IMPROVEMENT_PLAN.md](JSON_IMPROVEMENT_PLAN.md) | JSON perf + Go-style struct tags (J1–J8) |
| [J7_GENERIC_LIST_PLAN.md](J7_GENERIC_LIST_PLAN.md) | Generic `impl<T> JsonSerializable for List<T>` |
| [ASYNC_LOWERING_DESIGN.md](ASYNC_LOWERING_DESIGN.md) | Async HIR→codegen lowering design |
| [WORKAROUNDS.md](WORKAROUNDS.md) | Catalog of 18 velac1 workarounds with resolution stages |
| [EXECUTION_PLAN.md](EXECUTION_PLAN.md) | Agent orchestration, task decomposition, escalation, verification gates |
| [TASKS.md](TASKS.md) | Persistent task checklist — 82 tasks across M0–M10 |
| [BRIDGE_ELIMINATION.md](BRIDGE_ELIMINATION.md) | Plan to retire the bridge/ overlay |
| [PLUGGABLE_COMPONENTS_PLAN.md](PLUGGABLE_COMPONENTS_PLAN.md) | Pluggable `choice` components (DEC-075/134/122) |

## Stage Relationship

```
stage0 (Go)        → compiles → stage1 (Vela Subset 0)
stage1 (Subset 0)  → compiles → stage2 (Vela Subset 1, with workarounds)
stage2 (Subset 1)  → compiles → stage2.1 (workarounds removed, compat swap)
stage2.1           → compiles → stage2.1 (self-hosts, triple verified)
stage2.1 + LLVM    → compiles → velac (production, full Vela)
stage3              = stage2.1 codebase + new modules (GPU, JS, safety-critical, UEFI)
```

Stage2 is the **long-lived compiler codebase**. Stage3 is not a rewrite —
it adds backend modules, analysis passes, and specialized features to the
same source tree.
