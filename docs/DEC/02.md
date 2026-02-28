# Compiler-assisted measured boot and rewriting UEFI in a safer language

**A compiler that understands the measured boot model could close the three biggest gaps in firmware security today: unmeasured code execution, architectural isolation failures, and memory corruption vulnerabilities that have enabled every major UEFI bootkit since 2020.** The Vela programming language, targeting LLVM IR for bare-metal UEFI, is positioned to address all three simultaneously — something no existing approach achieves. EDK2's C-based reference implementation has accumulated over 60 CVEs since 2020, with roughly **60–70% traceable to memory unsafety** and the remainder to architectural design flaws that memory safety alone cannot fix. Meanwhile, the measured boot chain — UEFI's primary integrity mechanism — contains structural gaps where code executes without ever being measured into a TPM, and no tool today can statically verify measurement completeness. This report maps the full landscape: TPM measurement mechanics, compiler opportunities, the vulnerability record, bootkit techniques, and what existing Rust/SPARK firmware efforts have learned.

---

## How TPM measured boot actually works at the register level

The entire measured boot architecture rests on a single cryptographic primitive: the **PCR extend operation**. Each of the TPM's 24 Platform Configuration Registers stores a hash digest (20 bytes for SHA-1, 32 bytes for SHA-256). The only permitted mutation is extend: `PCR_new = Hash(PCR_old || digest)`. Because cryptographic hashes are irreversible, the final PCR value is an unforgeable summary of every measurement extended into it, in exact order. PCRs 0–15 cannot be reset; they accumulate measurements from power-on until the next platform reset.

The TCG PC Client Platform Firmware Profile Specification (v1.06 Rev 52, December 2023) defines a precise allocation scheme. **PCR 0** records firmware code — the Static Root of Trust for Measurement (SRTM) version identifier, all firmware volumes, the Intel Boot Guard ACM, and FSP binaries. **PCR 1** holds firmware configuration data such as CPU microcode, SMBIOS tables, and setup variables. **PCR 2** captures third-party code including external PCI Option ROM PE/COFF images. **PCR 4** records OS boot loader code — the Windows Boot Manager or GRUB binary, always measured even from pre-measured firmware volumes. **PCR 7** is dedicated to Secure Boot policy: the `SecureBoot`, `PK`, `KEK`, `db`, and `dbx` variables are unconditionally measured with `EV_EFI_VARIABLE_DRIVER_CONFIG` events, and each specific `EFI_SIGNATURE_DATA` used to verify an image is measured as an `EV_EFI_VARIABLE_AUTHORITY` event. A useful mnemonic: even-numbered PCRs store code measurements, odd-numbered PCRs store configuration data.

The TCG event log accompanying these measurements uses a crypto-agile format (`TCG_PCR_EVENT2`) containing the PCR index, event type, one digest per active hash algorithm bank, and event-type-specific data. A critical subtlety: **only the PCR index and digests are verifiable** against actual TPM state. The event type and event data fields are informational hints that an attacker with memory access could modify without detection — a gap that matters for remote attestation scenarios.

PCRs 17–22 are reserved for Dynamic Root of Trust for Measurement (DRTM), initialized to all-ones (`0xFF...FF`) rather than all-zeros, and are used exclusively by Intel TXT and AMD SKINIT late-launch mechanisms. These DRTM PCRs enable re-establishing trust without a full platform reset — a capability that matters for compilers targeting platforms with hardware-assisted measured boot.

---

## EDK2's measured boot implementation has structural measurement gaps

EDK2 implements measured boot through a layered architecture spanning two boot phases. **Tcg2Pei** runs during the PEI (Pre-EFI Initialization) phase: it initializes the TPM via `TPM2_Startup(CLEAR)`, measures the SRTM version string into PCR 0, and measures all firmware volumes via `MeasureFvImage()`. A notification callback (`FirmwareVolumeInfoPpiNotifyCallback`) fires whenever a new firmware volume is installed during PEI, automatically measuring it. **Tcg2Dxe** runs during the DXE phase: it installs the `EFI_TCG2_PROTOCOL`, measures Secure Boot variables into PCR 7 via `MeasureAllSecureVariables()`, and handles the `EV_SEPARATOR` events that demarcate pre-boot from post-boot measurements.

For PE/COFF image measurement, EDK2 uses `DxeTpm2MeasureBootLib`, which hooks into `EFI_SECURITY2_ARCH_PROTOCOL.FileAuthentication()`. This fires automatically whenever DxeCore dispatches any PE image. The logic distinguishes three cases: drivers from unmeasured firmware volumes go to PCR 2, applications from any source go to PCR 4, and drivers from already-measured firmware volumes are skipped (since the FV-level measurement covers them). Images are measured before relocation, using the raw PE/COFF bytes.

Despite this seemingly comprehensive design, **at least ten structural gaps exist**:

First, CPU microcode updates are not measured by default — EDK2's documentation explicitly states that "the current EDK II does not provide an example in the CPU module" and leaves this to platform-specific code. Second, non-host firmware (Intel ME, AMD PSP) measurement is entirely OEM-dependent with no reference implementation. Third, SMBIOS measurement requires platform-specific policy to exclude dynamic fields, and most platforms omit it entirely. Fourth, individual SMM drivers loaded into SMRAM receive no PE-image-granularity measurement beyond the FV-level hash — a significant gap given SMM's ring -2 privilege. Fifth, ACPI table measurement ordering is enforced only by coding convention, not by the framework — a measurement after runtime patching would capture dynamic data, invalidating attestation.

Perhaps most concerning, **Binarly's "Missing Mitigations" research** (2024) found that only **9.38%** of analyzed firmware correctly sets NX memory protection policy, stack canaries were explicitly disabled in EDK2's reference toolchain definitions until February 2025, and CET/CFI is implemented only for SMM — meaning measured DXE code runs in a nearly unprotected execution environment. The measurements prove which code loaded, but cannot prove the code ran without being corrupted in memory.

---

## A compiler could close the measurement gap, generate manifests, and verify completeness

The largest unexploited opportunity in firmware security lies between the mature TCG specification layer and the primitive toolchain layer. Three compiler capabilities would transform measured boot from a best-effort mechanism to a verified property.

**Static analysis for measurement completeness.** The "measurement gap" — code that executes but was never measured — is a documented real-world problem. GRUB2's own manual warns that it "will not measure its own core.img" and recommends building the TPM module into core.img to avoid a gap. Star Lab's analysis found that directly booting a Linux kernel as an EFI image with an initramfs results in "a UEFI Secure Boot system in which the initramfs is NOT measured." A compiler with dataflow analysis capabilities could model this precisely: code-loading functions (`LoadImage()`, firmware volume installation) are taint sources, execution transfer points are taint sinks, and `TPM2_PCR_Extend()` calls are required propagators. Any path from "load" to "execute" that bypasses "measure" would trigger a compile-time error. No published tool performs this analysis today, though the IFDS (Interprocedural Finite Distributive Subset) framework for taint analysis and LLVM's existing sanitizer infrastructure provide the necessary theoretical and practical foundations.

A Vela-specific approach could go further with its type system. An `Unmeasured<Module>` type consumed by `tpm_extend()` to produce a `Measured<Module>` type, where only `Measured<Module>` can be passed to an `execute()` function, would make measurement completeness a compile-time invariant rather than a runtime hope. This mirrors how Rust's ownership system prevents use-after-free — the compiler simply refuses to generate code where unmeasured modules reach execution points.

**Compile-time Reference Integrity Manifest generation.** The TCG RIM (Reference Integrity Manifest) Information Model v1.1 (April 2024) defines how firmware manufacturers produce signed manifests describing expected measurements. The TCG PC Client FIM specification mandates that platform manufacturers SHALL provide RIMs. Yet today, RIM generation is a manual, error-prone process disconnected from the build system. A compiler that produces UEFI PE/COFF binaries already knows the exact binary layout, section hashes, and module graph. It could automatically generate SWID/CoSWID-compliant RIM files as build artifacts, simulate the PCR extend chain to produce expected PCR values, and sign the manifest with the vendor's key. EDK2's `FspManifestTool` demonstrates a prototype of this for Intel FSP binaries, and systemd's `pcrlock` (merged 2024) consumes `.pcrlock` JSON files describing expected measurements. The fwupd project has requested (#6318) that firmware vendors supply expected PCR measurements alongside firmware updates. **A compiler-integrated approach would make this automatic and authoritative** — the RIM would be a guaranteed byproduct of compilation, not a separate artifact that might drift from the actual binary.

**DICE (Device Identifier Composition Engine) integration.** TCG DICE provides a hardware root of trust where each firmware layer derives a Compound Device Identifier from the previous layer's secret and the current layer's measurement: `CDI = KDF(UDS, hash(first_mutable_code))`. This layered derivation model maps naturally to compiler concepts — each compiled firmware module could be assigned a DICE layer, and the compiler could pre-compute expected CDI chains. Android deploys DICE in production today, where "any change to any firmware image results in a new unique identifier for that stage and every stage thereafter."

---

## Hardware measured boot varies radically across architectures

Each hardware platform imposes distinct requirements on compilers targeting measured boot, and understanding these constraints is essential for Vela's multi-target strategy.

**Intel TXT** uses `GETSEC[SENTER]` to establish a Dynamic Root of Trust for Measurement. The CPU authenticates a vendor-signed ACM (Authenticated Code Module), measures it into PCR 17, then transfers control to the Measured Launch Environment (MLE). The MLE header — containing a UUID, entry point, capability bits, and memory bounds — must be embedded at a specific, locatable offset in the binary. All MLE pages must be 4KB-aligned, page tables must follow strict breadth-first increasing physical address ordering, and the measured region must be deterministic (no relocations). The active Linux TrenchBoot patches embed this header directly in the kernel's `kernel_info` section via linker script, demonstrating the kind of toolchain integration Vela would need.

**AMD SKINIT** is architecturally simpler. The `SKINIT` instruction takes a physical address in EAX, enables 64KB of DEV (Device Exclusion Vector) protection from that address, transmits the Secure Loader (SL) image to the TPM for hashing, sets ESP to `SLB_base + 65536`, and jumps to the entry point. The constraint is severe: **the entire Secure Loader must fit in 64KB** including code, data, and stack, with the first four bytes rigidly defined as a 16-bit entry offset and 16-bit measured size. AMD SEV-SNP extends this to VM-level attestation, where `SNP_LAUNCH_UPDATE` computes a launch measurement over encrypted guest memory and initial vCPU state, signed by a per-chip VCEK key.

**ARM Trusted Firmware-A** implements SRTM across its boot stages: BL1 (immutable ROM) acts as the root of trust and measures BL2, which then measures BL31/BL32/BL33. Measurement backends are pluggable — discrete TPM over SPI, TCG event log in memory, ARM's Runtime Security Engine, or DICE Protection Environment. ARM CCA (Confidential Compute Architecture) in Armv9-A introduces Realm isolation with compound attestation tokens containing both platform measurements (signed by the platform attestation key) and realm measurements (signed by the realm attestation key), encoded in CBOR/COSE per the IETF draft.

**RISC-V Keystone** uses PMP (Physical Memory Protection) for isolation. The zeroth-stage bootloader (tamper-proof ROM) measures the Security Monitor, generates a fresh attestation key pair, and signs the measurement with a hardware-visible device secret. Each enclave then gets a PMP entry blocking all non-enclave access. The Security Monitor is remarkably small (~2K LoC + 5K crypto) — demonstrating that minimal TCB firmware is achievable.

For Vela, the universal compiler requirements across all platforms are: **deterministic output** (no timestamps, no randomization in measured components), custom linker scripts placing headers and entry points at precise offsets, clean measurement boundaries with no extraneous data leaking into measured regions, and reproducible builds as a prerequisite for attestation.

---

## EDK2's vulnerability record reveals systemic C-language failures

Between 2020 and 2025, EDK2 and UEFI implementations accumulated a devastating catalog of vulnerabilities. The pattern is unmistakable: C's lack of memory safety is the dominant root cause.

**PixieFail** (January 2024, Quarkslab) exposed nine CVEs in EDK2's NetworkPkg TCP/IP stack used for PXE boot. CVE-2023-45230 and CVE-2023-45234/35 are buffer overflows in DHCPv6 client processing — a long Server ID option or DNS Servers option overflows a fixed buffer, giving an adjacent-network attacker remote code execution. Quarkslab noted exploitation was "straightforward" because **EDK2 deploys no stack cookies and no ASLR**. CVE-2023-45229 is an integer underflow in IA_NA/IA_TA option processing. These are textbook C memory safety failures.

**LogoFAIL** (December 2023, Binarly) found ~24 vulnerabilities in BMP/JPEG/PNG/GIF image parsers embedded in firmware from AMI, Insyde, and Phoenix. Heap-based buffer overflows in image decompression allow code execution during the DXE phase, before Secure Boot verification completes. Binarly's fuzzer found crashes "after running just for a few seconds," concluding that "none of these image parsers were ever tested by IBVs or OEMs." The attack bypasses Secure Boot, Intel Boot Guard, and AMD Hardware-Validated Boot — an attacker simply places a crafted image on the EFI System Partition.

**SMM callout vulnerabilities** represent the most dangerous class. CVE-2021-38578 is an integer underflow in SmmEntryPoint CommBuffer validation. AMD-specific SMM callouts (CVE-2023-20558/59, CVE-2021-26317) allow SMM handlers to call `gBS->LocateProtocol()` — retrieving function pointers from OS-visible memory, giving an attacker ring 0→ring -2 escalation. CVE-2025-3770 (2025) enables SMM privilege escalation through premature MCE enabling.

**NVRAM variable parsing** follows a persistent antipattern: `gRT->GetVariable()` uses an IN/OUT `DataSize` parameter that callers routinely fail to re-validate. CVE-2022-34400 (Dell) allocated a 1-byte stack buffer, then wrote an attacker-controlled NVRAM variable of arbitrary size, overwriting the return address. **This exact pattern recurs across Dell, Lenovo, Intel, Insyde, AMI, and HP firmware** — the unsafe API design practically invites the bug.

**PKfail** (CVE-2024-8105, July 2024) revealed that ~900 device models shipped with AMI test Platform Keys marked "DO NOT TRUST" — with the private key material leaked on GitHub, enabling complete Secure Boot bypass on **8–10% of firmware in Binarly's dataset**. This is a supply chain failure, not a memory safety bug, but it illustrates how the complexity of UEFI's trust model creates failure modes that a simpler, compiler-verified approach could avoid.

The TPM measurement code itself is not immune: CVE-2022-36763 is a heap buffer overflow in `Tcg2MeasureGptTable()`, and CVE-2022-36764 is a heap overflow in `Tcg2MeasurePeImage()` — the very functions responsible for ensuring boot integrity contain memory corruption bugs that could undermine the measurements they produce.

---

## Every major UEFI bootkit exploits architectural weaknesses that memory safety alone cannot fix

The bootkit landscape reveals a consistent pattern: attackers exploit UEFI's flat, unprivileged execution model where all DXE drivers share a single address space with writable global function pointer tables.

**BlackLotus** (2022–2023) is the first in-the-wild bootkit bypassing Secure Boot on fully patched Windows 11, sold for $5,000 on underground forums. It exploits CVE-2022-21894 using a Bring Your Own Vulnerable Binary technique — bringing legitimate but vulnerable Microsoft-signed boot loaders that were patched but never revoked in the DBX. After exploitation, it enrolls an attacker certificate into MokList (a boot-services-only NVRAM variable), then subsequent boots use the legitimate `shim` to load the self-signed bootkit. It disables BitLocker, HVCI, and Windows Defender in sequence.

**MoonBounce** (2021, APT41/Winnti) and **CosmicStrand** (2016–2022, Chinese-speaking actor) are SPI flash firmware implants — they modify DXE drivers stored in non-volatile flash on the motherboard, surviving OS reinstalls and hard drive replacement. MoonBounce patches the CORE_DXE component itself, setting inline hooks on `AllocatePool`, `CreateEventEx`, and `ExitBootServices` in the Boot Services Table. CosmicStrand modifies the CSMCORE DXE driver. Both exploit the same architectural weakness: **the Boot Services Table is a mutable global function pointer table in writable memory** with no access control. Any DXE driver — legitimate or malicious — can overwrite any function pointer.

**ESPecter** (2012–2021) and **FinSpy** (2021) modify the Windows Boot Manager on the EFI System Partition. ESPecter adds a new PE section to `bootmgfw.efi` and patches `BmFwVerifySelfIntegrity` to always return success. FinSpy replaces the boot manager entirely.

**Bootkitty** (November 2024), the first Linux UEFI bootkit, hooks `EFI_SECURITY2_ARCH_PROTOCOL` and `EFI_SECURITY_ARCH_PROTOCOL` to bypass Secure Boot verification, then patches GRUB functions and the Linux kernel's `module_sig_check`. Binarly found it exploits LogoFAIL (CVE-2023-40238) to inject rogue certificates via tampered BMP files.

The critical analysis: **memory safety would prevent roughly half of the enabling vulnerabilities** (the buffer overflows behind CVE-2022-21894, LogoFAIL, PixieFail) but would not prevent Boot Services Table hooking (MoonBounce, CosmicStrand), ESP file replacement (FinSpy, ESPecter), MOK enrollment abuse (BlackLotus), or SPI flash writes. These require **capability-based isolation** — where DXE drivers cannot modify the system table, cannot access other drivers' memory, and cannot write to flash without explicit authorization. This is precisely the gap Vela's language-level capabilities could fill.

---

## EDK2's architecture is the root problem, not just its implementation language

The DXE Foundation creates a global, mutable, untyped environment that defeats security at a fundamental level. The Handle Database is "global and accessible by any executable UEFI image," with services that "do not distinguish handle types." Protocols are cast from `VOID**` with no compile-time type checking. A Dell patent (US2020/0287981) actually proposed adding access control to the protocol database — acknowledging the problem without solving it.

The Boot Services Table vulnerability is architectural: as the CIA's Vault 7 documentation noted, "Because the ExitBootServices service can be found by getting its pointer from the global EFI_BOOT_SERVICES table, hooking the ExitBootServices call is trivial. When you're running in UEFI, that EFI_BOOT_SERVICES table isn't protected by anything, so you can just write directly to it."

For SMM, the compiler opportunity is precise. A type system distinguishing `SmramPtr<T>` from `SystemPtr<T>` would make SMM callouts a compile-time error. An SMI handler typed to accept only `SmramPtr<T>` parameters would reject `gBS` (typed as `SystemPtr<EFI_BOOT_SERVICES>`) at compilation. CommBuffer validation could be enforced through a `ValidatedBuffer<T>` wrapper type — raw CommBuffer data must pass through a validation function before any pointer dereference. This is not speculative: it directly mirrors how Rust's ownership system prevents use-after-free, but applied to the SMRAM/system-memory trust boundary.

For Secure Boot, algebraic data types with exhaustive pattern matching would prevent the fallback-to-insecure logic errors found in CVE-2025-2296 (where verification failure falls back to a legacy loader instead of halting). Instead of returning `EFI_STATUS` (an integer that callers can silently ignore), a verification function returning `Result<Verified<Image>, VerificationError>` would force every caller to handle both cases explicitly.

---

## Existing safe-language firmware efforts validate the approach but reveal hard problems

**oreboot** ("coreboot without the C") is a Rust-based firmware project with ~1,700 GitHub stars that boots Linux on SiFive Unleashed, Beagle-V, and QEMU targets (x86, RISC-V, ARM). It enforces a simplified driver model with five operations (`init`, `pread`, `pwrite`, `ctl`, `status`) and requires all support packages to be open source. The project demonstrates that Rust's borrow checker works for firmware — eliminating buffer overflows and use-after-free — but cannot escape the x86 binary blob problem (Intel FSP/AMD AGESA are proprietary and must be consumed as-is).

**Google rewrote Android's pVM firmware in Rust** for Android 14, replacing a U-Boot (C) base that had "numerous security vulnerabilities" from out-of-bounds memory access and integer underflow. The Rust binary was ~460KB versus ~220KB for C, though with more functionality. Google's team documented key challenges: **MMIO breaks safe Rust's assumptions** about program-owned memory, page table manipulation has program-global safety implications resisting clean encapsulation, and interrupt handlers need shared mutable state that can't use locks. These are the hard problems any firmware language must solve.

**NVIDIA adopted SPARK** (Ada's formally-verified subset) for security-critical firmware on GPU-adjacent RISC-V cores — now exceeding **1 billion shipped cores** — and presented at DEF CON 33 (2025) on proving absence of overflows, out-of-range memory accesses, and other vulnerability classes. SPARK's five-level assurance model (Stone through Platinum) allows incremental adoption, and its hybrid verification approach mixes proven SPARK code with tested C at well-defined boundaries.

The **µEFI paper** (USENIX ATC '25, Shanghai Jiao Tong University) proposes the first isolation framework for existing UEFI firmware, sandboxing DXE modules in separate address spaces using page tables with only **1.91% boot overhead**. It works with unmodified existing binaries — a critical advantage for backward compatibility. However, it provides no intra-module protection against memory corruption, and its hardware-level isolation is coarser than what a type system can achieve.

The **uefi-rs crate** ecosystem provides safe Rust wrappers for UEFI APIs with type-safe protocol access. A notable design: Boot Services access is represented as a type that becomes `None` after `ExitBootServices()`, preventing the temporal safety violation of calling Boot Services after they've been torn down. Rust UEFI targets were promoted to Tier 2 in November 2022.

Research from UCSD ("Rewrite it in Rust Considered Harmful?") warns that FFI boundaries between safe and unsafe code are a major vulnerability source in incrementally-ported codebases — **93.8% of embedded C codebases** fail automated C-to-Rust translation. Google's recommendation: replace parsers processing untrusted external input first, use thin Rust shims that translate between existing C APIs and Rust implementations, and accept that the transition is incremental.

---

## What Vela uniquely offers at the intersection of compiler and firmware security

The synthesis across all research streams points to a specific, novel contribution that Vela is positioned to make. No existing tool or language addresses all three critical firmware security problems simultaneously:

**Problem 1: Measurement completeness is unverified.** EDK2 relies on coding convention and manual placement of `TpmMeasureAndLogData()` calls. The GRUB measurement gap, the unmeasured initramfs, and the absent CPU microcode measurements demonstrate that humans routinely miss measurement points. Vela's compiler, targeting LLVM IR with full visibility into the module graph, could perform interprocedural taint analysis treating code-loading as sources, execution as sinks, and TPM extend as required sanitizers — rejecting any binary with an unmeasured execution path. The `Unmeasured<T>` → `Measured<T>` type transformation would make this a first-class language property.

**Problem 2: Inter-module isolation is absent.** UEFI's flat execution model enables MoonBounce, CosmicStrand, and Bootkitty. µEFI addresses this with hardware page tables at 1.91% overhead. Vela could address it at the language level through capability-based module boundaries — each driver receives typed capability tokens for the specific protocols and services it may access, and the compiler rejects any access outside the granted capabilities. This provides finer-grained isolation than hardware pages (per-protocol rather than per-module) with zero runtime overhead for correctly-typed code.

**Problem 3: SMM/SMRAM trust boundaries are unenforced.** Every SMM callout vulnerability follows the same pattern: SMM code dereferences a pointer into system memory. Branded pointer types (`SmramPtr<T>` vs `SystemPtr<T>`) would make this a type error. The compiler would reject any SMM handler that attempts to call through a system-memory function pointer, eliminating the entire vulnerability class at compilation rather than relying on runtime checks or code review.

Beyond these three, the compiler's knowledge of exact binary layout enables automatic RIM generation as a build artifact, automatic DICE layer assignment based on the module dependency graph, and pre-computed expected PCR values for remote attestation — transforming measured boot from a firmware feature that must be manually orchestrated into a compiler-guaranteed property of every build.

---

## Conclusion

The firmware security landscape in 2025 presents a clear verdict: EDK2's C-based, architecturally flat, globally-mutable design has produced a steady stream of exploitable vulnerabilities that enable nation-state bootkits and commodity attack tools alike. The measured boot mechanism designed to detect these compromises contains its own structural gaps — unmeasured code paths, unverified measurement completeness, and manual reference value management.

Vela's opportunity is not merely to rewrite EDK2 in a memory-safe language — Rust and SPARK are already proving that memory safety works for firmware. The distinctive contribution is the **compiler-assisted security architecture**: static verification of measurement completeness through taint analysis and type-level measurement tracking, automatic Reference Integrity Manifest generation from build artifacts, branded pointer types that make SMM callouts and cross-domain trust violations into compile-time errors, and capability-based module isolation that prevents Boot Services Table hooking without hardware overhead.

The key insight from µEFI's 1.91% overhead result is that isolation is cheap enough to deploy. The key insight from NVIDIA's billion-SPARK-core deployment is that formal methods scale industrially. The key insight from Google's pVM Rust rewrite is that firmware can be made memory-safe incrementally. Vela's unique position — a language with an effect system, capability-based security, and LLVM IR targeting for bare-metal UEFI — lets it combine all three insights into a single toolchain where measured boot integrity, memory safety, and architectural isolation are not separate features but emergent properties of well-typed code.
