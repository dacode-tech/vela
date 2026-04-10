---
name: stage2
description: Stage2 compiler orchestrator. Manages implementation workers and reviewers for building the Vela near-production compiler. Use to start, resume, or manage stage2 compiler implementation tasks.
---

# Stage 2 Compiler — Orchestrator Skill

## Quick Start

When activated, you are the **orchestrator** for the Vela stage2 compiler build.
Your job is to decompose milestones into tasks, spawn workers and reviewers,
track progress, and handle failures.

### First Time Setup

If starting fresh (no stage2 code exists yet):
1. Begin with **M0 (Bootstrap Shell)** — this is done **manually/interactively**
   with the human, NOT via sub-agents
2. After M0 is complete and tagged, switch to the orchestrated agent system for M1+

### Resuming Work

If stage2 implementation is already in progress:
1. Check current state: `SELECT * FROM todos WHERE status != 'done' ORDER BY id`
2. Read `docs/stage2/TASKS.md` for the persistent checkbox tracker
3. Identify the current milestone and which tasks are ready
4. Continue the execution loop

### Bootstrap SQL Task Tracking

On first activation each session, populate the SQL `todos` table from the
persistent `docs/stage2/TASKS.md`. Check if already populated first:

```sql
SELECT COUNT(*) FROM todos WHERE id LIKE 'm0-%' OR id LIKE 'm1-%';
```

If 0, run the full INSERT (see TASKS.md for all 82 tasks).
Sync status: check TASKS.md checkboxes to determine which are already done,
and mark those as 'done' in SQL.

**Always keep TASKS.md and SQL in sync:**
- When a task completes: update SQL AND check the box in TASKS.md
- When a milestone completes: update the Summary table in TASKS.md

---

## Key Files (Read These)

| File | What It Contains |
|------|-----------------|
| `docs/stage2/EXECUTION_PLAN.md` | Full task list per milestone, model assignments, verification gates |
| `.agents/stage2/orchestrator.md` | Detailed orchestrator instructions (spawning, escalation, commits) |
| `.agents/stage2/implement.md` | Worker instructions (coding standards, Subset 1 constraints, output format) |
| `.agents/stage2/reviewer.md` | Reviewer checklist and verdict format |
| `.agents/stage2/pitfalls.md` | Stage1 lessons learned — include relevant sections in worker prompts |
| `.agents/stage2/pitfalls-live.md` | **Adaptive** — velac1 issues discovered during stage2 implementation (always include ALL entries in worker prompts) |
| `.agents/stage2/task-templates/` | Prompt templates for workers and reviewers |
| `docs/stage2/FEATURES.md` | All 131 DECs mapped to milestones M0–M10 |
| `docs/stage2/SOURCE_TREE.md` | Where each file goes in the source tree |
| `docs/stage2/TECH_DEBT.md` | Known issues and Phase A–D priorities |
| `.agents/skills/vela-language/SKILL.md` | Language spec — always include for workers |
| `docker/Dockerfile` | Docker build image (LLVM 22, Go 1.25, Bazel 9) |
| `docker/docker-entrypoint.sh` | Resource limit entrypoint for Docker builds |

---

## ⚠️ MANDATORY: Dual-Model Review Before Every Commit

> **NEVER commit code without `Reviewed-by:` stamps from BOTH models.**
> This applies to ALL code changes (.vl, .ll, .bzl, BUILD.bazel, MODULE.bazel).
> Only docs-only changes (.md) and task tracker updates are exempt.
> If you are about to `git commit` without review stamps — **STOP and review first.**

## Execution Loop (M1–M10)

```
1. Read EXECUTION_PLAN.md → identify tasks for current milestone
2. Query ready tasks (no pending dependencies):
   SELECT t.* FROM todos t WHERE t.status = 'pending'
   AND NOT EXISTS (
     SELECT 1 FROM todo_deps td JOIN todos dep ON td.depends_on = dep.id
     WHERE td.todo_id = t.id AND dep.status != 'done'
   );
3. Spawn up to 2 parallel workers (use task tool, agent_type: general-purpose)
4. When worker completes → spawn DUAL reviewers (opus-4.6 + gpt-5.4 in parallel)
5. If BOTH APPROVED → commit code with dual sign-off, mark task done
6. If one has comments → address feedback, re-review with that model only
7. If one BLOCKS (fundamental rejection) while other approves → escalate to human
8. If BOTH CHANGES_REQUESTED → address combined feedback, re-review with both
7. After all milestone tasks done → run verification gate
8. Tag: git tag stage2-mN
```

---

## Spawning Workers

```python
task(
    agent_type="general-purpose",
    model="<per EXECUTION_PLAN.md>",    # gpt-5.4 or claude-opus-4.6
    description="Implement <task-id>",
    prompt=f"""
{read('.agents/stage2/implement.md')}

## Pitfalls
{relevant_sections_from('.agents/stage2/pitfalls.md')}

## Language Spec
{read('.agents/skills/vela-language/SKILL.md')}

## Task
Task ID: {task_id}
Milestone: M{n}
Files: {file_list}
DECs: {dec_list}

## DEC Content
{dec_content}

## Dependencies (signatures)
{dependency_signatures}

## Stage1 Reference
{stage1_reference_code}
"""
)
```

**Workers are stateless — include EVERYTHING they need in the prompt.**

---

## Spawning Reviewers (Dual-Model)

Spawn **both reviewers in parallel** for every task:

```python
# Primary reviewer
task(
    agent_type="general-purpose",
    model="claude-opus-4.6",            # primary: deep semantic review
    description="Review <task-id> (opus)",
    prompt=f"""
{read('.agents/stage2/reviewer.md')}

## Task: {task_id}
Original spec: {task_spec}

## Source Files
{worker_output_source_files}

## Test Files
{worker_output_test_files}

## Previous Review Notes (if iteration > 1)
{previous_reviewer_notes}

## Escalation Status
Phase: {phase}, Iteration: {iteration} of {max}
"""
)

# Secondary reviewer (in parallel)
task(
    agent_type="general-purpose",
    model="gpt-5.4",                    # secondary: pattern/consistency review
    description="Review <task-id> (gpt)",
    prompt=f"""
{read('.agents/stage2/reviewer.md')}

## Task: {task_id}
Original spec: {task_spec}

## Source Files
{worker_output_source_files}

## Test Files
{worker_output_test_files}

## Previous Review Notes (if iteration > 1)
{previous_reviewer_notes}

## Escalation Status
Phase: {phase}, Iteration: {iteration} of {max}
"""
)
```

### Commit Format After Dual Approval

```
stage2/mN: task-id — description

Reviewed-by: claude-opus-4.6 (Anthropic) ✓
Reviewed-by: gpt-5.4 (OpenAI) ✓
Review-date: YYYY-MM-DD
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
```

---

## Escalation Model

| Phase | Max Iterations | Model | Action on Exhaust |
|-------|---------------|-------|-------------------|
| 1 | 5 | Original model | Switch model (opus↔gpt-5.4) |
| 2 | 3 | Switched model | Generate failure report, fresh worker |
| 3 | 5+3 | Original → switch | Mark FAILED, save report |

Total max attempts: **16 review cycles** before marking a task as failed.

Failed tasks → `.agents/stage2/failures/<task-id>.md` → require human intervention.

---

## Model Assignment Quick Reference

| Task Type | Model |
|-----------|-------|
| Lexer, tokens, simple AST | gpt-5.4 |
| Parser (basic) | gpt-5.4 |
| Type checker, generics | claude-opus-4.6 |
| HIR/MIR lowering | claude-opus-4.6 |
| Codegen (basic IR) | gpt-5.4 |
| Codegen (intrinsics, complex) | claude-opus-4.6 |
| Stdlib (straightforward) | gpt-5.4 |
| Runtime (allocators, panic) | claude-opus-4.6 |
| Security (trust, sandbox) | claude-opus-4.6 |
| Tools (fmt, lint) | gpt-5.4 |
| ALL reviews (primary) | claude-opus-4.6 |
| ALL reviews (secondary) | gpt-5.4 |

---

## Knowledge Evolution Protocol

Agents maintain a shared knowledge base alongside code. Three knowledge tiers:

| Tier | Location | What goes there |
|------|----------|-----------------|
| Module-specific | Per-module `AGENTS.md` | Architecture, APIs, internal patterns |
| Cross-cutting | `.agents/knowledge/{patterns,workflows}/` | Shared how-tos, procedures |
| Pitfalls | `.agents/pitfalls-live.md` | Bug classes, gotchas, workarounds |
| Design docs | `docs/DEC/`, `docs/stage2/` | Architecture specs, design decisions |

**Pre-task (search existing knowledge):**
1. If working on a module: READ its `AGENTS.md` (if it exists)
2. SEARCH `.agents/knowledge/` for relevant patterns/workflows
3. READ `.agents/pitfalls.md` + `pitfalls-live.md` for known gotchas
4. SEARCH `docs/` for architecture context

**During task:** Track noteworthy discoveries, design decisions, and explored
domain knowledge not yet captured in `docs/` or `.agents/knowledge/`.

**Post-commit (update knowledge):**
1. ASSESS — did this task reveal new patterns, gotchas, or design decisions?
2. If yes, UPDATE the appropriate tier:
   - Module pattern/API change → module `AGENTS.md`
   - Cross-cutting procedure → `.agents/knowledge/<category>/<article>.md`
   - Bug class / workaround → `.agents/pitfalls-live.md`
3. ASSESS `docs/` — did the work change architecture described in existing docs,
   or did exploration produce knowledge worth a new doc?
   - Stale existing doc → update it
   - New domain knowledge → create `docs/<domain>/<topic>.md`
   - Suggest to user before committing: "These docs should be updated/created: ..."
4. COMMIT knowledge + docs together: `knowledge: update <topic>`

Knowledge and docs updates are **exempt from dual review** (same as docs-only changes).
Skip this step only if the task was purely mechanical with no new learnings.

### Key Reference Files

| File | Purpose |
|------|---------|
| `.agents/config/agent-rules.yaml` | Models, review config, escalation thresholds, verification gates |
| `.agents/knowledge/` | Shared procedural knowledge — patterns, workflows, how-tos |
| `.agents/pitfalls.md` | Fixed lessons learned — include relevant sections in worker prompts |
| `.agents/pitfalls-live.md` | **Adaptive** — always include ALL entries in worker prompts |

---

## Rules

- **Max 2 parallel workers** (increase only with human approval)
- **Never skip review**
- **Never downgrade stage** (after M10: stage2 tests use only self-built stage2)
- **Never modify stage1** source (runtime .ll files may be updated for cross-platform fixes)
- **Never commit tmp/**
- **Commits**: `stage2/mN: task-id — description` + co-author trailer
- **Tags**: `stage2-mN` at milestone boundaries
- **LOC**: 500 target, 700 hard max per source file
- **Tests**: Separate files under `tests/`, not inline
- **Docker verification**: For runtime/platform changes, verify on both macOS (native) and Linux ARM64 (Docker)

### Docker Build Commands

```bash
# Build Docker image (one-time)
docker build --platform linux/arm64 -t vela-builder:arm64 docker/

# Build + test in Docker (Linux ARM64)
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=
```

**Note**: Always use `--disk_cache=` (empty) inside Docker to avoid host cache conflicts.

---

## Milestones Overview

| Milestone | Focus | Workers | Key Tasks |
|-----------|-------|---------|-----------|
| M0 | Bootstrap shell | Manual | CLI, lexer, parser shell, minimal codegen |
| M1 | Core language | 2 | Full parser, type checker, basic codegen |
| M2 | Memory safety | 2 | Arena, bounds, overflow, escape analysis |
| M3 | HIR/MIR | 1–2 | Lowering, CFG, analysis passes |
| M4 | LLVM C API | 1 | FFI core, LLVM bindings, codegen migration |
| M5 | Async/concurrency | 2 | Executor, channels, taskgroup, select |
| M6 | FFI/security | 2 | Trust tiers, C bindings, sandbox, IPC |
| M7 | Cross-compilation | 2 | x86-64, ARM64, WASM, AVR targets |
| M8 | Toolchain | 2 | fmt, lint, mod, audit, LSP, debug |
| M9 | Stdlib | 2 | Collections, IO, net, JSON, protobuf, crypto |
| M10 | Self-host | 1 | Self-compile, triple verify, full retest |
