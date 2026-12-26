# Project Roadmap

<!-- GE14-2-FINAL-RELEASE:BEGIN -->

## Accepted checkpoint - GE-14.2

### Completed within the delivered scope

- [x] Preserve the original SM-G981U Android installation and essential functionality.
- [x] Complete bounded physical CPU, resource, startup and graphical investigation with documented measurement limitations.
- [x] Verify the original FHD+ and 120 Hz display configuration.
- [x] Preserve existing animation settings at 0.5.
- [x] Accept the existing statistical performance-intelligence foundation.
- [x] Accept the persistent observation-store component and its targeted regression tests.
- [x] Close the current physical assessment without speculative further tuning.

### Not established or outside the completed scope

- Sustained, causal application-startup improvements.
- Permanent GPU, CPU, memory or battery-performance transformation.
- Complete frame-presentation and end-to-end application coverage.
- Galaxy S26-equivalent physical hardware capabilities.
- Production NEXUS/JARVIS deployment beyond existing accepted evidence.

### Software delivery

The release integrates the existing accepted commit and synchronizes documentation. Main-branch integration and remote publication are verified separately by actual Git references.

Accepted implementation commit:

5000535d39580af62b1e92fcf8331b7f7703613a

Final physical acceptance SHA256:

BF8E6E4B6A0F31CCA454429FBE8F6C94CA4E5E2A2863424A3834D573AF09B7B8

Additional expenditure: UGX 0.

Do not reopen the closed physical assessment without a new, independently authorized objective and specific new evidence.

<!-- GE14-2-FINAL-RELEASE:END -->


The roadmap advances one unified project through two coordinated goals: (A) S20 hardware/software modernization toward and beyond the current Galaxy S26 Ultra reference experience, and (B) NEXUS/JARVIS integration on the same device.

No phase may violate the engineering guardrails in the repository README.

## Phase 0 — Establish truth and preserve the working phone

- [x] Establish the dedicated GitHub repository and project charter.
- [x] Record verified model identifier: SM-G981U.
- [x] Record GE-NX-02B static candidate acceptance and explicit deployment deferral.
- [x] Reconfirm live device identity, Android build, security patch, CSC/carrier configuration, bootloader lock property, storage and battery service readings using read-only GE-S20-01B inspection.
- [x] Complete corrected GE-S20-02C read-only collection: filesystem usage, shared Android storage breakdown, 88 third-party package identifiers, memory, CPU policies and one five-second CPU sample. See [GE-S20-02C results](GE-S20-02C-RESULTS.md).
- [ ] Complete GE-S20-03A attribution: explain unclassified storage usage and independently re-sample CPU policies/governors and idle/load behavior.
- [ ] Inventory installed apps, permissions, accessibility, device-admin/profile ownership, connectivity and current NEXUS/JARVIS health without modifying them.
- [ ] Capture current device UX/performance baseline and reproducible acceptance checks.
- [ ] Establish verified backup/recovery evidence before any state-changing operation.

## Historical planned milestone (superseded for this physical session) — GE-S20-03A

GE-S20-02C collection is recorded. Its analysis shows 90% storage use, a visible 49.9 GiB Android shared-storage subtree, approximately 2.71 GiB MemAvailable, and an unusual CPU policy min=max=current snapshot. These findings are not sufficient to authorize cleanup or CPU tuning. GE-S20-03A performs read-only attribution and repeated sampling only.

## Historical milestone — GE-S20-02

Use algorithm-driven, repeatable batch processing orchestrated through Windows PowerShell 5.1. Follow [ENGINEERING METHODOLOGY](ENGINEERING-METHODOLOGY.md): inspect, baseline, model, plan, preflight, protect, stage, execute, validate, compare, rollback when appropriate, and record. GE-S20-02 is read-only and must not delete data, change settings, install packages, update firmware, restart the phone or interrupt connectivity.

## Phase 1 — S26-class experience using supported, reversible changes

- [ ] Compare current S20 software and feature support against the S26 Ultra reference.
- [ ] Identify supported updates and settings improvements available to this exact SM-G981U variant and its carrier/CSC.
- [ ] Improve responsiveness, multitasking, usability, privacy and battery behavior without disabling essential security or background connectivity.
- [ ] Evaluate desktop/workstation workflows supported by the actual device and accessories.
- [ ] Measure improvements and regressions against the Phase 0 baseline.

No firmware replacement, bootloader operation, rooting, factory reset, or forced restart is in scope under current authorization.

## Phase 2 — Mobile developer workstation

- [ ] Design a practical on-device coding workflow: editor, terminal, Git, project navigation and secure credential handling.
- [ ] Determine which build/test tasks are feasible locally and which should execute on the existing HP OMEN/NEXUS infrastructure.
- [ ] Integrate secure remote development workflows without exposing private services or weakening device security.
- [ ] Evaluate external display, keyboard, mouse and DeX workflows where supported by the exact hardware/software.
- [ ] Validate thermal, memory, storage and battery impact under representative workloads.

## Phase 3 — Unified NEXUS and JARVIS mobile experience

- [ ] Preserve the existing JARVIS application and its current capabilities.
- [ ] Integrate with the existing NEXUS Core and authorized private connectivity.
- [ ] Deliver a coherent mobile interface for JARVIS intelligence, NEXUS status, secure development workflows and administrator-authorized actions.
- [ ] Integrate AEGIS authorization and audit boundaries.
- [ ] Keep read-only status and diagnostics separate from privileged execution.
- [ ] Test end-to-end on the physical S20.

## Phase 4 — Advanced capabilities and S26-benchmark reassessment

- [ ] Compare delivered capabilities with the current Galaxy S26 Ultra reference.
- [ ] Identify custom capabilities that can safely exceed stock-device workflows.
- [ ] Prototype only after technical feasibility, threat model, resource budget, backup and rollback are documented.
- [ ] Reassess the roadmap as Samsung software and hardware capabilities evolve.

## Acceptance gates

A milestone is complete only when:
1. The implementation exists in the intended source/runtime.
2. Relevant targeted tests pass.
3. The physical S20 behavior is verified where applicable.
4. Existing JARVIS, NEXUS connectivity, Tailscale, personal data and essential applications remain intact.
5. Backup and rollback evidence exists for state-changing work.
6. Documentation and Git state match the verified implementation.

A plan, research note, APK build, or static inspection alone is not end-to-end acceptance.
