# S20 â†’ S26-Class NEXUS Mobile Workstation

<!-- GE14-2-FINAL-RELEASE:BEGIN -->

## Current accepted delivery - GE-14.2

Galaxy Evolution remains an Android 13 / One UI 5.1 software and workstation modernization project for the existing Samsung Galaxy S20 SM-G981U.

The physical performance assessment is closed with documented measurement limitations.

| Verified outcome | Result |
| --- | --- |
| Display configuration | FHD+ restored; 120 Hz indication verified |
| Animation scales | 0.5 preserved |
| Essential functionality | Passed |
| User-reported responsiveness | Better |
| Final battery temperature | 37.6 C |
| Final Android thermal status | Light |
| Additional expenditure | UGX 0 |
| Permanent performance improvement | Not scientifically established |

The GE-14.2 observation-store delivery preserves the accepted performance-intelligence foundation and provides persistent, integrity-checked performance observations.

Accepted evidence includes 17 historical statistical regression tests, three observation-store regression tests and 11 final physical-validation implementation tests. These results describe different test scopes and are not equivalent to full-device performance certification.

Accepted implementation commit:

5000535d39580af62b1e92fcf8331b7f7703613a

Final physical acceptance SHA256:

BF8E6E4B6A0F31CCA454429FBE8F6C94CA4E5E2A2863424A3834D573AF09B7B8

The S26 reference is an aspirational software-experience benchmark, not a claim that the Galaxy S20 possesses newer hardware capabilities.

See [GE-14.2 release notes](docs/RELEASE-GE14.2.md) for limitations and reproducible release verification. Git branch and publication status must be established from actual Git references.

<!-- GE14-2-FINAL-RELEASE:END -->


A single project with two coordinated goals:

1. Transform the existing Samsung Galaxy S20 into a substantially more capable mobile developer workstation, using the Galaxy S26 Ultra as the current reference benchmark while pursuing capabilities beyond a stock phone where technically and safely achievable.
2. Integrate NEXUS and JARVIS into that same mobile experience: intelligence, secure connectivity, development workflows, and device control under explicit administrator authority.

These are not separate projects. Device modernization and NEXUS/JARVIS integration share one architecture, roadmap, acceptance process, and repository.

## Starting device

- Verified model: Samsung Galaxy S20, **SM-G981U**.
- GE-S20-01B verified Android 13, One UI 5.1 property, build G981USQU3HWB5, 2023-02-01 security patch, AT&T CSC, locked bootloader property, 90% storage use and Samsung saved battery ASOC 88. See [DEVICE BASELINE](docs/DEVICE-BASELINE.md) for evidence and caveats.
- Existing device remains the primary physical test target.
- The S20 is a mandatory live acceptance device, not an emulator-only target.

## Existing work to preserve

- Existing JARVIS Android project: `D:\2026 projects\Jarvis`, package `com.example.jarvis`.
- Existing NEXUS project: `D:\2026 projects\Project-Nexus`.
- Existing NEXUS private connectivity, Tailscale, and working applications must be preserved.
- GE-NX-02B candidate passed static package/signature/precondition checks. Its reported APK SHA-256 is `A6F35695D253EFD6B203731F6C1E79A40B50CFA8C19D52F9281F5A398E6CD274`; size 1.087 GiB. Deployment was explicitly deferred, so the existing JARVIS installation remains the accepted device state. Do not treat the candidate as installed.

## Engineering rules

- Keep the phone usable during development; no planned offline periods or forced interruptions.
- No rooting, bootloader unlocking, firmware flashing, factory reset, or device restart.
- No network/router/gateway configuration changes.
- Preserve Tailscale, NEXUS connectivity, JARVIS, WhatsApp, banking apps, personal data, and existing device functionality.
- No additional expenditure: UGX 0; no paid software, hosting, subscriptions, or APIs.
- Inspect before changing. Make verified backups before source/device changes. Validate every change and provide rollback.
- Use algorithm-driven engineering and batch processing, orchestrated primarily through complete, self-contained Windows PowerShell 5.1 workflows. Do not provide downloadable scripts unless explicitly requested.
- Use dependency graphs, explicit state machines, idempotency, preconditions/invariants/postconditions, differential measurements, constraint optimization, staged execution, validation and rollback where appropriate.
- Follow the mandatory batch lifecycle and evidence discipline in [ENGINEERING METHODOLOGY](docs/ENGINEERING-METHODOLOGY.md).
- Do not claim an operation or acceptance passed without execution evidence.
- Keep changes incremental, reversible, documented, and published to Git after validation.
- Do not repeat completed tests or rebuild accepted infrastructure without a demonstrated need.

## Current repository status

The repository began with project intent, a device baseline, roadmap and guardrails. The GE-14.2 release adds the locally validated performance observation component and documents the completed bounded physical assessment. See the current release status above.

See [ROADMAP](docs/ROADMAP.md), [DEVICE BASELINE](docs/DEVICE-BASELINE.md), [ENGINEERING GUARDRAILS](docs/ENGINEERING-GUARDRAILS.md), and [ENGINEERING METHODOLOGY](docs/ENGINEERING-METHODOLOGY.md).

<!-- GE17_FINAL_RELEASE_START -->

## Final release - GE-17

**The agreed Galaxy S20 tuneup is completed and physically accepted.**

Galaxy Evolution now provides one operational entry point for the existing
Samsung device management tools, offline dashboard and historical intelligence.

- Physical device: Samsung Galaxy S20, SM-G981U
- Unified device tools: 17
- GE-15 integration acceptance: 8/8
- Physical management dashboard: accepted
- Outstanding agreed tuneup requirements: none
- Additional paid dependencies: none

Run from Windows PowerShell 5.1:

    & ".\tools\Invoke-GalaxyTuneup.ps1"

For the final implementation summary, operating commands, physical acceptance
and documented limitations, see the [GE-17 final release](docs/GE-17-FINAL-RELEASE.md).

This is a software modernization and management project, not a replacement
of the physical Galaxy S20 hardware with a newer Galaxy model.

<!-- GE17_FINAL_RELEASE_END -->
