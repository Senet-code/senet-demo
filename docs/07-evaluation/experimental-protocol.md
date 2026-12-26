---
title: Experimental Protocol
---

# Experimental Protocol

**Proposed.** Apply this sequence after the [PoC gates](../06-implementation/proof-of-concept-roadmap.md) demonstrate that tasks, treatment switches, permissions and evaluators can be controlled. PR B’s [trust boundaries](../03-architecture/security-and-trust-boundaries.md) govern every arm.

![Proposed experimental sequence and held-out evaluation boundary](../../assets/diagrams/experimental-protocol.svg)

1. Register the objectives, allowed data, task inclusion and duplicate rules, dataset release, split, study population and exclusions before accessing confirmatory outcomes.
2. Separate exploratory tasks and repositories where possible. Use pilots for tuning, feasibility and power estimation. Freeze policy versions, templates and evaluator before accessing the confirmatory tasks.
3. Pin base commit, fixture and dataset revision, toolchain, dependency/image digests and event schedule. Freeze allowed reference material.
4. Start isolated workspaces from matching snapshots. Keep private test suites, gold patches and evaluator credentials in a separate execution boundary. Agents access only authorized inputs, tools and explicitly allowed feedback. Keep network access restricted.
5. Set the treatment, baseline, applicable restrictions and versioned launch settings. Test eligibility and factor switches on development fixtures. Pin agent, model, provider, tool and analysis configuration wherever supported.
6. Set request, cost, compute, attempt, timeout and wall-clock caps, approval points and retry eligibility. Use the same policy envelope in each arm. Record which caps include evaluation overhead and wait time.
7. Randomize or counterbalance eligible arm order within task/repository blocks using recorded seeds and schedules. Keep causally dependent stages within a sequence ordered. Balance provider time windows and avoid shared caches or project state across arms.
8. Execute with explicit stopping and record each attempt, transition, allocation, change injection, approval, artifact and observed cost. Persist starting and resulting revisions. Compare the same event schedule across eligible arms.
9. Validate in separate evaluators with isolated acceptance and regression checks. Preflight each setup with untreated and reference behavior where permitted. Compare results at required milestones and preserve hidden evidence until access is authorized.
10. Preserve every assignment and attempt. Record observed failures, operational stops, missing outcomes and evaluator defects separately. Apply frozen adjudication rules and report any resulting denominator changes. Repeat per the frozen schedule and keep restart and retry identities linked and counted.
11. Analyze according to the approved procedure. Report results with lineage, denominators, uncertainty, threats, deviations and resource usage. Keep case studies, exploratory findings and confirmatory contrasts identifiable.

## Stops, retries and failures

Stop a run when applicable acceptance and regression checks conclude, declared budgets or timeouts expire, authorization changes, security or safety conditions trigger, or the prescribed attempts are exhausted. Pause for required human approval. An approved retry handles a predefined recoverable failure within the same arm and caps. Use a bounded attempt rule frozen with the protocol. Treat a changed model under an adaptive design as an explicit, authorized transition. For a fixed arm, apply its declared unavailability rule. Repeat a run only under prespecified infrastructure criteria, preserving the original record and cost.

| Class | Examples and handling |
| --- | --- |
| Observed failure | A valid evaluator verdict establishes an unsatisfied acceptance or regression obligation. Retain the outcome and actual attempts in the assigned-task accounting. |
| Operational stop | A recorded terminal timeout, exhausted budget or authorization blocker without verified completion. Count as a known non-success while preserving the stop reason. |
| Infrastructure or provider incident | Source service outage or invalid sandbox startup. Preserve reason and attempted usage. Rerun only under the approved policy and report sensitivity. |
| Evaluator or dataset defect | Missing required test, scoring ambiguity or broken pinned harness. Use a prespecified adjudication process with reviewers blinded to treatment where possible. Keep disputed cases and report coverage. |
| Missing observation | Lost telemetry or unavailable verdict. Mark the field and why. Distinguish unresolved outcome from observed failure. |
| Governance stop | An operational stop involving policy denial, leaked evidence or unexpected data access. Keep the blocked result and quarantine sensitive artifacts. Follow the scope and data controls before resuming. |

Freeze comparative baselines, primary endpoints, family of tests, sample limits, adjudication rules and stopping conditions before confirmation. Record benchmark overlap and keep confirmatory evaluation independent of policy tuning. Report assigned-task success, observed-case results and unresolved-outcome sensitivity using the [outcome rules](evaluation-metrics.md#assigned-task-outcomes). See [reproducibility](reproducibility.md) and [threats to validity](threats-to-validity.md).

[Evaluation](README.md)
