---
title: Research Scope and Constraints
---

# Research Scope and Constraints

## Confirmed planning constraints

Senet is a graduation project with approximately **3–5 developers** and **6–12 months** for development. Funding and compute are limited. The intended setting combines cloud and local inference. The [repository assessment](../00-repository-intelligence/gap-analysis.md) confirms that neither path is integrated.

Academic publication and a possible long-term startup are ambitions. They motivate inspectable evidence and reusable work without committing the team to a publication, launch or deployment.

## Initial boundary

The team will pursue incremental executable proofs of concept on **existing repositories**. The research covers persistent project intelligence, task decomposition, adaptive orchestration, model selection, dynamic replanning and automated validation. [Supporting capabilities](../01-project-overview/product-decomposition.md) are bounded by what is needed to explain and check those decisions.

**Proposed progression.** Start with a change whose requirement and checks can be identified. Follow it with a revision that invalidates some prior evidence. Then compare allocations under resource constraints. Each step should preserve the evidence needed by the next one. This sequence sets a scope boundary. Feasibility remains **Unknown**.

Balance correctness, reliability, cost and latency. Count the time and resources needed to update state and coordinate agents. A cheap failed run cannot demonstrate an efficiency gain. Local compute consumes resources even when no provider bills for it. Data access and human approval constraints limit the eligible choices before optimization.

## Deferred work

- Complete autonomous SDLC operation, autonomous DevOps and continuous production maintenance.
- Enterprise-scale deployment and foundation model training.
- Complete greenfield repository automation. **NL2Repo** remains an exploratory benchmark opportunity and a future expansion target. [NL2Repo-Bench](../01-project-overview/related-work.md) starts from an empty workspace, so it cannot by itself answer the initial question about reusing existing project state.

## Open decisions

**PR B** will address architecture and feasibility, including available hardware, provider eligibility, storage, credential handling and safe execution boundaries. **PR C** will address detailed methodology, benchmark protocols, statistical procedures, outcome definitions and acceptable trade-offs. No stack, budget threshold, benchmark suite or performance target is fixed here.

[Requirements](README.md) · [Research requirements](research-requirements.md)
