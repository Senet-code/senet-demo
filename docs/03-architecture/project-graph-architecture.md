---
title: Project Graph Architecture
---

# Project Graph Architecture

**Proposed.** Graph identifiers use the `Graph` prefix. `Graph G1` through `Graph G3` refer to representations. [Research gaps G1–G8](../01-project-overview/research-gap-analysis.md) retain their PR A meanings.

| Representation | Owner and lifetime | Persistence and consistency |
| --- | --- | --- |
| Graph G1 · Project Knowledge Graph | Project-state engine. Lives across tasks and revisions within an authorized project. | Persist fact versions, sources, confidence or freshness and visibility. Direct edges and semantic inferences carry separate evidence. Refresh or supersede affected facts while retaining history needed for traceability. |
| Graph G2 · Task Dependency Graph | Planner, with the orchestrator controlling publication and revision. Lives across a change request and its replans. | Save plan versions and their source facts, prerequisites, assignments and checks. Readiness requires known, satisfied prerequisites under the active revision. |
| Graph G3 · Execution Workflow Graph | Workflow runtime checkpoints under Senet policy. Lives for one run and its resumable attempts. | Checkpoint control flow and references to the active plan and project evidence. Record attempts and side-effect receipts. Recheck authorization, budget and repository revision before resuming. |

**V0.1 design distinction · Iteration 4.2.1.** Under the [detailed architecture](detailed-architecture.md), Core owns reviewed graph facts and plan policy; Kandev owns execution lifecycle and authoritative attempt records. Graph G3 represents runtime state and references, not a competing Core workflow runtime. LangGraph below remains a historical research candidate. New or materially changed graph facts require authorized review as specified in security requirements; stale/unknown necessary context blocks affected work until reconciliation.

## Graph G1 · Project Knowledge Graph

![Proposed project knowledge graph with illustrative relationships](../../assets/diagrams/project-knowledge-graph.svg)

Nodes can describe requirements, architecture and components, files, modules, classes and functions, tests and validation, design decisions, execution history and resource observations. Edges describe structural relationships such as imports and calls, and semantic relationships such as a task implementing a requirement. Project relationships may be cyclic. Each important fact should carry source location or evidence reference, observed revision, observation time, uncertainty or freshness, and a project scope. Distinguish obsolete facts from unknown relationships and from observed deletions.

PostgreSQL with a Python graph abstraction is a candidate. NetworkX or equivalent could analyze bounded subgraphs in memory. Optional pgvector could retrieve semantic candidates, after project and revision constraints are applied. Persist provenance with the canonical facts. A dedicated graph database could improve traversal expressiveness or performance but adds storage, operations and consistency work. Benchmark representative traversals, versioned refresh, recovery and isolation before adding one. Compare simple relational adjacency and local fixtures first. See [technology assessment](technology-assessment.md).

## Graph G2 · Task Dependency Graph

![Proposed task dependency graph with a blocked prerequisite](../../assets/diagrams/task-dependency-graph.svg)

A task carries its objective, prerequisite task references, required artifacts, constraints, execution status, agent-model assignment, validation requirements and links to Graph G1 evidence. An edge points from prerequisite to consumer. A valid execution dependency set can be a directed acyclic graph. Detect strongly connected prerequisite sets and unresolved links before releasing dependent work. Resolve cycles by clarifying constraints, separating shared setup or proposing a joint unit under review. Expose blocked tasks and leave independent work eligible. Version the graph when tasks, evidence, dependencies or checks change.

## Execution Workflow Graph

**Graph G3 · Proposed runtime control flow.**

![Proposed execution workflow with checkpoints and recovery](../../assets/diagrams/execution-workflow-graph.svg)

Observe → Plan → Allocate → Execute → Validate → Complete or Replan. This workflow may loop. Branches pause for approval, record failure, recover using permitted retries, or stop on resource exhaustion, denial or insufficient evidence. LangGraph is the preferred runtime candidate. Checkpoints would preserve workflow progress, including the approval and side-effect references needed to reconcile duplicate deliveries. A successful run requires current validation evidence. Cancellation or exhausted attempts produce explicit incomplete outcomes.

## Cross-graph handoff

Graph G1 informs Graph G2. Graph G2 gives Graph G3 work and prerequisite status. Graph G3 records observed outcomes, which the project-state engine evaluates before refreshing Graph G1. Changes in Graph G1 can invalidate a plan or check in Graph G2. Graph G3 can resume against a revised Graph G2 after verification. Persist references to project, revision, plan version and attempt on each handoff. If a checkpoint and plan disagree, pause and reconcile. Require a stable operation identity and check prior receipts before repeating a side effect. Where writes span systems, treat partial writes as pending or failed until reconciled. See [selective replanning](../05-agent-workflow/selective-replanning.md).

[Architecture](README.md)
