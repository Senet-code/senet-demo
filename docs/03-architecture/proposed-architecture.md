---
title: Proposed Architecture
---

# Proposed Architecture

**Proposed.** These layers describe responsibilities for Hypothesis B on existing repositories. The repository baseline and documentation build are **Confirmed**. Integration and performance are **Unknown**. The expectation that replaceable boundaries improve feasibility is **Inferred** and requires the adapter experiments. Hypothesis A remains the long-term direction. See the [PR A gap analysis and C1–C4](../01-project-overview/research-gap-analysis.md) and [RR1–RR8](../02-requirements/research-requirements.md).

**V0.1 design distinction · Iteration 4.2.1.** The [detailed V0.1 logical architecture](detailed-architecture.md) uses Hermes, Kandev and Antigravity as candidate integration slice with Senet-owned intelligence and policy. LangGraph, OpenHands SDK, LiteLLM and other choices below describe earlier research candidates, not the adopted V0.1 runtime or a second orchestrator. PoCs may revisit alternatives only under reviewed decisions.

![Proposed layered system architecture](../../assets/diagrams/system-architecture.svg)

| Layer | Responsibilities | Inputs and outputs |
| --- | --- | --- |
| Presentation and interfaces | UI, API and CLI are possible entry points. Human review and approval apply regardless of interface. | Accept authorized project references, requirements, constraints and review decisions. Report progress, rationale and validation evidence. Deployment and interface choices are open. |
| Senet intelligence | Project-state engine and retrieval, decomposition and dependency planning, agent-model allocation, change detection, impact analysis, selective replanning, validation policy and execution feedback. | Read revision-scoped project evidence. Produce a versioned task plan, eligible assignments, validation obligations and recorded decisions. |
| Workflow runtime | Preferred LangGraph candidate for conditional transitions, execution state, checkpoints and resume. | Schedule ready tasks and preserve execution progress. Ask Senet’s policy how to proceed after validation, conflicts, approvals or resource changes. |
| Execution and integrations | Preferred OpenHands SDK execution adapter and LiteLLM model access. Sandboxed tools, Git and repository connectors, storage, telemetry and credential management. Skills and MCP are proposed tool interfaces. | Consume authorized task envelopes and return artifacts, usage, provenance and outcomes. Providers and harnesses stay behind explicit contracts. |

## Replaceable boundaries

- The repository connector returns a pinned revision and observed changes. The project-state engine owns which facts and validation results remain current.
- The planner hands the runtime a versioned task graph. LangGraph would supply control flow primitives. Senet owns readiness, allocation, approval, retry and invalidation decisions.
- Executors receive the task, revision, approved capabilities, chosen model and sandbox limits. They return a candidate artifact and evidence. The orchestrator compares revision and authorization before accepting or publishing effects.
- Model access translates an authorized assignment into a provider request and reports identity, failures and usage. Credential resolution and telemetry redaction happen at that boundary.
- Persist research facts, plans and runtime checkpoints with separate ownership. Export versioned research records to support comparisons across adapters. See the [three-graph design](project-graph-architecture.md).

A small implementation could run these responsibilities in one process with isolated workers. Separate services may offer operational isolation but add deployment and failure modes. A simpler control loop is a fallback if the workflow library makes resumption or policy ownership difficult to test. Iteration 4 owns interfaces, schema and deployment specifications.

## Minimum viable research platform

The following **proposed** capabilities connect the platform to PR A evidence. Links are evidence targets for planned PoCs. The experiments and acceptance thresholds belong to PR C.

| Research-critical capability | Evidence and contribution | PoC |
| --- | --- | --- |
| Repository ingestion and structural code indexing | RR1 and RR7 · C1 · inspectable source revision and structural facts | 01 |
| Persistent project state and project-aware retrieval | RR1, RR7 and RR8 · C1 and C4 · reuse, invalidation and recovery across revisions | 01, 04 |
| Task dependency planning | RR2 · C2 · ready tasks and explicit unresolved prerequisites | 05 |
| Agent execution abstraction | RR3, RR5 and RR6 · C2 and C4 · comparable adapters and observable outcomes | 02 |
| Adaptive model allocation | RR3 and RR5 · C2 · eligibility, override and resource evidence | 03, 05 |
| Change detection and selective replanning | RR4 and RR7 · C3 · affected work and justification for preserved results | 04, 06 |
| Automated validation | RR6 and RR7 · C2 and C4 · check status and requirement links | 02, 06 |
| Cost and execution monitoring | RR5 and RR8 · C4 · usage, failure categories and configuration | 03, 07 |
| Experimental evaluation harness | RR5–RR8 · C4 · comparable inputs and inspection of decisions and outcomes | 07 |

Human approvals, reusable skills, tool integrations and UI support the platform. The initial interface could capture approval through a CLI or other simple review channel. Least privilege, isolation and human governance apply throughout. Advanced parallel execution, full greenfield generation, autonomous SDLC and enterprise deployment remain future expansion.

**Unknown.** Adapter interoperability, state recovery, hardware capacity, provider eligibility, impact coverage, effective isolation and comparability of recorded runs require evidence. See [candidate technologies](technology-assessment.md), [security boundaries](security-and-trust-boundaries.md) and [PoC gates](../06-implementation/proof-of-concept-roadmap.md).

[Architecture](README.md)
