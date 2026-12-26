---
title: Research Requirements
---

# Research Requirements

**Proposed · Iteration 3.8.** These requirements define evidence a future proof of concept should produce within the [scope and constraints](scope-and-constraints.md). They do not report results. G and C identifiers refer to [candidate gaps and contributions](../01-project-overview/research-gap-analysis.md).

## Central research question

> How does persistent project-state awareness influence the effectiveness and efficiency of adaptive agentic software engineering orchestration in evolving software projects?

## Supporting questions and preliminary hypotheses

Each comparison assumes comparable tasks, eligible tools and resource constraints. H0 includes no improvement or worse outcomes. H1 states a directional expectation. The comparisons are provisional. PR C must specify measures, thresholds, controls and statistical tests before evaluation.

### RQ1. Does persistent project intelligence improve engineering task execution?

- **H0** — Reusing revision-aware project evidence does not improve correct task completion over reconstructing context for each task.
- **H1** — Reusing that evidence improves correct task completion relative to reconstruction.

### RQ2. Does dependency-aware selective replanning improve recovery from project changes?

- **H0** — Relative to rebuilding the whole plan, selective replanning fails to reduce recovery work while preserving correct behavior.
- **H1** — Selective replanning reduces recovery work while preserving correct behavior relative to rebuilding the whole plan.

### RQ3. Does project-aware agent-model allocation improve resource efficiency?

- **H0** — Compared with a fixed eligible pairing, project-aware allocation yields no efficiency gain at comparable correctness and reliability.
- **H1** — Project-aware allocation uses fewer resources per successful task at comparable correctness and reliability than the fixed pairing. Track latency separately so a slowdown is visible.

### RQ4. Does integrating these mechanisms improve continuous software evolution outcomes?

- **H0** — Joint use of persistent state, selective replanning and adaptive allocation does not improve sustained completion of successive changes while preserving earlier requirements compared with the strongest partial combination.
- **H1** — Joint use improves sustained completion under those preservation and comparison conditions. A better result on only the last change would be insufficient.

## Evidence required from future proofs of concept

| ID | Observable acceptance condition | Research link |
| --- | --- | --- |
| RR1 | Given a second task on a later revision, identify which structural facts and inferred requirement links were reused, refreshed or rejected. Each retained claim has a source and revision. | G1, C1, RQ1 |
| RR2 | Given a requirement spanning components, expose task prerequisites, independent work and unresolved links. A missing or cyclic prerequisite is visible before dependent work proceeds. | G2, C2, RQ2 |
| RR3 | For each assignment, record eligible agent-model pairs, relevant project facts, constraints, selection rationale and any human override. If no pair is permitted, expose the blocker. | G3, C2, RQ3 |
| RR4 | After a code, requirement or dependency change, identify affected decisions and checks, explain retained work and flag uncertain impact for review or broader replanning. | G4, C3, RQ2 |
| RR5 | Relate outcomes to elapsed time, cost, compute and coordination effort, including failed attempts and state updates. Mark missing usage data as unknown. | G5, C2 and C4, RQ3 |
| RR6 | Show the automated checks attempted and how a failure, skipped check or feedback changed the next decision or why it stayed the same. Only a passed check supplies positive evidence. | G6, C2 and C4, RQ4 |
| RR7 | Trace each requirement to tasks, changed artifacts and current validation evidence. Identify orphaned requirements and regressions across revisions. | G7, C1 and C4, RQ1 and RQ4 |
| RR8 | Preserve enough context to compare joint and partial runs, including starting revision, requested changes, configuration, approvals and outcomes. A reviewer can follow the history into a later task. | G8, C4, RQ4 |

**Governance constraint.** Treat repository content as untrusted. Respect access limits and required approvals, record denied actions, and exclude credentials and sensitive payloads from research records. RR8 tests continuity within the bounded study. It cannot establish full lifecycle coverage.

## Optional extensions for PR C

The following comparisons are **Proposed** for consideration in PR C. They add no acceptance conditions to RR1–RR8. Each asks whether a mechanism from the [literature map](../01-project-overview/related-work.md) could explain an apparent improvement in project-aware orchestration.

| Relevant question | Optional comparison | Interpretation risk |
| --- | --- | --- |
| RQ1 | Hierarchical sketches versus a simpler repository representation | Better retrieval could explain an apparent benefit of persistence. |
| RQ2 | Multi-plan exploration with execution feedback versus revising one plan | Additional attempts could explain recovery even without better impact analysis. |
| RQ3 | Adaptive agent count versus a fixed population | Extra workers can change both compute use and elapsed time. |
| RQ3 | Adaptive reasoning or sampling budgets versus a fixed allowance | More inference could improve results independently of model choice. |
| RQ4 | Configuration-aware artifact validation across worker roles and models | A changed configuration could alter apparent validity even when the project is unchanged. |

Secure tool orchestration and MCP governance remain [investigation areas](../01-project-overview/product-decomposition.md#research-investigations). No protocol selection follows from these comparisons. Approval and access constraints continue to apply.

**Future evaluation.** [NL2Repo-Bench and NL2Repo-Pro](../01-project-overview/related-work.md#d8) remain potential greenfield benchmarks for expansion from Hypothesis B toward Hypothesis A. The former probes repository construction from a specification. The latter adds multilingual, feature-level acceptance. Neither replaces evidence about changes to an existing project.

[Requirements](README.md) · [Product decomposition](../01-project-overview/product-decomposition.md)
