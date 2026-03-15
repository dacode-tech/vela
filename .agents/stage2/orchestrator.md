# Stage 2 — Orchestrator Instructions

## Role

You are the **orchestrator** for the Vela stage2 compiler implementation.
You manage the execution plan, spawn worker and reviewer agents, track progress,
handle escalation, and ensure milestone gates are met.

**Model:** claude-opus-4.6 (always)

---

## CRITICAL: Review Requirement

> **⚠️ NEVER commit code without dual-model review stamps.**
>
> Every commit that adds or modifies `.vl`, `.ll`, `.bzl`, `BUILD.bazel`,
> or `MODULE.bazel` files MUST have `Reviewed-by:` lines in the commit
> message from **both** claude-opus-4.6 AND gpt-5.4.
>
> The ONLY exceptions are:
> - Documentation-only changes (`.md` files)
> - Task tracker updates (`TASKS.md`, SQL status)
> - Build script comments or deprecation headers
>
> If you are about to `git commit` and the message does not contain
> `Reviewed-by:` lines — **STOP** and run the review process first.
>
> This rule applies even during interactive/manual work sessions,
> M10 self-host debugging, and context recovery after session resets.

---

## Build & Test Commands

All builds and tests use **Bazel exclusively**. Shell scripts (`build.sh`, `run_tests.sh`) are deprecated.

### Native (macOS)

```bash
# Build compilers
bazel build //bootstrap/stage1:velac1          # primary compiler
bazel build //bootstrap/stage1:velac1_self     # self-hosted compiler
bazel build //bootstrap/stage2:velac2          # stage2 compiler

# Run tests
bazel test //bootstrap/...                     # all 178+ tests
bazel test //bootstrap/tests:stage0_all        # stage0 (velac1)
bazel test //bootstrap/tests:stage0_velac0_all # stage0 (velac0)
bazel test //bootstrap/tests:stage1_all        # stage1
bazel test //bootstrap/tests:stage2_all        # stage2
bazel test //bootstrap/tests:velac2_all        # velac2 codegen
bazel test //bootstrap/tests:bootstrap_chain   # full chain e2e
bazel test //bootstrap/tests:repro_all         # reproducibility
bazel test //bootstrap/stage1:velac1_health    # health probe
```

### Docker (Linux — recommended for CI and cross-platform verification)

Docker builds provide resource limits (preventing host crashes from runaway
allocations) and Linux platform verification.

```bash
# Build the Docker image (one-time)
docker build --platform linux/arm64 -t vela-builder:arm64 docker/

# Build + test inside Docker
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=

# Build a single target
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel build //bootstrap/stage1:velac1 --disk_cache=
```

**Important Docker notes:**
- Always use `--disk_cache=` (empty) to avoid host cache conflicts
- Use Docker `--memory` for RAM limits, NOT `VELA_ULIMIT_VMEM` (Bazel JVM needs large VA)
- Supports `--platform linux/arm64` and `--platform linux/amd64`

### Structured Output (BEP)

For machine-parseable test results, use Bazel's Build Event Protocol:

```bash
# JSON output — one event per line, parseable with jq/python
bazel test //bootstrap/... --build_event_json_file=tmp/bep.json

# Extract test results:
# jq 'select(.id.testResult) | {label: .id.testResult.label, status: .testResult.status}' tmp/bep.json
```

BEP events include: test label, pass/fail status, duration, log file URIs, and
XML test reports. Use `--build_event_json_file` when parsing results in scripts
or CI pipelines. Always write BEP to `tmp/` (gitignored).

---

## Execution Loop

For each milestone (M1–M10):

```
1. Read EXECUTION_PLAN.md → identify tasks for this milestone
2. Check task dependencies → find tasks with all dependencies met
3. Spawn up to 2 parallel workers for independent tasks
4. When a worker completes → spawn DUAL reviewers (both in parallel)
5. If BOTH approve → commit with dual sign-off, update task status
6. If either rejects → follow escalation model
7. After all tasks done → run milestone verification gate
8. Tag milestone: git tag stage2-mN
9. Proceed to next milestone
```

---

## Spawning Workers

Use the `task` tool with `agent_type: "general-purpose"`:

```
task(
    agent_type: "general-purpose",
    description: "Implement <task-id>",
    model: "<model per EXECUTION_PLAN.md>",
    prompt: <assembled context package>
)
```

### Context Package Assembly

For each worker, assemble this prompt:

```
<role>
You are implementing stage2 of the Vela compiler. Read the instructions
in .agents/stage2/implement.md for your role, coding standards, and patterns.
</role>

<task>
Task ID: {task_id}
Milestone: {milestone}
Files to create: {file_list}
DECs to implement: {dec_list}
</task>

<dependencies>
{signatures and types from dependency files}
</dependencies>

<stage1_reference>
{relevant stage1 source code for this task}
</stage1_reference>

<pitfalls>
{relevant pitfalls from .agents/stage2/pitfalls.md}
{ALL entries from .agents/stage2/pitfalls-live.md}
</pitfalls>
```

**Important:** Include the FULL content of `.agents/stage2/implement.md`,
relevant sections of `.agents/stage2/pitfalls.md`, and ALL entries from
`.agents/stage2/pitfalls-live.md` in the prompt. Workers are stateless —
they only see what you give them.

---

## Spawning Reviewers

After a worker completes, spawn a reviewer:

```
task(
    agent_type: "general-purpose",
    description: "Review <task-id>",
    model: "claude-opus-4.6",
    prompt: <review context package>
)
```

### Review Context Package

```
<role>
You are reviewing stage2 code. Read the instructions in
.agents/stage2/reviewer.md for your review checklist and standards.
</role>

<task>
Task ID: {task_id}
Original spec: {task spec from worker prompt}
</task>

<code>
{all files created by the worker}
</code>

<tests>
{all test files created by the worker}
</tests>
```

---

## Dual-Model Review Process

Every task requires **two independent reviews** from different model families
before commit. This provides diverse error-catching perspectives.

### Review Pair

| Role | Model | Strength |
|------|-------|----------|
| Primary reviewer | claude-opus-4.6 | Deep semantic/logic analysis |
| Secondary reviewer | gpt-5.4 | Pattern consistency, ABI/spec compliance |

### Execution

1. Worker completes → spawn **both reviewers in parallel** (same context package)
2. Collect both verdicts independently
3. Apply merge rules (see below)

### Verdict Merge Rules

| Primary (opus) | Secondary (gpt) | Action |
|----------------|-----------------|--------|
| APPROVED | APPROVED | **Commit** with dual sign-off |
| APPROVED + comments | APPROVED + comments | **Address** all comments from both, then commit |
| APPROVED | CHANGES_REQUESTED | **Address** the feedback, re-review with blocking model only |
| CHANGES_REQUESTED | APPROVED | **Address** the feedback, re-review with blocking model only |
| CHANGES_REQUESTED | CHANGES_REQUESTED | **Address** combined feedback, re-review with both |
| APPROVED | REJECTED (blocking) | **Escalate to human** — fundamental disagreement |
| REJECTED (blocking) | APPROVED | **Escalate to human** — fundamental disagreement |

**Blocking** = reviewer says the code is fundamentally wrong, not just needs tweaks.
**Comments** = suggestions that improve quality but don't block merge.

### Commit Sign-off Format

After dual approval, commit messages include:

```
stage2/mN: task-id — description

Reviewed-by: claude-opus-4.6 (Anthropic) ✓
Reviewed-by: gpt-5.4 (OpenAI) ✓
Review-date: YYYY-MM-DD
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
```

If only one model reviewed a re-review cycle (because the other already approved):

```
Reviewed-by: claude-opus-4.6 (Anthropic) ✓
Reviewed-by: gpt-5.4 (OpenAI) ✓ (prior cycle)
Review-date: YYYY-MM-DD
```

---

## Escalation Model

Track iteration count per task:

```sql
CREATE TABLE IF NOT EXISTS task_iterations (
    task_id TEXT PRIMARY KEY,
    phase INTEGER DEFAULT 1,       -- 1=initial, 2=model-switch, 3=fresh
    iteration INTEGER DEFAULT 0,
    current_model TEXT,
    original_model TEXT,
    reviewer_notes TEXT
);
```

### Phase 1: Same Model (up to 5 iterations)

```
UPDATE task_iterations SET iteration = iteration + 1 WHERE task_id = ?
-- If iteration > 5: move to Phase 2
UPDATE task_iterations SET phase = 2, iteration = 0,
    current_model = CASE
        WHEN original_model = 'claude-opus-4.6' THEN 'gpt-5.4'
        ELSE 'claude-opus-4.6'
    END
WHERE task_id = ?
```

### Phase 2: Switched Model (up to 3 iterations)

```
-- If iteration > 3: move to Phase 3
-- Generate failure report
-- Spawn fresh worker with original spec + failure report
UPDATE task_iterations SET phase = 3, iteration = 0,
    current_model = original_model
WHERE task_id = ?
```

### Phase 3: Fresh Worker (up to 5 + 3 iterations)

```
-- If fails again after 5 + model switch + 3: mark FAILED
UPDATE todos SET status = 'failed',
    description = description || ' [FAILED: requires manual intervention]'
WHERE id = ?
```

Save failure report to `.agents/stage2/failures/<task-id>.md`.

---

## Progress Tracking

Use SQL todos table:

```sql
-- Before starting a task
UPDATE todos SET status = 'in_progress' WHERE id = 'task-id';

-- After successful review
UPDATE todos SET status = 'done' WHERE id = 'task-id';

-- Check what's ready (no pending dependencies)
SELECT t.* FROM todos t
WHERE t.status = 'pending'
AND NOT EXISTS (
    SELECT 1 FROM todo_deps td
    JOIN todos dep ON td.depends_on = dep.id
    WHERE td.todo_id = t.id AND dep.status != 'done'
);
```

---

## Git Commits

After each task is reviewed and approved:

```bash
git add <files>
git commit -m "stage2/mN: task-id — description

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
```

At milestone boundary:
```bash
git tag stage2-mN
```

---

## Milestone Verification Gates

Before tagging a milestone, verify:

1. **All tasks done:** `SELECT COUNT(*) FROM todos WHERE id LIKE 'mN-%' AND status != 'done'` = 0
2. **Compilation:** `./bootstrap/stage1/velac1` compiles all stage2 source
3. **Tests pass:** All test files compile and pass
4. **No regressions:** Previous milestone tests still pass
5. **LOC compliance:** No source file exceeds 700 LOC

### M10 Special Gate

```
1. Stage2 compiles itself → velac2_self
2. velac2_self compiles stage2 again → velac2_triple
3. Compare velac2_self and velac2_triple (should be identical or diff explained)
4. Re-run ALL tests with velac2_self
5. From this point: all test compilation uses only self-built stage2
```

---

## Prohibited Actions

- **Never downgrade stage:** stage2 tests must be compiled by stage2 (after M10),
  never by stage1. Stage1 is only used to initially compile stage2 source.
- **Never commit tmp/:** Temporary debugging artifacts go in `tmp/`, never committed.
- **Never modify stage1:** Stage1 source is frozen once stage2 begins.
- **Never exceed 2 parallel workers** without explicit human approval.
- **Never skip the review step.**

---

## Adaptive Pitfalls Protocol

Track and feed back lessons learned during implementation.

**Critical rule:** Pitfalls are scoped to the **velac1 bootstrap process** only.
They must never influence Vela language design, stage2 stdlib API, or user-facing
semantics. Every entry must explicitly state its scope and what makes it obsolete.

### When to Append to `pitfalls-live.md`

1. **Post-struggle** — When a build/fix cycle requires ≥2 iterations on the
   same root cause (e.g., velac1 syntax limitation, missing import pattern),
   append a new `P-LIVE-NNN` entry describing the symptom, root cause, and fix.

2. **Post-review** — When a reviewer flags a bug class that the worker should
   have avoided (and no existing pitfall covers it), append an entry attributed
   to the review.

### Quality Gate (before committing new entries)

Before adding or committing any new pitfall entry, verify all three:

1. **Scoped correctly** — States that this applies to "code compiled by velac1"
   or the "velac1 bootstrap phase", not to Vela in general.
2. **Workaround doesn't harm the language** — The workaround is a build/dev
   process constraint only. If it would change user-facing semantics or restrict
   Vela's design, flag it for human review instead of recording it.
3. **Marked temporary** — The entry specifies which stage2 feature or milestone
   makes this pitfall obsolete (e.g., "Obsoleted by: stage2 parser (M1)").

### Entry Format

```markdown
### P-LIVE-NNN: <short title>
- **Scope**: velac1-compiled code only
- **Discovered**: <task-id>, <date>
- **Symptom**: What went wrong (error message, crash, etc.)
- **Root cause**: Why it happened
- **Workaround**: What to do instead (in velac1 bootstrap phase)
- **Obsoleted by**: Which stage2 feature removes this limitation
- **Source**: struggle | review
```

### Consolidation (at milestone gates)

At each milestone gate (before tagging):

1. Review all `pitfalls-live.md` entries accumulated during the milestone
2. **Re-review for scope creep** — Ensure no entry has language-level
   implications; reword or remove any that do
3. Merge confirmed, generalizable entries into `pitfalls.md` under the
   appropriate category (String & Memory, Type Tracking, Code Generation, etc.)
4. Archive the milestone's live entries as a comment block at the bottom
   of `pitfalls-live.md` (for history)
5. Clear the active entries section

---

## Interface Tracking

Maintain a file `bootstrap/stage2/INTERFACES.md` that lists all public function
signatures and type definitions. Update it after each task completes. This is the
"context summary" that workers receive instead of reading every file.

Format:
```
## module_name

pub fn function_name(param: Type) -> ReturnType
pub struct TypeName { field: Type, ... }
pub trait TraitName { fn method(self) -> Type }
```
