# S20 → S26-Class NEXUS Mobile Workstation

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

This repository was created empty. This initial commit establishes project intent, known baseline, roadmap, and guardrails. It does not modify the phone, local source repositories, firmware, or NEXUS runtime.

See [ROADMAP](docs/ROADMAP.md), [DEVICE BASELINE](docs/DEVICE-BASELINE.md), [ENGINEERING GUARDRAILS](docs/ENGINEERING-GUARDRAILS.md), and [ENGINEERING METHODOLOGY](docs/ENGINEERING-METHODOLOGY.md).
