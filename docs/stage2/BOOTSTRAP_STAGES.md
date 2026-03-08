# Stage 2.1 — Bootstrap Ladder and Compatibility Layer

**Purpose:** Plan the stage2 → stage2.1 transition where the compiler,
currently compiled by velac1 (stage1), recompiles itself with velac2
(stage2) to eliminate velac1 workarounds while sharing most source code.

---

## 1. Bootstrap Ladder

```
stage0 (Go)          → compiles →  stage1/velac1  (Vela Subset 0)
stage1/velac1        → compiles →  stage2/velac2  (Vela Subset 1 + workarounds)
stage2/velac2        → compiles →  stage2.1/velac2.1  (Vela Subset 1, workarounds removed)
stage2.1/velac2.1    → compiles →  stage2.1/velac2.1  (self-hosts, triple verified)
stage2.1 + LLVM API  → compiles →  velac (production binary)
```

### What Each Stage Adds

| Stage | Compiler | Compiled By | Key Capability |
|-------|----------|-------------|----------------|
| stage0 | velac0 | Go | Parse + text IR (bootstrap seed) |
| stage1 | velac1 | velac0 | Self-hosting subset compiler |
| stage2 | velac2 | velac1 | Near-production, with workarounds |
| **stage2.1** | **velac2.1** | **velac2** | **Workarounds removed, proper module system** |
| production | velac | velac2.1 | LLVM C API, optimization, all targets |

### Why Stage2.1 Exists

Stage2 compiled by velac1 inherits 18 workarounds (see WORKAROUNDS.md)
caused by velac1's limitations: broken string comparison, no index
assignment, no module system, no pointer types, etc. These workarounds:

1. **Add code duplication** — `set_u64()` copied across 3 files
2. **Reduce performance** — O(n) list rebuild instead of O(1) index set
3. **Block features** — borrow checker stubs, limited FFI
4. **Increase build complexity** — declaration injection in build.sh
5. **Prevent proper error messages** — shims hide real types

Stage2.1 is NOT a rewrite. It is the same source tree with a
**compatibility layer swapped** and workaround code replaced.

---

## 2. Source Sharing Strategy

### Design: Compat Shim Layer

Stage2 and stage2.1 share ~90% of source files unchanged. The remaining
~10% differ only in workaround patterns. We handle this with a
**compatibility module** that abstracts the differences.

```
src/
├── compat/
│   ├── compat_s1.vl      # velac1-era implementations (stage2)
│   └── compat_s2.vl      # native implementations (stage2.1)
├── ... (shared source files)
```

### Compat Module API

Both `compat_s1.vl` and `compat_s2.vl` export identical function signatures:

```vela
// String comparison
pub fn string_equal(a: string, b: string) bool

// List mutation
pub fn list_set_u64(list: &List<u64>, index: i64, value: u64) List<u64>
pub fn list_set_bool(list: &List<bool>, index: i64, value: bool) List<bool>

// Type casting
pub fn to_u64(val: i64) u64
pub fn to_i64(val: u64) i64
```

**stage2 (compat_s1.vl):**
```vela
pub fn string_equal(a: string, b: string) bool {
    return str_eq(a, b)  // runtime byte comparison
}

pub fn list_set_u64(list: &List<u64>, index: i64, value: u64) List<u64> {
    var result = List<u64>.new()
    for i in 0..list.len() {
        if i == index { result.push(value) }
        else { result.push(list[i]) }
    }
    return result
}
```

**stage2.1 (compat_s2.vl):**
```vela
pub fn string_equal(a: string, b: string) bool {
    return a == b  // native value comparison
}

pub fn list_set_u64(list: &List<u64>, index: i64, value: u64) List<u64> {
    list[index] = value  // native index assignment
    return list
}
```

### Build Script Selection

```bash
# build.sh
if [ "${VELA_STAGE}" = "2.1" ]; then
    COMPAT_FILE="src/compat/compat_s2.vl"
else
    COMPAT_FILE="src/compat/compat_s1.vl"
fi
# Compile compat file as "compat/compat" module
```

### Files That Change Between Stages

Most files remain identical. The compat layer absorbs the differences
for W-001 (strings), W-002 (index assignment), and W-006 (casts).

For larger structural workarounds, we use **file variants**:

| Workaround | Strategy | stage2 file | stage2.1 file |
|------------|----------|-------------|---------------|
| W-005 (build.sh injection) | Build script | build.sh (with injection) | build.sh (without) |
| W-004 (runtime shims) | Gradual removal | shims still present | shims removed per-file |
| W-012 (borrow stubs) | File variant | mir/borrow.vl | mir/borrow_v2.vl |
| W-003 (u64 pointers) | Gradual typing | u64 handles | typed pointers |

---

## 3. Migration Process

### Step 1: Prepare Compat Layer (before stage2.1 build)

1. Create `src/compat/compat_s1.vl` — extract all `str_eq()`,
   `set_u64()`, `set_bool()` into a single compat module
2. Create `src/compat/compat_s2.vl` — identical API, native implementations
3. Update all source files to call compat functions instead of
   inlining workarounds
4. Verify stage2 still builds and passes all tests with compat layer

### Step 2: Build Stage2.1 (first attempt)

```bash
# Use velac2 (stage2) to compile stage2.1
export VELA_STAGE=2.1
cd bootstrap/stage2
bash build_s21.sh   # variant build script
```

**Expected issues:**
- velac2 may not yet support all features needed for compat_s2.vl
  (e.g., index assignment). In that case, stage2.1 uses compat_s1.vl
  initially and upgrades feature-by-feature.

### Step 3: Incremental Feature Upgrade

For each workaround (W-001 through W-018), in priority order:

1. Verify velac2 supports the needed feature
2. If yes: switch to compat_s2.vl implementation for that feature
3. If no: keep compat_s1.vl; the feature is deferred to next iteration
4. Build and test after each change

### Step 4: Self-Hosting Verification

```bash
# Triple build: velac2.1 must compile itself identically
velac2  source/ → velac2.1_A
velac2.1_A source/ → velac2.1_B
diff velac2.1_A velac2.1_B    # must be identical
```

### Step 5: Remove Compat Layer

Once stage2.1 self-hosts successfully:
1. Inline all compat_s2.vl functions directly into call sites
2. Remove compat_s1.vl
3. Remove file variants (keep only _v2 versions)
4. Simplify build.sh (remove injection phase)
5. Final triple-build verification

---

## 4. Build Infrastructure

### build_s21.sh (stage2.1 build script)

Differences from stage2 build.sh:

1. **No declaration injection phase** — velac2 has proper module imports
2. **compat_s2.vl** selected instead of compat_s1.vl
3. **Link against libLLVM** — stage2.1 uses LLVM C API directly
4. **File variant selection** — picks _v2 files where available

```bash
#!/bin/bash
# build_s21.sh — Build stage2.1 using velac2

COMPILER="../stage2/velac2"   # stage2 compiler
COMPAT="src/compat/compat_s2.vl"

# Phase 1: Compile all .vl → .ll (velac2 handles imports)
for src in "${STAGE21_SOURCES[@]}"; do
    ${COMPILER} "src/${src}.vl" > "build/${src//\//_}.ll"
done

# Phase 2: .ll → .o (no injection needed — velac2 resolves imports)
for ll in build/*.ll; do
    llc -filetype=obj "${ll}" -o "${ll%.ll}.o"
done

# Phase 3: Link with LLVM
LLVM_LIBS=$(llvm-config --libs core analysis native)
clang build/*.o -o velac2.1 -lc ${LLVM_LIBS}
```

### Directory Layout

```
bootstrap/
├── stage1/           # velac1 (unchanged)
├── stage2/           # compiled by velac1 (current)
│   ├── src/
│   │   ├── compat/
│   │   │   ├── compat_s1.vl    # velac1 workaround implementations
│   │   │   └── compat_s2.vl    # native implementations
│   │   ├── codegen/
│   │   ├── checker/
│   │   └── ...
│   ├── build.sh      # stage2 build (with injection)
│   └── build_s21.sh  # stage2.1 build (without injection)
├── tests/            # shared test suite
└── stage2.1/         # (optional) separate output directory
    └── velac2.1      # built binary
```

---

## 5. Verification Gates

### Gate 1: Compat Layer Neutral

stage2 + compat_s1.vl produces identical binary to current stage2.
All 40 regression tests pass.

### Gate 2: Stage2.1 Builds

velac2 successfully compiles stage2.1 source tree (with compat_s2.vl).
The resulting velac2.1 binary starts and processes basic input.

### Gate 3: Stage2.1 Passes Tests

velac2.1 passes all 40+ regression tests with output matching velac2.

### Gate 4: Self-Hosting

velac2.1 compiles itself (triple build). Binary diff of successive
builds matches.

### Gate 5: LLVM API Integration

velac2.1 with `-Wl,-lLLVM` link successfully calls LLVM C API
functions. Produces `.o` files directly (no llc shelling out).

---

## 6. Timeline Relationship to Milestones

| Milestone | Depends On | Stage2.1 Relevance |
|-----------|------------|-------------------|
| M4 (LLVM API) | — | API wrappers work in both stage2 and stage2.1 |
| M5 (Codegen) | M4 | Text IR path for stage2; LLVM API for stage2.1 |
| M6 (Stdlib) | M5 | Same stdlib, different allocator backends |
| M7 (Toolchain) | M6 | Build commands work for both |
| M8 (Optimization) | M7 | Available only in stage2.1 (needs LLVM API) |
| M9 (Security) | M8 | Same source, more features in stage2.1 |
| M10 (Self-host) | M9 | **Stage2.1 IS the self-hosting milestone** |

### Recommended Integration Point

Insert stage2.1 compat layer creation **after M4 completes** (LLVM API
wrappers in place) and **before M5 starts** (codegen migration). This way:

1. M4 creates the LLVM API wrapper layer
2. Compat layer is added (non-breaking change to stage2)
3. M5 codegen migration works on both stage2 and stage2.1
4. Stage2.1 first build attempted during M5
5. Self-hosting verified during M10

---

## 7. Risk Mitigation

### Risk: velac2 cannot compile compat_s2.vl

**Mitigation:** Start with compat_s1.vl for ALL features. Upgrade
one feature at a time. If string `==` doesn't work in velac2,
keep `str_eq()` in stage2.1 initially.

### Risk: Triple build divergence

**Mitigation:** Use `-emit-llvm` to diff textual IR between successive
builds. Binary differences may come from address layout; IR should be
structurally identical.

### Risk: LLVM API not available on all platforms

**Mitigation:** Keep text IR emission as fallback. Stage2.1 works in
two modes: text IR (portable) and LLVM API (performance). Platform
selection at build time.

### Risk: Source divergence between stage2 and stage2.1

**Mitigation:** Compat layer is the ONLY point of divergence. All other
files are shared. CI runs both build paths. Any source change must pass
both builds.
