# Galaxy S20 Device Baseline

## Confirmed facts

| Field | Current evidence |
|---|---|
| Device family | Samsung Galaxy S20 |
| Model identifier | SM-G981U |
| Physical test device | User's Samsung Galaxy S20 |
| Android version | Android 13 was recorded in an earlier inspection (2026-10-21); re-verification required |
| RAM / chipset | Historical assessment: 12 GB RAM, Snapdragon 865, Adreno 650; re-verification required |
| Existing JARVIS package | `com.example.jarvis` |
| JARVIS source project | `D:\2026 projects\Jarvis` |
| NEXUS source project | `D:\2026 projects\Project-Nexus` |

## Current values not yet verified

Do not infer or assume the current values for:
- Full Android build fingerprint and One UI version.
- Android security patch level and Google Play system update.
- CSC/carrier firmware and active SIM/carrier configuration.
- Bootloader lock state and OEM unlock availability.
- Storage capacity, free space, filesystem health and encryption state.
- Battery health/cycle information and thermal behavior.
- Current app installation state, device-admin/profile owners and permissions.
- Current ADB authorization/connectivity.

Collect these with read-only diagnostics before making any recommendation that depends on them.

## GE-NX-02B candidate record

Reported static acceptance:
- Candidate APK size: 1.087 GiB.
- SHA-256: `A6F35695D253EFD6B203731F6C1E79A40B50CFA8C19D52F9281F5A398E6CD274`.
- Package identity and APK signature verification: passed in the supplied execution output.
- NEXUS Development activity packaged and statically resolved.
- Deployment prompt was answered `DEFERRED`.
- Existing application preserved; no update installation was performed in that execution.
- Visual acceptance remains pending.

This is a candidate artifact record, not evidence that the APK is installed or that the NEXUS Development UI works on-device.

## Required next evidence

A read-only PowerShell 5.1 / ADB inspection should capture device model, build fingerprint, Android release, SDK, security patch, One UI/CSC details where accessible, bootloader state where safely readable, battery and storage summaries, package versions, and NEXUS/JARVIS connectivity health. Redact serial numbers, account identifiers, tokens, private keys and other secrets before sharing or committing output.
