# S20 → S26-Class NEXUS Mobile Workstation

A single project with two coordinated goals:

1. Transform the existing Samsung Galaxy S20 into a substantially more capable mobile developer workstation, using the Galaxy S26 Ultra as the current reference benchmark while pursuing capabilities beyond a stock phone where technically and safely achievable.
2. Integrate NEXUS and JARVIS into that same mobile experience: intelligence, secure connectivity, development workflows, and device control under explicit administrator authority.

These are not separate projects. Device modernization and NEXUS/JARVIS integration share one architecture, roadmap, acceptance process, and repository.

## Starting device

- Verified model: Samsung Galaxy S20, **SM-G981U**.
- Historical inspection identified Android 13 and 12 GB RAM; the current Android build, firmware, security patch, bootloader state, storage health, and carrier/CSC configuration must be re-verified before any OS decision.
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
- Use complete, self-contained Windows PowerShell 5.1 workflows for local implementation. Do not provide downloadable scripts unless explicitly requested.
- Do not claim an operation or acceptance passed without execution evidence.
- Keep changes incremental, reversible, documented, and published to Git after validation.
- Do not repeat completed tests or rebuild accepted infrastructure without a demonstrated need.

## Current repository status

This repository was created empty. This initial commit establishes project intent, known baseline, roadmap, and guardrails. It does not modify the phone, local source repositories, firmware, or NEXUS runtime.

See [ROADMAP](docs/ROADMAP.md), [DEVICE BASELINE](docs/DEVICE-BASELINE.md), and [ENGINEERING GUARDRAILS](docs/ENGINEERING-GUARDRAILS.md).
