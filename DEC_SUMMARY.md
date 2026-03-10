# Vela DEC Documents Summary

## Quick Status

| DEC | Topic | File Loc | Status | Implementation |
|-----|-------|----------|--------|-----------------|
| DEC-069 | Supply-Chain Security | 22.md:386-467 | PROPOSED | Lockfile checksums integrated ✅; Signatures/transparency TBD ❌ |
| DEC-070 | Namespace Verification | 22.md:468-515 | PROPOSED | @namespace format in manifest ✅; DNS/SCM verification TBD ❌ |
| DEC-074 | BOM/Version Catalogs | 22.md:622-688 | PROPOSED | Manifest format ready ✅; Catalog resolution TBD ❌ |
| DEC-025 | Trust Tiers & Audit | 04.md:1-380 | PROPOSED | Audit tooling completely missing ❌ |

**Audit Directory:** `bootstrap/stage2/src/tools/audit/` → **DOES NOT EXIST**

---

## 1. DEC-069: Supply-Chain Security

**Six Defense Layers:**

1. **Content-Addressed Storage** — Hash-based package identification
   ```
   Every version = hash(source) → append-only registry
   Clients reject mismatches against lockfile
   ```

2. **Threshold Signing** — Multi-key requirement
   ```toml
   required_signatures = 2
   keys = ["ed25519:alice...", "ed25519:bob...", "ed25519:carol..."]
   ```

3. **Transparency Log** (Sigstore/Go sumdb style)
   - Merkle tree of all publish events
   - Inclusion proofs prevent split-view attacks

4. **No Arbitrary Build Scripts**
   - Eliminates npm postinstall, Cargo build.rs attacks
   - Uses sandboxed generators (DEC-073)

5. **Dependency Verification File** (`vela.verify`)
   ```toml
   [trusted-keys]
   "@vela/*" = ["ed25519:vela_team_key..."]
   "@corp/*" = ["ed25519:corp_key..."]
   
   [trusted-hashes]
   "@legacy/compat@1.0.0" = "sha3-256:abc123..."
   ```
   - **Key scoping:** key for @vela/* doesn't trust @alice/*

6. **Update Diffing** — Show what changed before accepting
   ```
   $ vela update @vela/http
   0.9.3 → 0.9.4
     + 2 functions added
     ~ 1 function changed (non-breaking)
     Δ 47 lines across 3 files
     trust tier: safe (unchanged)
   ```

**Current Bootstrap Integration:**
- ✅ `Lockfile.entry_checksums` for content addressing
- ✅ `VendorOverride` with trusted hashes
- ✅ `MirrorConfig.verify_transparency` flag
- ❌ Signature verification
- ❌ Transparency log client

---

## 2. DEC-070: Namespace Verification & Anti-Typosquatting

**DNS-Verified Namespaces** (Maven Central's strongest model):

**Verification Methods:**
1. DNS TXT: `vela-verify=<token>` on example.com → `@example` namespace
2. SCM: Prove github.com/alice ownership → `@alice` namespace
3. Org: Registry admin grants → `@corp` namespace

**Ongoing Monitoring** (prevents MavenGate attack):
- Registry periodically re-validates DNS
- Domain expires/changes → namespace **frozen** (existing packages okay, new blocks)
- Maintainer notified of namespace loss

**Reserved Namespaces:**
- `@vela/*` — language team only
- `@std/*` — standard library extensions

**Anti-Typosquatting:**
- Rejects packages within edit distance 1 of popular packages
- Suggests similar packages with download counts
- Example: `@alice/jsn` → "did you mean @alice/json?"

**Current Bootstrap Integration:**
- ✅ All dependencies use `@namespace/package` format
- ✅ `validate_module_path()` enforces naming
- ❌ DNS/SCM verification
- ❌ Typosquatting checks

---

## 3. DEC-074: BOM / Version Catalogs

**Problem:** 15-200+ interdependent packages require version coordination.

**Solution:** Version Catalogs = constraint-only packages:

```toml
# @vela/web-platform's vela.mod
[project]
kind = "catalog"

[constraints]
@vela/http    = { require = "0.9.3" }
@vela/json    = { require = "1.2.0" }
@vela/tls     = { require = "1.8.1" }
# ... 200+ more tested together
```

**Consumer Usage:**
```toml
[deps]
@vela/http    = { catalog = "@vela/web-platform" }  # ← from catalog
@vela/json    = { catalog = "@vela/web-platform" }
@other/widget = "3.0.0"                              # ← standalone

[catalogs]
@vela/web-platform = "2026.1"
```

**Key Semantics (Gradle Platform model):**
- Importing catalog does NOT auto-add dependencies
- Only explicit entries in `[deps]` become dependencies
- Catalog only governs versions
- Default: `require`-strength (overridable)
- Enforced mode: `strictly`-strength (no transitive overrides)

**Success Examples:**
- Maven BOMs: Spring Boot manages 200+ dependencies
- Gradle Platforms: Industry standard
- Cargo: Has NO equivalent (Rust-analyzer needs 30+ crate coordination)

**Current Bootstrap Integration:**
- ✅ vela.mod manifest format ready
- ✅ Version resolution infrastructure (resolve.vl)
- ❌ Catalog kind recognition
- ❌ Catalog constraint resolution logic

---

## 4. DEC-025: Unified Trust Tiers & Security Audit Tooling

**Problem Solved:** Combine machine-analyzable tiers + human-auditable reasons into ONE system.

### Trust Hierarchy (Four Levels)

```
Level 0: Safe Vela
  No annotation. Compiler guarantees memory safety.

Level 1: @trust(internal)
  Vela stdlib internals. Arena, slice construction, transmute.
  
Level 2: @trust(syscall)
  OS syscalls. Platform layer (read, write, mmap, socket).
  
Level 3: @trust(ffi)
  Foreign code (C, C++, etc). Highest risk. Full security stack applies.
```

### Syntax: Tier + Reason

```vl
@trust(internal)
unsafe("constructing Bytes from arena pointer with known length") {
    Bytes.from_raw_parts(ptr, len)
}

@trust(syscall)
unsafe("linux read() syscall on validated fd") {
    syscall3(SYS_READ, fd.raw(), buf.ptr() as u64, buf.len() as u64)
}

@trust(ffi)
unsafe("libpng: png_decode reads from bounded input buffer") {
    png_decode(src.ptr(), src.len(), &mut out_ptr, &mut out_len)
}
```

### Module-Level Declarations

```vl
@module(trust_level: "ffi")
module png_wrapper

@capabilities(profile: "codec")
foreign "C" link("png") {
    fn png_decode(src: *const u8, len: u64, ...) -> i32
}

pub fn decode(data: &Bytes, arena: &Arena) -> Result<Image> {
    const ffi_arena = Arena.new_ffi(size: 4.mb())
    defer ffi_arena.destroy()
    
    @trust(ffi)
    unsafe("png_decode: src valid, output to ffi_arena") {
        png_decode(data.ptr(), data.len(), &mut out_ptr, &mut out_len)
    }
    
    return Ok(Image.from_raw(arena, out_ptr, out_len))
}
```

### Compiler Enforcement

1. **Tier Containment:** Lower tiers cannot call higher tiers without escalation
2. **Module-Level Trust:** Declares which tiers module can use
3. **Tier-Specific Operations:**
   - `@trust(internal)`: raw pointers, transmute, arena ops
   - `@trust(syscall)`: inline asm, syscalls, registers
   - `@trust(ffi)`: foreign calls, FFI pointer passing

### Security Layers Applied by Tier

```
                    Layer 1  Layer 2  Layer 3  Layer 4
                    (Harden) (FFI)    (Sandbox)(Isolate)
Safe Vela             ✅      n/a      n/a      n/a
@trust(internal)      ✅      n/a      n/a      n/a
@trust(syscall)       ✅      n/a      n/a      n/a
@trust(ffi)           ✅      ✅       ✅*      ✅*
                                         (* opt-in)
```

**KEY:** Only `@trust(ffi)` triggers full security stack (DEC-036–040).

### Audit Tooling (PLANNED, NOT IMPLEMENTED)

**Command 1: Trust Tier Summary**
```shell
$ vela audit --security

Trust Tier Summary:
  @trust(internal)  │ 23 blocks │ all in std/
  @trust(syscall)   │ 8 blocks  │ all in std/sys/
  @trust(ffi)       │ 11 blocks │ src/png.vela, src/db.vela, src/net.vela

⚠ 2 @trust(ffi) blocks found outside foreign wrapper modules
  src/legacy.vela:42 — consider moving to a wrapper module
```

**Command 2: Unsafe Reasons Report**
```shell
$ vela audit --unsafe-reasons

@trust(ffi) blocks:
  src/png.vela:42    │ "libpng: png_decode reads from bounded input buffer"
  src/db.vela:18     │ "sqlite3_open writes to db pointer"
  src/db.vela:31     │ "sqlite3_exec executes SQL on validated handle"

@trust(internal) blocks:
  std/bytes.vela:15  │ "constructing Bytes from arena pointer with known length"
  std/arena.vela:89  │ "bump pointer advance within arena bounds"
```

**Current Bootstrap Integration:**
- ❌ No audit tool exists
- ❌ No trust tier metadata in manifest
- ❌ No AST parser for annotations
- ✅ Lockfile checksums ready for FFI module tracking

---

## Bootstrap Implementation Status

**Location:** `/Users/mouse/RPM/vela/bootstrap/stage2/src/tools/mod/` (2,975 lines)

### Implemented Files

| File | Lines | DEC | Status |
|------|-------|-----|--------|
| manifest.vl | 497 | 064 | ✅ Manifest parsing & validation |
| lockfile.vl | 492 | 065 | ✅ Lockfile with checksums |
| resolve.vl | 486 | 066/067/068 | ✅ Version resolution |
| variant.vl | 500 | 068 | ✅ Variant-aware resolution |
| vendor.vl | 500 | 071 | ✅ Vendoring & mirroring |
| version.vl | 500 | 067 | ✅ Version semantics |
| **audit/** | — | 025 | ❌ **DOES NOT EXIST** |

### Key Data Structures

```vl
// Manifest (DEC-064)
pub struct Dependency {
    name: string
    version_req: string
    path: string
    git_url: string
    git_rev: string
    kind: DepKind
    features: List<string>
    optional: bool
}

pub struct ModuleManifest {
    module_path: string
    version: string
    vela_version: string
    description: string
    license: string
    authors: List<string>
    dependencies: List<string>
    dep_versions: List<string>
    dep_kinds: List<i64>
    dep_paths: List<string>
    build_target: string
    features: List<string>
    default_features: List<string>
}

// Lockfile (DEC-065) — DEC-069 integration point
pub struct LockEntry {
    name: string
    version: string
    checksum: string              ← DEC-069 content-addressed storage
    source: LockEntrySource
    source_url: string
    git_rev: string
    dependencies: List<string>
}

pub struct Lockfile {
    schema_version: i64
    vela_version: string
    entries: List<string>
    entry_versions: List<string>
    entry_checksums: List<string> ← DEC-069 verification
    entry_sources: List<i64>
    entry_urls: List<string>
    generated_at: string
    checksum: string
}

pub enum LockEntrySource {
    LockRegistry
    LockGit
    LockLocal
    LockVendored
}

// Vendor (DEC-071) — DEC-069 integration point
pub struct VendorEntry {
    package_name: string
    version: string
    checksum: string              ← DEC-069 integrity check
    source_url: string
    local_path: string
    vendored: bool
}

pub struct VendorManifest {
    pkg_names: List<string>
    pkg_versions: List<string>
    pkg_checksums: List<string>
    pkg_source_urls: List<string>
    pkg_local_paths: List<string>
    pkg_vendored: List<i64>
    vendor_dir: string
    total_size: i64
    entry_count: i64
}

pub struct MirrorConfig {
    name: string
    url: string
    is_default: bool
    verify_transparency: bool     ← DEC-069 transparency log flag
}

pub struct RegistryPolicy {
    allow_registries: List<string>
    require_vendored: bool        ← DEC-071 supply-chain control
    allow_overrides: bool
    block_public: bool
}

pub struct VendorOverride {
    package_name: string
    local_path: string
    checksum: string              ← DEC-069 trusted hashes file
    reason: string
}

// Resolution (DEC-066/067/068)
pub struct DepRequirement {
    name: string
    version_spec: string
    resolution_strength: i64      // Require(0), Prefer(1), Strictly(2), Reject(3)
}

pub struct ResolutionResult {
    resolved: List<string>
    versions: List<string>
    checksums: List<string>       ← DEC-069 propagated
    conflicts: List<string>
    success: bool
}

// Variant (DEC-068) — capability-aware resolution
pub struct VariantSelection {
    package_name: string
    selected_variant: string
    selected_capabilities: List<string>
}

pub struct CapabilitySet {
    name: string
    required: List<string>
    forbidden: List<string>
}

// Version (DEC-067)
pub struct SemVer {
    major: i64
    minor: i64
    patch: i64
    prerelease: string
    build: string
}

pub struct VersionConstraint {
    name: string
    constraint: string
}
```

### Integration Points

**DEC-069 (Supply-Chain) ←→ Bootstrap:**
- ✅ `Lockfile.entry_checksums` — content addressing
- ✅ `VendorOverride` with checksums — trusted hashes file
- ✅ `MirrorConfig.verify_transparency` — transparency log support
- ✅ `ResolutionResult.checksums` — propagated through resolution
- ❌ Signature verification
- ❌ Threshold signing implementation
- ❌ Transparency log client

**DEC-070 (Namespaces) ←→ Bootstrap:**
- ✅ All deps use `@namespace/package` format
- ✅ `validate_module_path()` enforces naming
- ❌ DNS/SCM verification
- ❌ Typosquatting checks
- ❌ Ongoing domain monitoring

**DEC-074 (Catalogs) ←→ Bootstrap:**
- ✅ vela.mod manifest format ready
- ✅ Version resolution infrastructure
- ❌ Catalog kind recognition in parser
- ❌ Catalog constraint resolution
- ❌ Enforced vs. non-enforced modes

**DEC-025 (Audit) ←→ Bootstrap:**
- ❌ No audit tool
- ❌ No trust tier metadata
- ❌ No module-level declarations parsing
- ❌ No tier containment checking

---

## Recommended Next Steps

### For DEC-069 (Supply-Chain Security)
1. Implement threshold signature verification in lockfile validation
2. Add transparency log client (append-only Merkle tree verification)
3. Parse `vela.verify` trusted-keys and trusted-hashes files
4. Implement update diffing engine
5. Add signature key management

### For DEC-070 (Namespace Verification)
1. Add DNS TXT record verification during registration
2. Add SCM (GitHub/GitLab) ownership verification
3. Implement typosquatting similarity checker (edit distance)
4. Add registry-side domain monitoring job
5. Implement namespace freezing on domain expiry

### For DEC-074 (Version Catalogs)
1. Add `kind = "catalog"` variant to `DepKind` enum
2. Implement catalog resolution logic in resolve.vl
3. Add enforced vs. non-enforced catalog handling
4. Validate that catalog entries don't auto-add as dependencies
5. Implement transitive override checking

### For DEC-025 (Trust Tiers & Audit)
1. Create `bootstrap/stage2/src/tools/audit/` directory
2. Implement audit.vl with:
   - `TrustTierSummary` struct
   - `UnsafeReason` struct
   - `AuditReport` struct
   - `parse_trust_annotations()` function
   - `build_tier_summary()` function
   - `check_tier_containment()` function
   - `generate_security_report()` function
   - `generate_reasons_report()` function
3. Add `trust_level` field to `ModuleManifest`
4. Implement module-level declaration parsing
5. Add tier containment validation
6. Integrate with lint and doc tools

---

## File References

- **DEC Documents:** `/Users/mouse/RPM/vela/docs/DEC/`
  - DEC-069, 070, 074: `/Users/mouse/RPM/vela/docs/DEC/22.md`
  - DEC-025: `/Users/mouse/RPM/vela/docs/DEC/04.md`

- **Bootstrap Implementation:** `/Users/mouse/RPM/vela/bootstrap/stage2/src/tools/mod/`
  - manifest.vl, lockfile.vl, resolve.vl, variant.vl, vendor.vl, version.vl

- **Missing:** `/Users/mouse/RPM/vela/bootstrap/stage2/src/tools/audit/` ❌

