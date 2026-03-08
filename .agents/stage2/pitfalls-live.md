# Stage 2 — Live Pitfalls (Auto-Updated)

> This file is **append-only** during implementation. New pitfalls are added
> as they are discovered through build failures and review findings.
> At milestone boundaries, entries are consolidated into `pitfalls.md`.

---

## How This Works

1. **Post-struggle**: When a build/fix cycle reveals a new velac1 limitation
   or coding pattern issue, the orchestrator appends an entry here.
2. **Post-review**: When a reviewer flags a bug class that workers should
   avoid, it gets recorded here too.
3. **Worker prompts**: Include both `pitfalls.md` (static) and
   `pitfalls-live.md` (this file) — workers see the latest known issues.
4. **Consolidation**: At each milestone gate, merge confirmed entries into
   `pitfalls.md` and reset this file.

Entry format:
```
### P-LIVE-NNN: <short title>
- **Discovered**: <task-id>, <date>
- **Symptom**: What went wrong (error message, crash, etc.)
- **Root cause**: Why it happened
- **Fix**: What to do instead
- **Source**: struggle | review
```

---

## Entries

### P-LIVE-001: No `!` boolean negation operator in velac1
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected expression` parse error from velac1
- **Root cause**: velac1 does not implement the `!` prefix operator for boolean negation. Writing `if !changed {` or `assert(!result)` causes a parse failure.
- **Fix**: Use explicit comparison: `if changed == false {`, `assert(result == false)`. For positive checks, just use `if changed {` or `assert(result)`.
- **Source**: struggle (3 build cycles)

### P-LIVE-002: Multi-line fn params must start on same line as fn name
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` parse errors from velac1 — one per multi-line function definition
- **Root cause**: velac1's parser expects the first parameter to appear on the same line as `fn name(`. The style `fn name(\n    param1,\n    param2\n)` is not supported.
- **Fix**: Always put at least the first param on the `fn` line:
  ```
  // WRONG — velac1 rejects this
  fn process(
      body: &MirBody,
      cfg: &CfgInfo
  ) Result {

  // CORRECT — first param on same line
  fn process(body: &MirBody, cfg: &CfgInfo,
             num_locals: u64) Result {
  ```
- **Source**: struggle (4 build cycles)

### P-LIVE-003: Trailing comma on last fn parameter before `)` on new line
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` or `expected expression` parse error
- **Root cause**: velac1 does not allow a trailing comma after the last parameter when `)` appears on the next line. E.g., `lifetimes: &LifetimeResult,\n) RetType {` fails.
- **Fix**: Remove trailing comma from last parameter: `lifetimes: &LifetimeResult\n) RetType {`. Or better: keep everything on fewer lines per P-LIVE-002.
- **Source**: struggle (2 build cycles)

### P-LIVE-004: Missing comma between fn parameters causes confusing errors
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` deep inside function body (misleading location)
- **Root cause**: When a comma is missing between two function parameters in a multi-line signature, velac1's error recovery produces errors far from the actual problem.
- **Fix**: Always double-check parameter lists for missing commas, especially in multi-line signatures. Prefer single-line or two-line signatures.
- **Source**: struggle

### P-LIVE-005: `as` type cast syntax not supported
- **Discovered**: m3-mir-builder, 2026-03-08
- **Symptom**: `expected newline` parse error on `0 as u64`
- **Root cause**: velac1 does not implement the `as` cast operator.
- **Fix**: Use typed variable declarations instead: `var x: u64 = 0` rather than `var x = 0 as u64`.
- **Source**: struggle (prior session, confirmed this session)
