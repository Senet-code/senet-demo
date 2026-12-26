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
| **G1. Persistent and structured project state for orchestration decisions** | [RepoGraph and RepoTrace](related-work.md#d3) cover code structure and requirement links. [CodeS](related-work.md#d8) generates layered sketches. | Which parts of an existing project’s representation survive a revision, and when does refreshing them cost more than reconstruction? |
| **G2. Dependency-aware dynamic task decomposition** | [SWE-Milestone](related-work.md#d6) reconstructs historical dependencies. [NL2Repo-Pro](related-work.md#d8) supplies feature layers. [8090](competitor-analysis.md) links work orders. | Can a planner discover and update prerequisites without future commits or a supplied dependency order? |
| **G3. Joint project-aware agent and model selection** | [AOrchestra](related-work.md#d4) creates agents with chosen models. [Agent Forest](related-work.md#d2) varies population and [Kim](related-work.md#d10) compares specialization. | Do affected dependents and past failures improve pairing decisions beyond gains attributable to the number and roles of workers? |
| **G4. Change-impact-driven selective replanning** | [PairCoder and SWE-Shift](related-work.md#d5) address feedback-driven plan revision and mid-task disturbances respectively. [Warp](competitor-analysis.md) checks affected dependents. | Can a planner distinguish an unsuccessful attempt from a changed premise, reopen dependent tasks and justify retaining the rest? |
| **G5. Multi-objective quality, cost and latency optimization** | [RouteLLM, contrastive routing and BEST-Route](related-work.md#d4) address model choice and, in BEST-Route, sample count. [Framework overhead](related-work.md#d2) can also vary. | Does project evidence improve cost or latency per correct change once generation effort, state refresh, coordination and downstream repairs count? |
| **G6. Feedback-driven orchestration improvement** | [PairCoder](related-work.md#d5) revises plans. [FeatureLoop and Self-Evolving Coding Agents](related-work.md#d6) examine changing requests and adaptation. | When should feedback update a project fact, the current plan or a later assignment, and how would we tell those effects apart? |
| **G7. Requirements-to-implementation traceability** | [RepoTrace](related-work.md#d3) links requirements to code. [8090](competitor-analysis.md) links work orders to PRs. [NL2Repo-Pro](related-work.md#d8) distinguishes feature acceptance from aggregate test success. | Which requirement links and validation results still justify accepting a change after a revision, especially when some checks pass but a feature remains incomplete? |
| **G8. Extensible full-SDLC integration** | [He and colleagues](related-work.md#d2) survey agents across development stages. [The lifecycle survey and MCP study](related-work.md#d9) examine how agents and tools evolve. | At a later handoff, can reviewers still interpret earlier decisions if tools, permissions or models have changed? Full lifecycle integration remains deferred. |

## Implications for the central claim

**Project-State-Aware Adaptive Orchestration** remains the proposed central research direction. Consider a planner that uses three agents and several alternative plans after a dependency changes. A successful repair could reflect the extra attempts, a better role assignment or more current dependency evidence. The relevant question for C2 is what the evolving project evidence adds when those other explanations are accounted for.

The six [investigation areas](product-decomposition.md#research-investigations) have precedents in this mapping. Their transfer to existing, evolving repositories remains **Unknown**. They refine the comparisons above without creating additional contributions or expanding the initial scope.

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
