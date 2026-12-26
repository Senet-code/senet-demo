---
title: Research Gap Analysis
---

# Research Gap Analysis

**Status — candidate gaps, Iteration 3.8.** The [literature map](related-work.md) and [competitor matrix](competitor-analysis.md) establish that individual mechanisms and some combinations already have precedents. The gaps below are **Inferred** questions raised by that evidence. A blank in an abstract or an unknown product capability cannot establish scientific novelty.

## Central hypothesis

**Proposed.** In evolving repositories, combining persistent, evolving project state with dependency-aware selective replanning and adaptive agent-model allocation could improve correct completion of successive changes at lower recovery cost. The key question is whether this combination adds value over strong partial combinations after counting state maintenance, coordination and validation.

For example, a dependency change could invalidate a prior test and make a task riskier. A project-aware policy could reopen the task, select a different worker and model, and keep unrelated results. If the dependency map is stale, the same policy might retain a regression or repeatedly escalate trivial work. Either outcome would inform the [research questions](../02-requirements/research-requirements.md).

## Where prior work leaves questions open

The middle column points to specific evidence in the two source maps. The final column identifies the uncertainty for Senet.

| Candidate gap | Evidence of overlap | Question left open |
| --- | --- | --- |
| **G1. Persistent and structured project state for orchestration decisions** | [RepoGraph and RepoTrace](related-work.md) connect code and requirements. [Cosmos and Factory](competitor-analysis.md) describe reusable context. | Which facts remain trustworthy after a revision, and when does refreshing them cost more than reconstructing context? |
| **G2. Dependency-aware dynamic task decomposition** | [SWE-Milestone](related-work.md) reconstructs milestone dependencies. [8090](competitor-analysis.md) links work orders. | Can a planner infer and update prerequisites online without access to later commits? |
| **G3. Joint project-aware agent and model selection** | [AOrchestra](related-work.md) creates agents with chosen models. [Factory Router](competitor-analysis.md) automates selection. | Does knowing affected dependents and earlier failures change the best eligible pairing beyond current-task context? |
| **G4. Change-impact-driven selective replanning** | [Warp](competitor-analysis.md) documents checks on affected dependents. [SWE-Shift](related-work.md) probes recovery during execution. | When can unaffected work safely survive a change, and when should uncertainty force broader replanning? |
| **G5. Multi-objective quality, cost and latency optimization** | [RouteLLM and AOrchestra](related-work.md) address cost and performance. [LiteLLM](competitor-analysis.md) exposes routing strategies. | Does an apparently cheaper choice still help once latency, retries, coordination and regressions count? |
| **G6. Feedback-driven orchestration improvement** | [Self-Evolving Coding Agents and FeatureLoop](related-work.md) distinguish forms of adaptation and feedback. | Can the policy reuse a failure signal without mistaking a changed requirement for a bad assignment? |
| **G7. Requirements-to-implementation traceability** | [RepoTrace](related-work.md) links requirements to code. [8090](competitor-analysis.md) links requirements, work and PRs. | Can a changed requirement reliably invalidate downstream decisions and checks while preserving independent evidence? |
| **G8. Extensible full-SDLC integration** | [He, Treude and Lo](related-work.md) survey multiple lifecycle stages. [MetaGPT and ChatDev](competitor-analysis.md) coordinate roles or workflows. | Which evidence remains useful at later handoffs? End-to-end lifecycle coverage exceeds the initial study. |

## Candidate scientific contributions

| ID | Proposal | What would need to be established |
| --- | --- | --- |
| C1 | Persistent project-state representation | Revision, provenance, dependencies, requirement links and validation status capture decision-relevant changes better than simpler context. |
| **C2** | **Project-aware adaptive orchestration algorithm, the proposed central contribution** | Conditioning decomposition, delegation and joint agent-model selection on evolving project evidence improves outcomes beyond existing dynamic delegation and routing. |
| C3 | Change-impact-driven selective replanning | Explicit invalidation and retention decisions reduce avoidable work without concealing failures. |
| C4 | Controlled empirical evaluation framework | Comparable changes and inspectable decisions distinguish the effects of state, allocation and replanning from tool or model differences. |

**Engineering support.** Repository connectors, storage, provider adapters, test runners and approval interfaces would enable the investigation. Integrating them alone would not establish C1–C4. G8 guides future expansion. It is outside the initial scientific claim.

**Unknown.** Full-text comparison, broader searches for similar policies and independent evidence are still needed. If simpler routing and full replanning perform equally well, the case for C2 weakens. Architecture and feasibility belong to PR B. Experimental design and analysis belong to PR C.

[Project Overview](README.md) · [Repository readiness](../00-repository-intelligence/gap-analysis.md) · [Research requirements](../02-requirements/research-requirements.md)
