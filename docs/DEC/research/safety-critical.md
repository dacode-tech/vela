# Safety-critical software across nine domains: bugs, standards, languages, and gaps

**Every major safety-critical domain — automotive, aerospace, medical, nuclear, railway, PLC, industrial, robotics, and real-time systems — converges on a strikingly similar set of language restrictions: no dynamic allocation, no recursion, bounded loops, deterministic execution, and explicit handling of every error path.** Yet no existing programming language enforces these restrictions by construction. C dominates through inertia and toolchain maturity despite 191+ forms of undefined behavior. Ada/SPARK offers the strongest formal verification story but suffers from a shrinking talent pool and limited ecosystem. Rust via Ferrocene is making rapid inroads with ISO 26262 ASIL D and IEC 61508 SIL 4 qualification, but its panic model, immature WCET tooling, and uncertified standard library remain serious obstacles. A substantial design space exists for a language that makes safety-critical constraints first-class rather than afterthought restrictions bolted on through external tools.

---

## Real-world failures reveal recurring software pathologies

The same categories of bugs recur across domains with devastating consequences. These are not exotic errors — they are predictable consequences of language-level weaknesses.

**Memory and type safety failures** drove the Therac-25 disaster (1985–87), where race conditions in PDP-11 assembly caused six massive radiation overdoses (**10,000–20,000 rads** delivered vs. ~200 rads intended), killing three patients. Hardware interlocks present in predecessor models had been replaced by software-only checks. The Ariane 5 Flight 501 loss (1996, **€500M**) stemmed from a 64-bit to 16-bit integer conversion overflow in Ada code — programmers had to *override the compiler's type checking* to force the dangerous conversion. Only 4 of 7 such conversions were protected, due to a CPU workload ceiling.

**Floating-point precision errors** killed 29 soldiers when a Patriot missile battery at Dhahran (1991) failed to intercept a Scud missile. The system had been running for **100 continuous hours**, accumulating a **0.34-second** rounding error from repeatedly multiplying time by 0.1 (which has no exact binary representation), shifting the tracking gate by 687 meters.

**Architectural and requirements failures** caused 346 deaths in the Boeing 737 MAX crashes (2018–19). MCAS relied on a **single angle-of-attack sensor** — a single point of failure. Its authority was increased from 0.6° to 2.5° of stabilizer movement without updating the safety analysis, and it could activate repeatedly. The safety analysis classified the worst case as "hazardous" rather than "catastrophic," which would have mandated dual-sensor redundancy. The Toyota unintended acceleration investigation by Barr Group found **81,514 MISRA-C violations**, a main throttle function with McCabe complexity of **146** (>50 is "untestable"), and over half of studied task deaths undetected by any failsafe.

**Priority inversion** caused repeated system resets on the Mars Pathfinder (1997). A low-priority meteorological task holding a shared mutex was preempted by a medium-priority communications task, indefinitely blocking a high-priority bus management task. The watchdog timer detected the stall and ordered full system resets. The fix — enabling priority inheritance via a boolean flag that had been deliberately turned off — was uploaded from Earth.

**Cybersecurity attacks on control systems** were demonstrated by Stuxnet (2010), which modified Siemens S7-300 PLC code at Iran's Natanz facility, destroying approximately **one-fifth of Iran's nuclear centrifuges** while replaying "normal" sensor data to operators. The Triton/TRISIS malware (2017) targeted Safety Instrumented Systems at a Saudi petrochemical plant — the first malware to attack safety-critical protection systems directly.

In railway, the Balasore electronic interlocking error (India, 2023) sent a train onto the wrong track, killing **288 people**. In medical devices, the FDA documented **537+ software-related recalls affecting 1.5M+ devices** between 2002–2010, with alarm fatigue causing an estimated **566 patient deaths** from 2005–2008 alone.

---

## Certification standards share a common hierarchy rooted in IEC 61508

All major safety-critical standards derive from or align with IEC 61508, creating a layered hierarchy with domain-specific adaptations. The core concept across all domains is **Safety Integrity Levels** — quantified targets for the probability of dangerous failure.

| Standard | Domain | Integrity Levels | Highest Level Requirements |
|----------|--------|-----------------|--------------------------|
| IEC 61508 | General functional safety | SIL 1–4 | PFDavg ≥10⁻⁵ to <10⁻⁴ |
| ISO 26262 | Automotive | ASIL A–D (+ QM) | MC/DC coverage, formal methods |
| DO-178C | Aerospace/avionics | DAL A–E | MC/DC, source-to-object traceability |
| IEC 62304 | Medical devices | Class A–C | Full lifecycle documentation |
| EN 50128 | Railway | SIL 0–4 | Formal methods strongly recommended |
| IEC 60880 | Nuclear (Class 1) | Category A functions | Extreme rigor, diverse redundancy |
| ISO 13849 | Machinery/robotics | PL a–e | Category 3–4 architectures |

At the highest integrity levels, all standards converge on requiring **MC/DC (Modified Condition/Decision Coverage)** for testing, **static analysis** for defect detection, and either recommend or require **formal methods** for verification. The structural coverage requirements escalate predictably: ISO 26262 ASIL D and DO-178C DAL A both require MC/DC; lower levels require only statement or branch coverage.

**Tool qualification** is required across all domains but uses different frameworks. ISO 26262 uses Tool Confidence Levels (TCL 1–3), DO-178C/DO-330 uses Tool Qualification Levels (TQL 1–5), and EN 50128 uses tool classes (T1–T3). Compilers are universally classified at the highest qualification level because miscompilation can silently introduce safety-critical defects. This makes **compiler qualification one of the most expensive and time-consuming aspects** of safety-critical development — each new compiler version technically requires re-qualification.

---

## Universal language restrictions follow a consistent pattern

Despite being specified independently by different standards bodies across decades, the programming language restrictions imposed across all nine domains converge on an almost identical set. This convergence reflects fundamental constraints of deterministic, analyzable, certifiable software.

**No dynamic memory allocation** is the most universal restriction. Every domain either prohibits or severely restricts `malloc`/`free` and equivalent operations. The reasons are consistent: non-deterministic execution time (depends on heap state), fragmentation in long-running systems (PLCs and medical devices may run for years), potential for memory leaks, and risk of allocation failure. MISRA C Rule 21.3 prohibits `malloc`, `realloc`, `calloc`, and `free` outright. ARINC 653 permits resource creation only during initialization. Safety PLCs allocate all memory statically at download time. IEC 60880 (nuclear) and DO-178C DAL A (aerospace) both require static memory analysis.

**No recursion** is prohibited by MISRA C Rule 17.2, all safety PLC standards, and aerospace/nuclear coding standards. Recursion makes stack usage analysis impossible or extremely conservative — aiT (the primary WCET analysis tool) requires users to manually specify upper bounds for all recursion depths. Stack overflow is a common source of embedded system crashes, and proving bounded stack usage is a certification requirement in all domains.

**All loops must have provably bounded iteration counts.** This enables termination proofs and WCET analysis. Unbounded loops make it impossible to guarantee that a task will complete within its deadline, violating the fundamental requirement of deterministic execution.

**No unhandled exceptions or panics.** ISO 26262 requires that all error paths be explicitly handled. DO-178C DAL A mandates that exception handlers either recover the system or transition to a defined safe state. In the railway domain, the fail-safe principle requires defaulting to the most restrictive state (red signal, stop train). In medical devices, faults must trigger alarms and graceful degradation rather than silent failure.

Additional restrictions commonly imposed include: limited pointer use (no pointer arithmetic in safety PLCs, restricted in MISRA C), no variable-length arrays, no `goto` (or severely restricted), mandatory `default` clauses in `switch` statements, and function length limits (~60 lines for reviewability per NASA's "Power of 10" rules). The **Ada Ravenscar profile** enforces many of these restrictions at the language level: no dynamic task creation, no task termination, no select statements, static ceiling priority protocol, and `No_Implicit_Heap_Allocations`.

---

## Panic, abort, and exception behavior varies by domain philosophy

How a safety-critical system handles faults reflects its domain's fundamental safety philosophy, and the distinction matters enormously for language design.

**Automotive (fail-safe → fail-operational):** ISO 26262 defines a **Fault Tolerant Time Interval (FTTI)** — the maximum time from fault occurrence to reaching a safe state. The system must reach its safe state before FTTI expires. Traditional fail-safe behavior transitions to a predefined state: engine at idle, steering assist reduced, "limp-home mode." However, steer-by-wire and brake-by-wire systems have **no safe state** (loss of function is itself catastrophic), requiring fail-operational designs with redundancy. The AUTOSAR Watchdog Manager provides three monitoring methods: alive supervision (checkpoint counting), deadline supervision (execution time), and logical supervision (execution order).

**Aerospace (fault containment via partitioning):** ARINC 653 provides three-level health monitoring — process, partition, and module levels. Spatial partitioning ensures that a fault in one partition cannot propagate to another's memory. Temporal partitioning gives each partition a fixed, cyclic time window. Recovery actions include partition restart (COLD_START for full reinitialization, WARM_START for selective recovery). The Ariane 5 demonstrated that **identical software redundancy does not protect against systematic errors** — both backup SRIs ran the same code, so both failed identically. Dissimilar redundancy (different teams, languages, algorithms) is required for catastrophic failure conditions.

**Railway (fail-safe by default):** The fundamental principle is **always default to the most restrictive state.** Signals default to red. Points default to the most restrictive position. ETCS withholds movement authority if communication is lost. The distinction between vital (SIL 3–4, failure = danger) and non-vital (failure = inconvenience) software determines how aggressively this principle is applied.

**Nuclear (defense in depth):** Multiple independent barriers prevent escalation. IEC 62340 specifically addresses common-cause failure. N-version programming uses different teams, languages, platforms, and algorithms implementing the same safety function, with voting logic determining the correct output. The default safe state is reactor shutdown (SCRAM). Nuclear is the most conservative domain — the industry has historically resisted digital I&C systems entirely due to the common-cause failure vulnerability that software introduces.

**Medical devices (graceful degradation + alarm management):** Medical devices face the unique challenge of alarm fatigue — studies show **72–99% of clinical alarms are false**, with one hospital recording 771 alarms per bed per day in ICU. Infusion pumps must detect over-infusion, under-infusion, air-in-line, and occlusion while avoiding alarm desensitization. The failure mode must preserve the clinician's ability to act, not just shut down.

**For programming language design**, these differences mean that a one-size-fits-all panic/abort model is insufficient. Automotive needs configurable safe-state transitions. Aerospace needs partition-aware fault containment. Railway needs provably restrictive default states. Nuclear needs diversity-aware error handling. Medical needs graduated alarm severity. **No current language provides first-class abstractions for any of these patterns** — they are all implemented as application-level logic.

---

## Static analysis and formal verification have proven industrial-scale viability

Formal methods are no longer theoretical — they have been deployed at industrial scale with remarkable results, and standards now provide explicit frameworks for using proofs to replace testing.

**Astrée** (AbsInt), based on abstract interpretation, proved the absence of all runtime errors in the **Airbus A380 flight control software** — 500,000+ lines of C — with **zero false alarms**. Used by Airbus since 2003, and subsequently adopted by Bosch Automotive Steering, Daimler, and Continental. It is NIST-certified as satisfying sound static analysis criteria and has qualification kits for DO-178C DAL A and ISO 26262.

**SPARK/GNATprove** proved the absence of runtime errors in the **Lockheed Martin C-130J** flight control software (since 1997). SPARK can prove absence of buffer overflows, division by zero, integer overflow, data races, and deadlocks, plus functional correctness against specifications. Through DO-333 (the formal methods supplement to DO-178C), SPARK proofs can **replace certain forms of unit testing** with full certification credit.

**The B-method** achieved the most dramatic formal verification success in railway. The Paris Metro Line 14 (METEOR), operational since 1998, had **110,000 lines of B models generating 86,000 lines of Ada code**. Of 27,800 proven lemmas, ~90% were proved automatically. **Zero bugs were detected** during functional validation, integration testing, on-site testing, or in operation. The safety-critical software remained at version 1.0 through at least 2007 without any defect. The B-method is now used by Alstom and Siemens Transportation, representing 80% of the worldwide metro market.

**CompCert**, the formally verified optimizing C compiler, is mathematically proven free of miscompilation. A 2011 study by Regehr and Yang subjected it to 6 CPU-years of random testing: zero wrong-code errors were found, versus 325+ bugs found in GCC, LLVM, and other compilers. CompCert won the **2021 ACM Software System Award** and is used by MTU Friedrichshafen (nuclear, IEC 60880) and DLR (German Aerospace Center, DO-178C DAL C).

**WCET analysis tools**, particularly aiT (AbsInt), provide safe upper bounds on execution time for safety-critical tasks. aiT was used to analyze the A380 flight control software and by NASA in the Toyota unintended acceleration investigation. However, modern multi-core processors create severe challenges: shared caches, memory buses, and DRAM controllers generate interference that makes static WCET estimates **over 200× more conservative** than measured values. Multi-core WCET analysis remains an unsolved problem.

---

## The C/MISRA ecosystem dominates through inertia despite fundamental weaknesses

C's dominance in safety-critical software is a consequence of ecosystem maturity, not language suitability. **C has 191+ forms of undefined behavior**, and MISRA C:2023 (Third edition) imposes **182 rules and 18 directives** — essentially an external effort to paper over the language's inherent unsafety. Twenty-seven of approximately 150 MISRA C rules are **undecidable** — no static analysis tool can conclusively verify them. The Toyota investigation demonstrated what happens when these rules aren't followed: 81,514 violations in a shipping product.

MISRA C prohibits dynamic allocation (`malloc`/`free`), recursion, variable-length arrays, and most uses of `goto`. All switch statements must have default clauses. No implicit type conversions are permitted. These restrictions dramatically reduce C's expressiveness while adding none of the type safety or formal verification capability that Ada or Rust provide natively. The restrictions exist because C provides **no built-in support for contracts, range types, or strong typing** — all safety checks must be enforced externally by tools and reviews.

In automotive, the **AUTOSAR ecosystem** has split into two paradigms: Classic (C, static configuration, no dynamic memory, OSEK/VDX RTOS, for ASIL D functions) and Adaptive (C++14, POSIX-based, dynamic allocation permitted, for ADAS/autonomous driving). This split creates tension — two fundamentally different development approaches coexist in the same vehicle. MISRA C++:2023 (179 rules, targeting C++17) attempts to unify AUTOSAR C++14 and MISRA C++:2008 guidelines, but C++ compiler qualification is significantly harder than C due to templates, exception handling, and RTTI.

In PLC programming, IEC 61131-3 languages suffer from severe modernization gaps: **vendor lock-in** (Siemens, Rockwell, Mitsubishi use proprietary tools and formats), **no standard package management**, **binary/proprietary file formats** making diff/merge nearly impossible, and no standardized unit testing framework. PLCopen Safety function blocks provide certified safety primitives, but the overall tooling is decades behind mainstream software engineering. Version control remains largely manual — "Save As" with dated folders. Less than 5% of PLCs are virtualized.

---

## Ada/SPARK offers the strongest formal verification but faces an ecosystem crisis

Ada/SPARK provides capabilities that no other language matches for safety-critical development. **SPARK's type system** includes range types (`type Speed is range 0 .. 300`), strong typing with no implicit conversions, and fixed-point arithmetic. GNATprove can verify absence of all runtime errors (buffer overflows, division by zero, overflow), functional correctness against pre/postconditions, information flow properties, absence of data races, absence of deadlocks, and termination via loop variants. The verification is **sound** — no false negatives.

SPARK verification operates at graduated levels: Stone (valid SPARK code), Bronze (initialization and data flow), **Silver (absence of runtime errors — the highest-leverage level for safety)**, Gold (functional correctness), and Platinum (full complex properties). The Ravenscar profile provides deterministic, schedulable concurrency that is amenable to static analysis — no dynamic task creation, no task termination, ceiling locking protocol, and statically bounded entry queues. NVIDIA adopted SPARK for security-critical firmware, and Hillrom migrated ECG algorithm development from C++ to Ada/SPARK.

However, Ada faces existential challenges. **The developer pool is shrinking** — Ada is rarely taught in universities, and originally-trained engineers are retiring. AdaCore's GNAT Academic Program has 100+ members across 35 countries, but this is insufficient. Tooling costs are opaque (quote-based pricing for GNAT Pro) and historically high. The library ecosystem is tiny — Alire (Ada's package manager) has far fewer packages than Cargo, npm, or pip. Web, cloud, and data science ecosystems are essentially nonexistent. Writing SPARK contracts for numerical computations can take **an order of magnitude more time** than the code itself, per a Thales study. The perception of Ada as "too specialized" creates a self-reinforcing cycle of reduced education and reduced adoption.

---

## Rust/Ferrocene is the fastest-moving challenger but has critical gaps

**Ferrocene**, the safety-qualified Rust compiler by Ferrous Systems, has achieved ISO 26262 ASIL D, IEC 61508 SIL 4, and IEC 62304 Class C certification via TÜV SÜD — a remarkable pace for a new entrant. Pricing starts at **€2,400/year for 10 seats**. It is deployed in mobile robotics (SIL 2 certified systems) and medical devices (IEC 62304 Class B, ICU/EEG equipment). In a landmark achievement, Ferrous Systems obtained **IEC 61508 SIL 2 certification for a subset of Rust's `core` library** — the first certification of any Rust standard library component.

Rust in the Linux kernel was declared an official success at the 2025 Kernel Maintainers Summit. Android 16 devices ship with the Rust-written ashmem module — millions of devices running Rust kernel code in production. Two-thirds of Linux kernel vulnerabilities historically stem from memory safety issues that Rust's ownership model prevents by construction. A mapping of MISRA C rules to Rust found that **~66% of test cases are "simply not compilable" in Rust** — prevented by construction rather than by external rules.

**Critical gaps remain.** Rust's panic model is fundamentally problematic for safety-critical use: panics can be triggered by `unwrap()` on `None`/`Err`, out-of-bounds indexing, integer overflow (debug mode), and division by zero. A study found **107 out of 110 panic issues occur in safe code** — not in `unsafe` blocks. Unwinding panics run destructors in unpredictable order (WCET violation), while abort panics terminate without safe-state transition. **No mature commercial WCET analysis tool exists for Rust** — existing tools (aiT, RapiTime, Bound-T) target C and Ada. There is no qualified static analysis tool, no qualified code coverage tool at source level, and MC/DC coverage support in `rustc` has stalled (renewed 2026 effort via Safety-Critical Rust Consortium). No MATLAB/Simulink code generation for Rust exists, no AUTOSAR Classic-compatible RTOS runs Rust, and the `core` library itself contains `unsafe` blocks requiring separate certification. Rust also lacks Ada's range types, Ravenscar-equivalent real-time profiles, first-class contract-based programming, and built-in fixed-point types.

---

## Robotics exposes the prototype-to-production gap most acutely

The robotics domain crystallizes a problem present in all safety-critical software: **the gap between development-friendly tools and certifiable production systems.** ROS 2 is the de facto standard for robot development but has no safety certification, uses dynamic allocation throughout, has non-deterministic executor scheduling, and a code quality analysis found **33,533 static analysis alerts** in its codebase. Security research revealed ~15 dangerous DDS middleware vulnerabilities, with key security features disabled by default.

**Apex.Grace** (formerly Apex.OS) bridges this gap as a commercial ROS 2 fork certified to ISO 26262 ASIL D, achieving 100% MC/DC coverage and deterministic memory management via static pools and patched `malloc()`. But this solution requires vendor lock-in and significant cost. Safety-rated industrial robot controllers (ABB, FANUC, KUKA) use entirely proprietary, IEC 61131-3-based software stacks — there is no path from a ROS 2 prototype to a certified safety controller.

The 2025 revision of ISO 10218 integrates collaborative robot safety requirements (formerly ISO/TS 15066) and adds cybersecurity requirements for the first time, reflecting the growing connectedness of industrial robots. With **~3.5 million industrial robots** in use worldwide, the stakes for software reliability are substantial and growing.

---

## Ten concrete gaps a new language could fill

The research reveals specific, addressable gaps that no existing language fills. These are not theoretical wishes — they are capabilities that engineers in every safety-critical domain currently achieve through expensive external tooling, coding standards, and manual processes.

1. **Compile-time panic/exception freedom guarantees.** Rust has panics. Ada has exceptions. C has undefined behavior. No language provides a compile-time proof that no uncontrolled error path exists. Every error must be visible in the type system and handled explicitly at each call site — not discoverable only through external analysis.

2. **Language-integrated WCET annotations.** Every domain requires bounded execution time, yet WCET analysis is always external tooling operating on compiled binaries. A language could support `#[max_execution_time(500us)]` as a compiler-checkable annotation, with code generation constrained to make the annotation verifiable.

3. **First-class safety integrity levels.** No language lets you annotate a module with `#[asil_d]` and have the compiler automatically enforce the corresponding restriction set (no dynamic allocation, MC/DC-amenable branching, bounded loops, no recursion). Currently, integrity-level-appropriate restrictions are enforced entirely by organizational process.

4. **No-allocation-by-default with explicit opt-in.** Rust requires `#![no_std]` to opt out of allocation; a safety-critical language should make static allocation the default, with dynamic allocation requiring explicit, auditable opt-in at the module level.

5. **Built-in deterministic concurrency model.** Ada's Ravenscar is the closest existing approach, but it's a restriction profile applied to a general-purpose concurrency model. A language could make deterministic, statically analyzable concurrency the default — tasks with statically declared priorities, periods, and deadlines, enforced by the compiler.

6. **Compile-time stack and memory budget enforcement.** No language builds static stack analysis into the compiler. Tools like GNATstack and AbsInt StackAnalyzer exist externally, but a language could reject programs whose worst-case stack usage exceeds a declared budget.

7. **Certified-by-construction standard library.** Every language's standard library requires separate, expensive certification. A language designed for safety-critical use could keep its standard library small, formally verified, and qualified from inception — not as an afterthought.

8. **Language-level safe-state transition primitives.** Every domain requires explicit safe-state transitions on fault detection, yet these are always application-level logic. Language primitives for declaring safe states, fault handlers, and transition paths could enable compiler verification that all faults lead to defined safe states.

9. **Built-in traceability annotations.** DO-178C, ISO 26262, and IEC 62304 all require bidirectional traceability between requirements, design, code, and tests. This is universally managed by external tools. First-class requirement annotations (`#[requirement("REQ-4.2.1")]`) could automate traceability.

10. **Range types with proof obligations.** Ada's range types are the closest existing feature, but they could be extended with dependent-type-inspired refinements: `type Pressure = u16 where 0..=4095` with compiler-generated proof obligations at every assignment, eliminating both the runtime overhead of bounds checking and the risk of unchecked violations.

---

## Conclusion: the real barrier is ecosystem, not language design

The technical design space for a better safety-critical language is well-understood. The restrictions every domain imposes (no dynamic allocation, no recursion, bounded loops, deterministic error handling) could be enforced by construction rather than by 200 external rules. SPARK proves this is achievable; Rust proves a modern language can gain traction in safety-critical spaces within a decade.

The real barrier is **ecosystem bootstrapping.** Ferrocene took 3+ years from concept to first qualification, and certification effort scales at **2–4 hours per line of code** for the highest integrity levels. A new language needs not just a qualified compiler, but qualified static analysis tools, WCET analysis tool support, MISRA-equivalent coding guidelines (requiring years of industry consensus), AUTOSAR or ARINC 653 integration, model-based development tool support, and — most critically — assessor familiarity and a proven-in-use track record that takes 5–10+ years to build. C dominates not because it is good but because every link in this chain is mature. The path forward likely involves either (a) building on Rust's momentum by addressing its specific gaps (panic model, WCET tooling, range types, real-time profiles) or (b) designing a new language that makes the SPARK verification model and Ravenscar concurrency model native while providing Rust's modern ecosystem experience and memory safety by construction.
