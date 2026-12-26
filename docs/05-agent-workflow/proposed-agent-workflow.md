---
title: Proposed Agent Workflow
---

# Proposed Agent Workflow

**Proposed.** The orchestrator controls the lifecycle and methods for the bounded initial platform. The contributor lifecycle in AGENTS.md describes repository governance. The [execution workflow graph](../03-architecture/project-graph-architecture.md#execution-workflow-graph) describes the proposed runtime.

![Proposed logical agent responsibilities and orchestration](../../assets/diagrams/agent-architecture.svg)

| Responsibility | Proposed work and handoff |
| --- | --- |
| Analyst | Link requirements and repository observations to sources and a revision. Surface uncertainty to the planner. |
| Planner | Propose decomposed tasks, artifacts, checks and dependencies. Return unresolved prerequisites and reasons. |
| Engineer | Make a bounded change in a sandbox. Return a candidate patch, touched artifacts, failed attempts and usage. |
| Reviewer | Run relevant checks, assess candidate artifacts against requirements, and report passes, failures, skips and limits. |
| Senet orchestrator | Own planning control, eligibility, scheduling, approval checks, validation policy, replanning and state transitions. Promote artifacts only against current authorization, revision and evidence. |

An agent may cover multiple roles or be created on demand. The initial proof of concept can execute tasks sequentially. Keep revision checks, cycle detection, accounting and permission evaluation in ordinary software where feasible. Treat agent suggestions as inputs to these functions. Automated checks supplement the review decision and preserve uncertainty for checks that could not run.

## Execution adapters

The preferred OpenHands SDK candidate supplies a composable coding-agent execution environment and conversation state. Deep Agents offers planning, subagents, filesystem context and memory on LangGraph. Their tool, delegation and state features overlap. Combining both could introduce nested planners, duplicated checkpoint state and conflicting model selection. Compare a single harness per run first. A combination would need evidence that Senet retains authority, both layers honor one permission envelope, changes propagate safely and recorded cost includes nested use. Verify the same task with comparable permissions, model and resource limits, including artifact capture, restart, cancellation and budget enforcement. See [technology assessment](../03-architecture/technology-assessment.md).

## Literature ties

[AOrchestra](../01-project-overview/related-work.md#aorchestra) motivates configurable executors and dynamic assignment. [PairCoder](../01-project-overview/related-work.md#paircoder) and [MapCoder](../01-project-overview/related-work.md#mapcoder) illustrate role separation and iterative feedback. [More Agents Is All You Need](../01-project-overview/related-work.md#more-agents-is-all-you-need) examines agent scaling, while [artifact validity](../01-project-overview/related-work.md#artifact-validity) compares specialization and [the framework experience report](../01-project-overview/related-work.md#framework-experience-report) reports integration and execution trade-offs. These are candidate comparisons. Agent population and multi-plan exploration remain optional.

[Agent Workflow](README.md) · [Selective replanning](selective-replanning.md)
