---
title: Product Decomposition
---

# Product Decomposition

**Proposed.** These are logical responsibilities of [Hypothesis B and its expansion toward A](product-positioning.md). The grouping distinguishes the decisions under study from the support needed to observe and govern them. It assigns no runtime boundaries, technology or delivery dates.

## Initial research scope

| Capability | Decision or observable result |
| --- | --- |
| Persistent project intelligence | Carry facts, assumptions, provenance and validation outcomes across tasks. Mark what is stale or unknown at the next revision. |
| Dependency-aware task decomposition | Derive tasks and prerequisites from the requested behavior and affected project relationships. Identify work that can proceed independently. |
| Adaptive multi-agent orchestration | Decide which tasks to delegate, coordinate handoffs and reconsider the plan when constraints or outcomes change. A single worker remains a possible choice. |
| Agent and model selection | Match the role, tools and model to task evidence, policy and available resources. Explain why alternatives were rejected. |
| Change-impact analysis | Connect an observed change to affected artifacts, dependent tasks and potentially invalid evidence. Surface uncertainty in that connection. |
| Selective replanning | Reopen affected decisions, preserve justified independent work and escalate when impact cannot be bounded. |
| Quality, cost, latency and resource optimization | Compare feasible allocations using expected correctness, reliability, elapsed time, spend and compute limits. Account for coordination overhead. |

## Supporting capabilities within the initial scope

| Capability | Evidence needed by the research |
| --- | --- |
| Repository ingestion and understanding | Identify the authorized repository revision, relevant files, conventions and available validation commands. Flag missing inputs. |
| Structural and semantic project representations | Distinguish observable relations such as imports and calls from inferred links such as which behavior a requirement describes. Retain the evidence for each. |
| Automated validation | Check changed behavior and relevant existing behavior. Keep failures, skipped checks and unavailable checks distinguishable. Return outcomes to the next decision. |
| Requirements traceability | Follow a requirement through tasks and changes to check results, including unresolved or invalidated links. |
| Human governance | Expose evidence and risk at review points. Record approvals, rejections and overrides before affected work proceeds. |

## Research investigations

**Optional and proposed.** The following mechanisms have precedents. They are candidates for investigation alongside the capabilities above. None is a required implementation choice or an accepted novelty claim.

| Investigation | What prior work already covers | Question for Senet |
| --- | --- | --- |
| Adaptive agent population and scaling | [Agent Forest](related-work.md#d2) studies sampling and voting as the population grows. | Would independent subtasks benefit from more workers once coordination and edit conflicts count? |
| Multi-plan exploration and feedback-driven refinement | [PairCoder](related-work.md#d5) chooses among plans and uses execution feedback to revise them. | Could a changed dependency rule out some plans while preserving others? |
| Hierarchical repository and codebase sketching | [CodeS](related-work.md#d8) generates a directory tree, file sketches and function bodies. | Could an existing project’s sketch be refreshed locally after an edit without missing an affected caller? |
| Adaptive test-time computation | [BEST-Route](related-work.md#d4) chooses a model and sample count. | Would a larger reasoning budget for a risky upstream decision prevent enough rework to pay for itself? |
| Configuration-aware artifact validation | [Kim](related-work.md#d10) compares structural and semantic validity across configurations. | Would a result still support the same requirement after a change of model, role or tool? |
| Secure tool orchestration and MCP governance | [Hou and colleagues](related-work.md#d9) analyze risks and safeguards across the Model Context Protocol server lifecycle. | How could an orchestrator preserve permission boundaries and review evidence across handoffs? MCP adoption remains undecided. |

The [research requirements](../02-requirements/research-requirements.md#optional-extensions-for-pr-c) separate possible comparisons from the initial evidence requirements. Existing access and approval rules apply regardless of the tool protocol.

## Long-term expansion

**Extensible SDLC integration** would let future requirements discovery, architecture review, delivery and maintenance reuse these records. For instance, design review could add a constraint that later changes the set of eligible models. Each extension should preserve the meaning and provenance of earlier decisions. Full autonomy remains [deferred](../02-requirements/scope-and-constraints.md).

## Example of a decision that can change

Suppose a task updates a parser and another edits an independent help page. A new commit changes the parser’s return type. The proposed platform would revisit the parser task, its callers and the checks that exercised the old contract. It could retain the help work if the page makes no claims about the return value. If the page embeds generated examples, that dependency changes the decision. An unresolved link calls for further inspection or review.

This example illustrates the [research requirements](../02-requirements/research-requirements.md). It reports no execution.

[Project Overview](README.md) · [Candidate gaps](research-gap-analysis.md)
