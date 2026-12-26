# GE-S20-02C — Focused Device Intelligence Results

Date: 2026-12-26
Device: Samsung Galaxy S20, SM-G981U (ADB serial redacted from repository)
Execution: Windows PowerShell 5.1 + ADB
Mode: Read-only

## Execution validity

- Device model check passed: SM-G981U.
- One authorized ADB device was selected.
- Storage, package inventory, memory, CPU frequency-policy and CPU interval commands returned data.
- No installation, deletion, restart, setting change or network modification was performed.
- The corrected PowerShell parameter name avoided the automatic args collision from GE-S20-02B.
- CPU parser selected the aggregate cpu line from /proc/stat and parsed numeric counters successfully.
- GE-S20-02B output is rejected as invalid and superseded by this corrected collection where overlapping.

## Storage

Filesystem output: /data and /sdcard both report 108G total, 96G used, 11G available, 90% used.

Top-level shared storage du output returned /sdcard as 0 KB, while nested Android paths returned nonzero values. Treat the top-level aggregate as unreliable/inconsistent; do not use it as a complete accounting total.

| Path | Reported KiB | Approx. GiB |
|---|---:|---:|
| /sdcard/Android/data | 48,085,062 | 45.86 |
| /sdcard/Android/obb | 25 | negligible |
| /sdcard/Android/media | 4,232,897 | 4.04 |
| /sdcard/Android/.Trash | 19 | negligible |
| /sdcard/Android total | 52,318,005 | 49.90 |

The nested figures show a large accessible footprint in Android/data and Android/media. They do not identify individual app ownership or whether content is safe to remove. The filesystem reports about 96 GiB used while the visible Android subtree accounts for about 49.9 GiB; the remaining used capacity is not classified by this collection. Do not infer that the unexplained space is junk.

## Installed third-party package inventory

pm list packages -3 returned 88 unique package identifiers. The full raw list is in the user's execution transcript. Core packages present: com.example.jarvis, com.nexus.android, com.tailscale.ipn. The inventory also includes personal, productivity, financial, communications, development and entertainment apps, plus SignalDesk test packages. Package presence alone does not establish usage, importance, health or safe removability. No package should be disabled or uninstalled from this inventory alone.

## Memory

| Metric | KiB | Approx. GiB |
|---|---:|---:|
| MemTotal | 10,856,348 | 10.35 |
| MemFree | 208,636 | 0.20 |
| MemAvailable | 2,841,512 | 2.71 |
| Cached | 3,043,136 | 2.90 |
| SwapTotal | 4,194,300 | 4.00 |
| SwapFree | 1,515,936 | 1.45 |

MemFree alone is not the correct indicator of Linux/Android memory pressure. MemAvailable is approximately 2.71 GiB in this snapshot. Swap is in use, but this alone does not establish harmful memory pressure. Prior dumpsys meminfo reported normal status and about 2.57 GiB logical ZRAM usage; the captures occurred at different times and should not be merged as one simultaneous snapshot.

## CPU frequency policy observations

| Policy | Related CPUs | Reported scaling min | Reported scaling max | Reported current |
|---|---|---:|---:|---:|
| policy0 | 0–3 | 1,804,800 kHz | 1,804,800 kHz | 1,804,800 kHz |
| policy4 | 4–6 | 2,419,200 kHz | 2,419,200 kHz | 2,419,200 kHz |
| policy7 | 7 | 1,747,200 kHz | 1,747,200 kHz | 1,747,200 kHz |

The reported min=max=current equality across every policy is unusual and requires independent read-only confirmation. It may reflect vendor policy/driver reporting or a transient power/performance state. Do not assume the CPU is permanently pinned at these frequencies, and do not write sysfs values or alter governors. Follow-up should inspect read-only governor, policy limits, online CPUs and repeated samples under idle and ordinary user activity.

## CPU utilization

A five-second aggregate /proc/stat delta reported 11.78% busy. This is one short observation only, not a representative sustained-load benchmark. Repeat multiple idle samples and controlled workload samples before drawing conclusions.

## Current engineering assessment

1. Storage pressure is confirmed (90% filesystem usage, ~11 GiB available).
2. A visible shared-storage footprint of ~49.9 GiB exists under /sdcard/Android, especially Android/data (~45.9 GiB). Ownership-level attribution and safe cleanup candidates remain unverified.
3. Memory availability was ~2.71 GiB; no aggressive memory-cleaning action is justified.
4. CPU utilization was 11.78% over one five-second interval; not a benchmark.
5. CPU frequency policy output is anomalous/unresolved; further read-only sampling is required.
6. Third-party package inventory contains 88 identifiers; no removal decisions are authorized.
7. Battery and thermal observations from GE-S20-02 remain single-point readings and were normal at capture time.

## Next milestone: GE-S20-03A — Read-only storage and CPU policy attribution

- Attribute shared storage by package-specific directory sizes where Android permissions permit, without opening private app data or deleting anything.
- Investigate the gap between filesystem used capacity and visible shared-storage directory totals.
- Re-sample CPU policies, governor and available frequencies without writes.
- Capture repeated CPU idle samples and label each measurement with its observation window.
- Keep the phone operational; no root, app clearing, uninstall, setting changes, firmware changes, restarts or network changes.

## Acceptance

GE-S20-02C: DIAGNOSTIC COLLECTION PASSED.
GE-S20-02: PRELIMINARY BASELINE RECORDED; FULL OPTIMIZATION ANALYSIS STILL PENDING.
No device state was changed.