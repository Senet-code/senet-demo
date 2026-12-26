---
title: Experimental Design
---

# Experimental Design

**Proposed.** The [PR A requirements](../02-requirements/research-requirements.md) remain authoritative for RQ1–RQ4 and preliminary H0/H1. The following defines candidate interventions and outcomes. Margin, stopping and primary contrast decisions require protocol approval. See [statistical analysis](statistical-analysis.md), [metrics](evaluation-metrics.md) and [controlled configurations](ablation-studies.md).

| Experiment | Treatments and control | Primary outcome and interpretation | Secondary outcomes and safeguards |
| --- | --- | --- | --- |
| **E1 · RQ1 · Persistent project intelligence** | Reconstruct authorized context for each task versus reuse revision-aware evidence across tasks. Match available snapshots, evidence categories, retrieval strategy, context ceilings, executor and model. Both arms can use the same retrieval method on their available representation. Run an additional retrieval-matched diagnostic if different retrieval quality could explain the result. | Correct task completion under pinned acceptance and regression checks. Compare within the same task/revision prefix. | Context tokens, retrieval precision and recall, index refresh overhead, latency and cost. Include reconstruction and maintenance costs. |
| **E2 · RQ2 · Selective replanning** | Compare full rebuilding with dependency-aware selective revision after the same controlled requirement, repository or dependency event. An optional no-replanning arm pauses if the old plan becomes unsafe, unauthorized or invalid. Include it only when the episode remains meaningful and count blocked recovery explicitly. | Redundant recovery work per injected change, with recovery correctness and preservation gates. A stopped run cannot provide evidence of efficient successful recovery. | Correct recovery, preserved work, missed impact, false invalidation, regressions, recovery latency and cost. Match event timing and initial artifacts. |
| **E3 · RQ3 · Adaptive allocation** | Compare fixed inexpensive eligible model, fixed high-capability eligible model, fixed eligible agent-model pairing, task-only adaptive routing and project-aware adaptive allocation. When isolating model choice, hold role/harness fixed. Freeze the criteria used to characterize inexpensive or high-capability models from pilot data. Match model availability sets, tool support, permissions, execution interfaces, task information and resource ceilings. Task-only routing omits historical and dependency signals from allocation. | Monetary cost per success for specified cloud comparisons, or a preregistered physical resource per success for local comparisons. First establish non-inferiority of correctness and a predefined reliability bound. | Measured latency, actual versus intended identity, fallbacks, retries and escalations. Count failed attempts and disclose disallowed or unavailable model calls. |
| **E4 · RQ4 · Continuous software evolution** | Compare full orchestration with static orchestration, strong partial configurations frozen using development evidence and feasible external systems. Start arms from identical snapshots. Carry each arm’s own authorized state and work forward across the same sequence. | Sustained completion through the predefined milestone sequence with earlier obligations preserved. Compare against the strongest partial configuration chosen before confirmatory evaluation. | Milestone outcomes, cumulative cost, defect or error accumulation, regression rates and late-stage failures. Analyze at repository or sequence level as appropriate. |

## Comparison units

Pair by the task or sequence and starting revision. Block by repository and task family when feasible. An evolution episode can contain multiple dependent tasks and repeated observations within the same arm. Treat these as correlated. Counterbalance eligible execution order. Case studies deliberately include contrasting changes and report decision traces and negative cases with their context. See the [protocol](experimental-protocol.md).

## Optional experiments

These investigations remain outside the required initial evaluation. Decide whether to include them after the core PoC gates and resource measurements. If feasible, use the [PR A literature](../01-project-overview/related-work.md) as a starting point.

| ID | Comparison and relevance | Cost and confounding |
| --- | --- | --- |
| **E5** | Greenfield generation on NL2Repo-Bench or NL2Repo-Pro for future Hypothesis A expansion. | Long build and test loops. Whole-repository setup and language support differ from evolving an existing project. |
| **E6** | Fixed versus adaptive agent population, informed by Agent Forest. | Extra inference, coordination and parallel compute. Match ceilings and account for model/harness substitutions. |
| **E7** | Single plan versus multi-plan exploration, informed by PairCoder and MapCoder. | Extra plans consume tokens and validation time. Match sample budgets so plan diversity can be distinguished from more attempts. |
| **E8** | Flat versus hierarchical project representation, informed by CodeS. | Index maintenance, different context assembly and search quality. Measure retrieval separately from persistence. |
| **E9** | Fixed versus adaptive test-time reasoning budget, informed by BEST-Route. | Provider metering and exposed reasoning controls vary. Match ceilings and record achieved budgets separately. |
| **E10** | Artifact validity across agent configurations, informed by Kim’s artifact validity study. | Rubric development and expert review require time. Separate evaluator agreement, role specialization and backend quality. |
| **E11** | Alternative routing policies, informed by RouteLLM, AOrchestra and contrastive routing. | Calibration and fallback costs vary. Freeze model pools and account for the classifier, extra calls and actual provider identity. |

[Evaluation](README.md)
