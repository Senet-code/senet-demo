---
title: Selective Replanning
---

# Selective Replanning

**Proposed.** C3 would test which work remains justified after a relevant change in an existing repository. The [three graphs](../03-architecture/project-graph-architecture.md) separate the evidence, the plan and the execution state. [RR4, RR6 and RR7](../02-requirements/research-requirements.md) define the evidence needed.

![Proposed selective replanning and conservative review paths](../../assets/diagrams/selective-replanning.svg)

## Proposed sequence

1. Detect a repository or requirements change, a changed tool assumption or an execution outcome that invalidates a premise. Record source, previous and current revision, and reason.
2. Identify affected facts, relationships and artifacts. Mark uncertainty where dependencies are missing, inferred or stale.
3. Trace affected facts to tasks, assignments and validation evidence. Include dependents and checks that justified accepting work.
4. Invalidate stale decisions and checks. Pause concurrent work relying on them.
5. Preserve independent work with recorded evidence that its premises, constraints and checks still apply.
6. Reconstruct affected tasks and their prerequisite edges. Detect cycles and unresolved prerequisites. Publish a candidate plan revision with retained and invalidated work.
7. Reassess eligible agent-model assignments and approvals, including budget and changed data or tool requirements.
8. Resume ready work against current revision and checkpoint. Reconcile previous artifacts and side-effect receipts before repeating an action.
9. Validate changed behavior and regressions. A failed or missing check prevents completion when the validation policy requires that evidence.
10. Record outcomes and refresh project state. Link validation and resource observations back to the requirement, plan and repository revision.

## Failure handling

| Condition | Proposed response and evidence |
| --- | --- |
| False-positive impact | Record unnecessary invalidation and work repeated. Review whether independent evidence supported retention. |
| False-negative impact | Use regression checks and a fixture with a known affected dependent. If a missed path appears, invalidate earlier acceptance and broaden inspection. |
| Incomplete or stale knowledge | Flag uncertain paths. Require broader inspection or full replanning when independent validity cannot be established. |
| Cyclic or unresolved prerequisite | Block dependent scheduling and ask for clarification or restructure the affected task group. |
| Concurrent edits or merge conflict | Pin the base revision, detect divergence before applying or publishing a patch, and keep conflicting artifacts available for explicit resolution. Recheck affected premises after resolution. |
| Failed validation or high-risk change | Record the failure or skipped check, reconsider the affected plan and seek human review for uncertain or consequential changes. Respect budget and retry limits. |

**Inferred.** [RepoGraph and RepoTrace](../01-project-overview/related-work.md#d3) inform structural and requirements evidence. [PairCoder and SWE-Shift](../01-project-overview/related-work.md#d5) illustrate iteration and a changing workspace. [FeatureLoop and SWE-Milestone](../01-project-overview/related-work.md#d6) motivate preserving earlier behavior across a sequence. None establishes Senet’s recovery effect. PoC-06 aims to test the mechanism. PR C will define comparisons and measures.

[Agent Workflow](README.md) · [PoC roadmap](../06-implementation/proof-of-concept-roadmap.md)
