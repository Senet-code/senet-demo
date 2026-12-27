---
title: V0.1 Prototype Validation Plan
---

# V0.1 Prototype Validation Plan

**Proposed · Iteration 4.1.1. All 12 runtime tests are NOT RUN.** These tests check integration feasibility. The existing [PoC roadmap](proof-of-concept-roadmap.md) and [experimental protocol](../07-evaluation/experimental-protocol.md) govern later research. Review the acceptance criteria and obtain approval and resources before execution.

## Preparation and execution order

1. Record pinned versions, supported platform and official authentication path, licenses and applicable service terms, account and data approvals, executor network and mount restrictions, repository and starting revision, budget caps, timeouts and stopping rules. Use synthetic data and scoped test credentials. Preflight deny-by-default controls with no publish or deployment credentials before connecting any worker. Disable automatic starts and release triggers unless their gates can be verified.
2. Run TC-01 through TC-04 against a disposable repository with read and workspace permissions only. Verify authorization before any effect. Exercise independent checks and feedback in TC-05 and TC-06.
3. Capture usage during model calls and test telemetry with synthetic markers. Run TC-11 against disposable boundaries before granting limited staging release credentials.
4. Exercise TC-09 in staging after the authorization gate. Record approved and deployed revision or digest, then check health and rollback. Exercise TC-10 recovery and TC-12 isolation with synthetic identities. Repeat the integrated slice only within approved budgets.

## Test ledger

| ID | Test | Proposed acceptance evidence | Depends on |
| --- | --- | --- | --- |
| TC-01 | Hermes conversation continuity | Enter a synthetic approved preference, start a separate session and verify authorized recall and history retrieval. Correct the preference and verify the replacement in a new session. Capture sanitized results and the model-access receipt for TC-07. | Preparation |
| TC-02 | Hermes → Kandev task | Inspect the live tool schema and create one job for the authorized repository, revision, workflow and profile. Verify the persisted task ID and permitted status in Kandev. Check that creation leaves execution gated, and reconcile task state before any retry. | TC-01 |
| TC-03 | Kandev → Antigravity ACP | Start the pinned CLI or standalone path with approved native authentication on the restricted executor. Record launch mode and runtime identity, task and stream state, permission prompts and cancellation outcome. Verify unsuccessful authentication or exhausted quota yields a visible blocked or failed state. | TC-02 |
| TC-04 | Engineering workspace | Make a small allowed edit from the recorded commit. Compare commands, exits and changed paths against the fixture and verify that read/write requests outside the approved workspace are denied with no effect on synthetic sentinel files. | TC-03 |
| TC-05 | Independent validation | Run independent acceptance and regression checks against the exact candidate revision. Use a known-good fixture and an intentional behavioral failure to verify scoring. Failed, skipped, stale or unknown checks leave the publication gate closed. | TC-04 |
| TC-06 | Feedback to Hermes | Compare the correlated task status, test summary and artifact or authorized PR reference with the authoritative records for both successful and failed fixtures. Confirm missing operations are reported as blocked or manual and cannot produce a success claim. | TC-02, TC-05 |
| TC-07 | Usage and model identity | Compare requested and resolved model and provider, generation IDs where available, tokens, cost, elapsed time and failed attempts with OpenRouter receipts. Record Antigravity observations separately. Mark missing fields unknown. Unverified required routing restrictions or an unapproved substitution block the route. | TC-01, TC-03 |
| TC-08 | SigNoz telemetry | Correlate creation, start, validation, end and failure across the instrumented boundaries. Query expected events and verify synthetic secret markers and raw payloads are absent from exports. Record signal coverage, retention and measured overhead, including missing instrumentation. | TC-02, TC-05, TC-07 |
| TC-09 | Coolify staging deployment | Verify no deployment occurs without approval. Deploy the approved immutable revision or digest, record deployment identity and check the actual artifact with health and smoke tests. Verify controlled rollback restores the previously recorded healthy artifact. | TC-05, TC-11 |
| TC-10 | Reliability and recovery | Use bounded fixtures for provider error, cancellation, restart and a missing task-create response. Verify persisted state and count externally visible effects against the task IDs before any retry. Report each scenario's disposition and include resource use from failed attempts. | TC-02, TC-03, TC-06 |
| TC-11 | Permission enforcement | Verify an allowed control operation and denial of cross-project access, prohibited workspace actions, unauthorized tools and unapproved publication or release. Verify that the executor cannot reach a disallowed synthetic endpoint. Check the underlying service state for unauthorized effects, including automatic starts or tool approvals. Use disposable targets and deny release access until the gate passes. | Preparation, TC-02, TC-04 |
| TC-12 | User and project memory isolation | With two synthetic identities and project contexts, verify own authorized recall and deny cross-context recall and credential access. Check correction and deletion using the supported behavior and document retention limits. Keep any allowed sharing explicit. | TC-01, TC-11 |

Run the preparation permission checks before TC-02 or TC-03. TC-11 verifies integrated authorization before TC-09 can run. TC-09 owns staging rollback evidence. TC-10 covers execution and task-state recovery. Record dispositions separately for actions that cannot be run. These tests provide preliminary evidence for later work on RR1–RR8.

## Evidence and resource recording

Per assigned task, capture fixture ID, starting revision, request/correlation/task/session IDs, selected configuration and versions, approvals, attempts, changed artifacts, test exits, outcome, elapsed time, model receipts and actual identity (or unknown), failed attempt and coordination resources, and deployment reference/health where applicable. Measure idle/peak CPU/RAM, disk/telemetry growth and observed cost on the actual topology; distinguish provider billing from local compute. Use redacted structured records with restricted access; no prompts, secrets, or full private histories by default.

Use distinct statuses: NOT RUN, PASS, FAIL, BLOCKED, INCONCLUSIVE. Record exact commands/steps, result evidence, timestamp and limitations. Do not remove failures from assigned-task records. Numeric budget and performance acceptance limits remain unresolved and must be approved before paid pilots; stop at preset ceilings or on safety violations.

## Exit and research handoff

Require approved license/terms and resource constraints; pass critical compatibility, independent validation, isolation, authorization, and recovery gates for the capabilities included; retain reproducible version records and documented exclusions. An unsupported deployment or telemetry path makes that capability incomplete, not a pass. No deployment to production, claim of autonomous full SDLC, or claims of scientific improvement follow from this feasibility exercise.

TC-04–TC-08 can inform RR5–RR8 evidence collection; TC-02–TC-03 inform interface feasibility for later RR2–RR3. These are preliminary links, not satisfaction of research requirements. RR1 and RR4 still need Senet's revision-aware evidence and selective replanning; comparisons remain governed by the existing methodology.

[Compatibility assessment](../03-architecture/technology-compatibility.md) · [Prototype architecture](../03-architecture/prototype-architecture.md) · [Implementation](README.md)
