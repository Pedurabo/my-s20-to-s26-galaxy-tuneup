# Engineering Guardrails

These constraints apply to every workstream in this unified project.

## Device continuity and safety

- The S20 remains available for normal daily use.
- No planned offline periods, forced interruptions, or device restarts.
- No rooting, bootloader unlocking, firmware flashing, factory reset, or destructive partition changes.
- Do not change router, gateway, VPN, Tailscale, DNS, firewall, or network configuration without separate explicit authorization.
- Preserve existing JARVIS, NEXUS, Tailscale, WhatsApp, banking apps, personal files, credentials and application data.
- Do not uninstall or disable apps, change device-admin status, or revoke permissions without explicit approval and impact analysis.

## Cost

- Additional expenditure budget: UGX 0.
- No paid apps, subscriptions, APIs, hosting, VPS, or commercial VPN dependencies.
- Prefer custom components and existing infrastructure; disclose unavoidable hardware or infrastructure limitations honestly.

## Algorithmic batch processing

- Use computer-science methods appropriate to the problem: dependency graphs, explicit state machines, idempotency, invariants, differential analysis, constraint optimization, scheduling and transaction-inspired checkpoints.
- Use Windows PowerShell 5.1 as the primary local orchestration and batch-processing environment.
- Every batch must inspect, baseline, model, plan, preflight, protect, stage, execute, validate, compare, rollback when needed, and record evidence.
- Stop safely on failed preconditions or unexpected state; do not continue blindly.
- Use complete, self-contained PowerShell 5.1 scripts rather than fragmented snippets. Avoid PowerShell 7-only features.

## Change control

1. Inspect actual state before proposing changes.
2. Separate read-only diagnostics from state-changing actions.
3. Record exact target, expected impact, prerequisites and rollback.
4. Create and verify backups before source or device changes.
5. Use complete self-contained Windows PowerShell 5.1 workflows for local operations, following the batch lifecycle in [ENGINEERING METHODOLOGY](ENGINEERING-METHODOLOGY.md).
6. Validate inputs and tool availability; stop safely on any unexpected state.
7. Make the smallest reversible change.
8. Test relevant behavior on the physical S20.
9. Verify preservation of existing services and apps.
10. Publish only validated source/documentation changes to Git; never commit secrets.

## Evidence discipline

- Distinguish planned, built, installed, launched, visually accepted and functionally accepted states.
- Never claim installation or device modification from a static APK check.
- Preserve hashes and exact artifact identity when handling APKs.
- A deferred deployment remains deferred until a separately authorized installation is actually executed and verified.
- Do not repeat completed tests without a reason.

## Authority

The device owner retains final authority. No action that risks data loss, device downtime, connectivity loss, account lockout or security reduction may be performed without explicit informed approval.
