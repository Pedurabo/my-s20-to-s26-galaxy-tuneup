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

## GE-S20-01B — Physical device inspection (2026-12-26)

Read-only ADB output supplied by the device owner:

| Field | Observed value |
|---|---|
| Model | SM-G981U |
| Manufacturer / device / board | samsung / x1q / kona |
| Android / SDK | 13 / 33 |
| One UI property | 50100 (reported One UI 5.1) |
| Installed build | G981USQU3HWB5 |
| Installed security patch | 2023-02-01 |
| Build fingerprint | samsung/x1qsqx/x1q:13/TP1A.220624.014/G981USQU3HWB5:user/release-keys |
| Bootloader property | G981USQU3HWB5 |
| Flash lock property | 1 |
| CSC sales code | ATT |
| Official CSC version | G981UOYN3HWB5 |
| Battery level / temperature | 33% / 35.5 °C at inspection |
| Battery health service value | 2 (Android HEALTH_GOOD) |
| Samsung saved ASOC value | 88 (service diagnostic; not an independent capacity test) |
| Data filesystem | 108 GB total, 96 GB used, 11 GB available (90% used) |
| JARVIS package | com.example.jarvis |
| JARVIS version | 1.0, versionCode 1 |
| JARVIS last update | 2026-12-13 20:40:53 |
| Other relevant packages | com.nexus.android; com.tailscale.ipn |

The device was USB connected and charging during inspection. No installation, deletion, restart, or network configuration change was performed.

### Firmware research (2026-12-26)

Samsung's official SM-G981U update-history page lists build G981USQSCHYC1, Android 13, released 2025-04-03, with 2025-03-01 security patch. This is later than the installed G981USQU3HWB5 / 2023-02-01 patch. This establishes a later published firmware record for the model, not eligibility or OTA availability for this specific AT&T CSC/device. Confirm the device-specific official update path before installation.

Official source: https://doc.samsungmobile.com/SM-G981U/011101200302/eng.html

### GE-S20-01B assessment and unresolved work

- Physical model and installed firmware are now verified from ADB.
- Bootloader is reported locked (ro.boot.flash.locked=1); no unlock/flash operation is authorized.
- Storage is critically constrained for a development workstation; perform a read-only storage inventory before proposing cleanup. Never delete user files or app data without explicit approval.
- Battery reports HEALTH_GOOD and saved ASOC 88; actual runtime capacity and thermal performance remain unmeasured.
- Official later firmware is documented, but carrier-specific OTA availability and safe update path remain unverified.
- No firmware update, cleanup, app update, reboot, or device setting change has been performed.