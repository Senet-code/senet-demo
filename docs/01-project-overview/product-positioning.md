---
title: Product Positioning
---

# Product Positioning

**Confirmed direction · Iteration 3.8.** Senet is a graduation project. Its initial product direction is **Hypothesis B, Project-Aware Adaptive Engineering Platform**. Its long-term vision is **Hypothesis A, Full Agentic Software Factory**. These names describe product choices. The [research hypotheses](../02-requirements/research-requirements.md) address empirical effects.

**Confirmed implementation status.** The [repository baseline](../00-repository-intelligence/gap-analysis.md) establishes documentation and governance tooling only. All product behavior below is **Proposed**.

## The problem Senet will investigate

An engineer changes a shared interface while several tasks are underway. A plan based on yesterday’s callers might omit a newly affected client. Repeating every task could waste time and model budget. Which decisions should survive the change, which checks need to run again, and who should handle the remaining work?

Hypothesis B focuses first on engineers maintaining existing repositories. Senet would connect requirements, code relationships, prior actions and validation results to a particular revision. It would use that evidence to decide how to divide work, where to allocate agents and models, and when to reconsider a decision. A reviewer should be able to challenge the evidence behind each choice.

## From B to A

The initial platform must provide an extensible foundation for the software factory. Each incremental proof of concept should leave reusable project evidence, decision history and review points that later SDLC activities can consume. For example, a later release review should be able to follow a requirement to the change and the checks that still apply. The [decomposition](product-decomposition.md) describes these responsibilities without prescribing services or storage.

Expansion toward A would progressively connect discovery, design, implementation, delivery and maintenance. The [scope boundary](../02-requirements/scope-and-constraints.md) limits what the graduation project undertakes. Product readiness, commercial demand and scientific novelty remain **Unknown**.

## Research framing

**Provisional title**

> Project-State-Aware Adaptive Orchestration for Agentic Software Engineering in Evolving Software Projects

**Inferred opportunity.** The [competitor comparison](competitor-analysis.md) and [literature map](related-work.md) show overlap in memory, delegation, routing and evaluation. The [candidate contribution](research-gap-analysis.md) is to study how these decisions interact when their underlying evidence changes. Any benefit must justify the overhead of keeping that evidence current.

[Project Overview](README.md) · [Research requirements](../02-requirements/research-requirements.md)
