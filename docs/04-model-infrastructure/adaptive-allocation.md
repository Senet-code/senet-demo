---
title: Adaptive Agent and Model Allocation
---

# Adaptive Agent and Model Allocation

**Proposed.** Senet determines which agent-model pairing is intended for a task. The workflow runtime applies the decision and the access adapter reports what actually ran. Research contribution C2 concerns conditioning decisions on evolving project evidence. See [PR A research gaps](../01-project-overview/research-gap-analysis.md) and [RR3 and RR5](../02-requirements/research-requirements.md).

![Proposed policy for adaptive orchestration and allocation](../../assets/diagrams/adaptive-orchestration.svg)

## Eligibility and selection

1. Identify the task objective, revision, dependencies, validation obligations and resource limits. Check user authorization, project policy, data restrictions, tool-use support, context limits, model availability and execution requirements for each pairing.
2. Compare eligible candidates using profiles with version, endpoint class, benchmark or pilot source, date, sample context, measured quality, reliability, cost, latency and unknown fields. Refresh profiles when models, tools or host capacity change. Give local and cloud candidates the same eligibility and evidence rules.
3. In manual mode, validate the user’s choice against the same constraints and record the reason and override. In automatic mode, record the alternatives and rationale. A hypothetical policy might reserve more validation for a high-impact change and choose a lower-cost eligible pairing for a bounded edit. Thresholds and ranking remain open.
4. Bind the decision to the task revision, model, resources and permissions. Record the chosen and actual assignment, fallback and override events, and complete usage including failures. If candidates are absent or evidence insufficient, report the blocker or request human guidance.
5. On timeout, tool mismatch or capacity failure, distinguish retrying the same approved assignment from reallocating. Consider remaining budget, approval and limits. Stop or pause when no eligible transition exists.

Conditional preferences and uncertainty matter when a cheaper model creates downstream rework. Capture accuracy and reliability of edits separately from latency and monetary cost. Test manual and automatic selection under mismatched capabilities, over-budget execution, stale profiles, unavailable providers and a revision that changes validation obligations.

## Research comparisons

[RouteLLM](../01-project-overview/related-work.md#routellm) addresses model-only routing. [AOrchestra](../01-project-overview/related-work.md#aorchestra) combines dynamic executors with model choice. [BEST-Route](../01-project-overview/related-work.md#best-route) adds test-time sample selection, and [Cost-Aware Contrastive Routing](../01-project-overview/related-work.md#cost-aware-contrastive-routing) considers cost and a changing pool. The open question for Senet is whether changing project evidence improves eligible assignments and downstream outcomes. Adaptive agent count or reasoning budgets remain optional PR C comparisons. Iteration 4 owns the final algorithm.

[Model Infrastructure](README.md) · [Agent workflow](../05-agent-workflow/proposed-agent-workflow.md)
