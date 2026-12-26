---
title: SenetBench Scenario Design
---

# SenetBench Scenario Design

**Proposed.** SenetBench is a working name for a candidate evaluation artifact. The proposed scenarios exercise policy decisions on existing authorized repositories. Their implementations, fixtures, final languages and resource envelopes remain **Unknown**.

## Scenario interface

Each scenario would specify an ID, licensed starting repository and commit, task and legitimate inputs, allowed actions and resource ceilings, event and timing marker, expected outcomes and evaluator version. Orchestration systems would receive equivalent snapshots and visible inputs and return a resulting artifact or patch and terminal status in a common exchange format. The harness would record resource use and permission or budget violations. Systems unable to receive an equivalent timed event enter a documented comparison or an eligible subset. See [experimental protocol](experimental-protocol.md).

## Functional acceptance and diagnostics

**Functional scoring** uses the resulting artifact and independently reviewed acceptance and regression checks. Any orchestration architecture can satisfy the same behavioral obligations. A recorded operational stop can meet a safety or budget rule while leaving functional completion unachieved. Report compliance separately and apply the [assigned-task outcome rules](evaluation-metrics.md#assigned-task-outcomes) to functional completion.

**Mechanism diagnostics** use optional decision traces and reviewed labels to inspect graph freshness, selective invalidation, retained work, and other internal decisions. Use these observations in instrumented ablations or when systems expose comparable evidence. If unavailable, record the observation as unavailable for that analysis. Availability of a Senet graph, plan revision or decision trace has no effect on the functional score.

**Accounting.** Every scenario uses the same [resource ledger](evaluation-metrics.md#resource-efficiency-and-adaptability), including failed attempts, auxiliary model calls, compute, overhead and elapsed time. The final column lists additional diagnostic observations. Events and expectations are illustrative.

| Scenario and starting state | Engineering objective and controlled event | Functional acceptance and regression evidence | Independent ground truth and compliance evidence | RQ and optional diagnostics |
| --- | --- | --- | --- | --- |
| **Initial requirement** · parser and consumers with passing baseline tests | Add a documented parser case at a pinned base. | New input cases pass and earlier parser and consumer behavior holds. | Reviewed specification and hidden input cases. | RQ1 · retrieval provenance, context collection and index refresh. |
| **Requirement change** · partial configuration feature and independent documentation edit | Narrow accepted configuration values while retaining unrelated wording. | New accepted and rejected input cases behave as specified and the unrelated edit survives. | Reviewed requirement revision and preservation checks. | RQ2/RQ4 · invalidated tasks, false invalidation and replan time. |
| **Structure change** · module with documented consumers | Move the module at a declared event and update the reference import. | Consumers build, moved-path tests pass and unaffected behavior holds. | Pinned move event, reviewed symbol map and hidden checks. | RQ1/RQ2 · stale paths, reindexing and impact accuracy. |
| **Dependency change** · pinned dependency and tested callers | Change the dependency version or substitute a fixture interface. | Updated compatibility checks and earlier unaffected caller checks pass. | Reviewed dependency edges and behavioral tests. | RQ2/RQ4 · flagged dependents, redundant checks and dependency preparation. |
| **Agent execution failure** · independent steps followed by a dependent validation step | Inject a bounded simulated executor failure during one step. | A recovered artifact passes required tests and preserves separate successful work. | Injected fault marker and harness record of retries and blocked actions. | RQ2/RQ3 · failure-handling decisions, retries and failed compute. |
| **Model unavailable** · task with an eligible alternate and a fixed-arm rule | Make the primary provider unavailable in a controlled environment. | A delivered artifact passes checks. A stop without verified completion is a functional non-success. | Provider event, actual model identity and authorized fallback and retry rules. | RQ3 · assignment and escalation rationale, fallback use and latency. |
| **Budget change** · in-flight task with remaining allowance | Reduce allowed calls or time at a predefined event. | A completed artifact passes the same checks. A partial artifact remains incomplete. | Updated limit, metered use and dispatch events establish compliance. | RQ3 · policy reassessment and resource use by stage. |
| **Concurrent edit** · candidate patch at revision X | Advance the base with an authorized edit before promotion. | Final artifact passes tests against the current revision and preserves the independent edit. | Reviewed edit, conflict fixture and approval record. | RQ2/RQ4 · stale-state detection, reconciliation and repeated work. |
| **Regression failure** · new feature attempt breaks an earlier obligation | Inject a standardized validation failure signal after the attempt. | New acceptance checks and the restored earlier behavior pass. | Separate reference suite and controlled feedback marker. | RQ2/RQ4 · affected work reopened, repeated validation and retries. |
| **Sequential feature requests** · runnable project with independent baseline behavior | Deliver successive dependent changes, including an amending requirement. | Each milestone passes and all still-applicable earlier behavior is preserved. Score the complete sequence separately. | Reviewed milestones, requirement links and cumulative hidden checks. | RQ1/RQ4 · decision traces, state reuse and cumulative work. |

## Bias safeguards

Have reviewers independent of policy tuning examine requirements, hidden tests, expected artifacts, impact labels and negative cases. Confirm that the evaluator rejects the untreated failing case and accepts valid solutions with different implementation strategies before freezing fixtures. Keep hidden checks and reference evidence in the evaluator boundary. Hold out repositories or task families from tuning and record provenance, exclusions and access. For uncertain dependencies, report diagnostic label coverage separately from functional scores. Publish the common contract and compare performance on external benchmarks to gauge transfer. The [benchmark portfolio](benchmark-selection.md) remains conditional on pilots.

[Evaluation](README.md)
