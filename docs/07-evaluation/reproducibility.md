---
title: Reproducibility and Artifacts
---

# Reproducibility and Artifacts

**Proposed.** PoC-07 should demonstrate that another reviewer can reconstruct a run’s starting conditions and compute its reported measures from authorized records. This standard applies to method and evidence fidelity even when a hosted model produces different outputs. See [PoC-07](../06-implementation/proof-of-concept-roadmap.md#poc-07-research-evaluation) and [trust boundaries](../03-architecture/security-and-trust-boundaries.md).

| Record area | Candidate fields |
| --- | --- |
| Identity and provenance | Experiment, configuration, run, repetition and attempt IDs. Senet commit SHA, baseline commit and benchmark version/dataset digest, task identity, repository base and resulting commit SHAs, event schedule and task split. |
| Environment | Runtime and dependency versions, operating system, image digest, available hardware and actual resource limits. Record clock basis, start, stop and event timestamps. |
| Assignment and policy | Agent roles and configuration version, actual and requested model ID, provider and endpoint class, known model build or snapshot, sampling settings and random seeds where supported. Record fallback, retry and escalation decisions. |
| State and authority | Project-state and task-plan revisions, checkpoint references, approved tools, permissions, consent or approval references, exclusions and policy versions. |
| Outcomes and evidence | Terminal status, artifacts and supported digests, test/evaluator version, acceptance and regression verdicts, missing values and reasons, failed attempts and adjudication. |
| Usage and analysis | Input/output tokens and billable classes, tool and evaluation calls, timestamped tariff and usage receipts or estimates, local workload and wall time. Preserve analysis version, aggregation rules and deviation log. |

Hosted model IDs and outputs can drift. Record observable version metadata and provider time windows. Pin versions and seeds where supported, keep the controlled configuration, and repeat when study design permits. Report which steps can be replayed against archived outputs and which need current provider access. Do not collapse missing provider versions into confirmed equivalence.

## Publication and access

Before releasing artifacts, verify author and third-party license terms for code, tests, repositories, datasets, models, images and documentation. Record attribution and release eligibility per artifact. Provide a public manifest, approved instructions and immutable identifiers for released material. Use restricted evaluator records or a controlled reviewer path for data that cannot be redistributed. Keep hidden tests and reference solutions separate from task inputs.

Separate access-controlled raw records from approved redacted summaries. Remove credentials, sensitive repository content, private paths and unrestricted prompts or traces before export. Apply approved retention and deletion rules, least privilege and artifact checks for residual sensitive data. Report withheld categories and how they constrain reproducibility. Where raw evidence cannot travel, publish consented aggregates or independently inspectable redacted evidence as allowed.

Use the target venue’s artifact guidance when preparing availability, functionality and reuse statements. Review tiers and current policy at submission. See the [methodology references](research-methodology.md#methodology-references).

[Evaluation](README.md)
