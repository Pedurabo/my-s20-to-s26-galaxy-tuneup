# GE-S20-02 — Preliminary Device Intelligence Results

Date: 2026-12-26
Device: Samsung Galaxy S20 SM-G981U
Method: User-executed Windows PowerShell 5.1 / ADB diagnostics; read-only.

## Evidence completeness

The uploaded console capture contains the tail of the memory report and sections B06–B08, plus the batch completion banner. It does not contain the B01–B05 headers/results in full, including the storage directory breakdown and complete third-party package inventory. Therefore this is a preliminary evidence record, not full GE-S20-02 acceptance. The completion banner is recorded as script output, not proof that every requested section was captured in the uploaded artifact.

## Captured measurements

### Memory (Android dumpsys meminfo)

| Metric | Reported value |
|---|---:|
| Total RAM | 10,856,348 KiB (~10.35 GiB) |
| Free RAM (includes cached PSS and cached kernel) | 4,439,991 KiB (~4.23 GiB) |
| Used RAM | 6,637,640 KiB (~6.33 GiB) |
| Used PSS | 5,322,044 KiB (~5.08 GiB) |
| Cached PSS | 2,824,003 KiB (~2.69 GiB) |
| Kernel cached | 1,323,276 KiB (~1.26 GiB) |
| ZRAM physical used | 648,424 KiB (~0.62 GiB) |
| ZRAM logical swap used | 2,693,368 KiB (~2.57 GiB) |
| Memory status | normal |

Cached memory is managed by Android and is reclaimable; it is not automatically waste. No force-stop or memory-cleaner action is justified by this snapshot.

Largest cached processes visible in the capture include Candy Crush Saga (~935 MiB PSS), TikTok (~484 MiB), and Instagram (~394 MiB). These are observations at one instant, not a recommendation to disable or remove them.

### CPU and system

- Architecture: AArch64.
- CPU cores enumerated: 8 (cpu0–cpu7).
- Qualcomm platform string: KONA.
- Load average at sample: 0.00 / 0.00 / 0.00.
- Uptime: 1,701,234.36 seconds (~19.7 days).
- One instantaneous /proc/stat sample is present; no interval-based CPU utilization or benchmark is established.

### Battery and thermal

| Measurement | Value |
|---|---:|
| Battery level | 36% |
| Battery temperature | 35.0 °C |
| Battery voltage | 3,886 mV |
| Charge counter | 1,328,580 (Android service unit; do not infer tested full capacity) |
| Android battery health | 2 (HEALTH_GOOD) |
| Samsung saved ASOC | 88 (vendor diagnostic; not an independent capacity test) |
| Thermal status | 0 (normal) |
| AP temperature | 38.1 °C |
| Skin temperature | 36.1 °C |
| USB temperature | 35.6 °C |
| Path temperature | 39.0 °C |

The device was USB-powered/charging during the sample. These are single-point observations, not sustained thermal, charging or battery-runtime tests.

### Installed project packages

| Package | Version | Last update |
|---|---|---|
| com.example.jarvis | 1.0 (versionCode 1) | 2026-12-13 20:40:53 |
| com.nexus.android | 0.1.0 (versionCode 1) | 2026-12-23 09:26:02 |
| com.tailscale.ipn | 1.106.7-t6e0a772fa-gcadacfb78 | 2026-12-22 12:04:12 |

Package presence/version observations do not establish application launch, service health or end-to-end connectivity.

## Preliminary interpretation

1. Memory status was normal at the observation time; no evidence supports aggressive memory cleaning.
2. Thermal status was normal at the observation time; sustained load testing is still needed.
3. Battery health service reported HEALTH_GOOD; independent capacity/runtime testing remains outstanding.
4. CPU data is insufficient for performance conclusions; collect frequency policy and interval deltas under controlled idle/load conditions.
5. Storage remains the leading known constraint from GE-S20-01B (approximately 90% used, 11 GB available), but GE-S20-02 storage-category output is absent from the supplied capture. No cleanup is authorized or recommended until a read-only category breakdown is available.
6. The full installed-app inventory is absent from this capture.

## Remaining GE-S20-02 evidence

- Re-capture B03 storage totals and top-level directory usage with bounded output.
- Capture third-party package inventory and package counts.
- Capture /proc/meminfo header and memory summary in a concise form.
- Capture CPU frequency policy information and two /proc/stat samples separated by a short observation interval.
- Preserve read-only operation: no deletion, installation, app disabling, setting changes, restart or network modification.

## Acceptance state

GE-S20-02: PARTIALLY OBSERVED — NOT ACCEPTED.
No device state was changed by this diagnostic batch.
