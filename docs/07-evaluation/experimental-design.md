---
title: Experimental Design
---

# Experimental Design

**Proposed.** The [PR A requirements](../02-requirements/research-requirements.md) remain authoritative for RQ1–RQ4 and preliminary H0/H1. The following defines candidate interventions and outcomes. Margin, stopping and primary contrast decisions require protocol approval. See [statistical analysis](statistical-analysis.md), [metrics](evaluation-metrics.md) and [controlled configurations](ablation-studies.md).

| Experiment | Treatments and control | Primary outcome and interpretation | Secondary outcomes and safeguards |
| --- | --- | --- | --- |
| **E1 · RQ1 · Persistent project intelligence** | Reconstruct authorized context for each task versus reuse revision-aware evidence across tasks. Match available snapshots, evidence categories, retrieval strategy, context ceilings, executor and model. Both arms can use the same retrieval method on their available representation. Run an additional retrieval-matched diagnostic if different retrieval quality could explain the result. | Correct task completion under pinned acceptance and regression checks. Compare within the same task/revision prefix. | Context tokens, retrieval precision and recall, index refresh overhead, latency and cost. Include reconstruction and maintenance costs. |
| **E2 · RQ2 · Selective replanning** | Compare full rebuilding with dependency-aware selective revision after the same controlled requirement, repository or dependency event. An optional no-replanning arm pauses if the old plan becomes unsafe, unauthorized or invalid. Include it only when the episode remains meaningful and count blocked recovery explicitly. | Comparative verified recovery per assigned change event, with a prespecified contrast in redundant work after the applicable correctness and preservation gate. | Report acceptance of the changed behavior, regressions, preservation, missed impact, false invalidation, and recovery latency and cost. Match event timing and initial artifacts. |
| **E3 · RQ3 · Adaptive allocation** | Compare fixed inexpensive eligible model, fixed high-capability eligible model, fixed eligible agent-model pairing, task-only adaptive routing and project-aware adaptive allocation. When isolating model choice, hold role/harness fixed. Freeze the criteria used to characterize inexpensive or high-capability models from pilot data. Match model availability sets, tool support, permissions, execution interfaces, task information and resource ceilings. Task-only routing omits historical and dependency signals from allocation. | Monetary cost per success for specified cloud comparisons, or a preregistered physical resource per success for local comparisons. First establish non-inferiority of correctness and a predefined reliability bound. | Measured latency, actual versus intended identity, fallbacks, retries and escalations. Count failed attempts and disclose disallowed or unavailable model calls. |
| **E4 · RQ4 · Continuous software evolution** | Compare full orchestration with static orchestration, strong partial configurations frozen using development evidence and feasible external systems. Start arms from identical snapshots. Carry each arm’s own authorized state and work forward across the same sequence. | Sustained completion through the predefined milestone sequence with earlier obligations preserved. Compare against the strongest partial configuration chosen before confirmatory evaluation. | Milestone outcomes, cumulative cost, defect or error accumulation, regression rates and late-stage failures. Analyze at repository or sequence level as appropriate. |

## E2 correctness and preservation

Every verified recovery must satisfy the changed requirements and all still-applicable regression obligations. Score each event using the checks defined by the scenario and the approved change. Apply authorization and safety requirements throughout. Operational stops without verified recovery count as non-successes. Use the assigned-event denominator and report missing verdicts and evaluator defects separately under the same rules as assigned tasks. See [outcome rules](evaluation-metrics.md#assigned-task-outcomes).

Compare verified recovery rates and report preservation failures separately. Before interpreting work savings, require the applicable comparative correctness gate, such as a preregistered non-inferiority criterion for recovery or an engineering guardrail for preservation. Neither can waive the required checks for a successful event. Prespecify the efficiency contrast, such as redundant work per assigned event, and retain work from failed or stopped attempts. Reduced work cannot establish superiority when the correctness or preservation gate is violated or unestablished. Pilot evidence and maintainer approval determine margins, guardrails and the final decision procedure. See [statistical analysis](statistical-analysis.md).

## Resource comparison designs

| Comparison | Design and interpretation |
| --- | --- |
| Fixed-budget effectiveness | Assign the same applicable ceilings and compare verified success over assigned tasks. Measure actual consumption and report budget stops. |
| Resource efficiency at comparable correctness | Establish the applicable correctness and reliability criteria, then compare a prespecified resource endpoint, such as cloud cost per verified success or local device-hours per verified success. Retain costs of failed attempts. |
| Multi-objective quality, cost and latency | Report each outcome and its uncertainty. Compare trade-offs or Pareto dominance where the measurements and accounting boundaries are comparable. |

Equal ceilings permit comparison under the same limits. Achieved use can differ. Record actual provider and model identity, auxiliary calls, unsuccessful attempts, local compute, and coordination, sandbox and validation overhead in each arm. See [resource metrics](evaluation-metrics.md#resource-efficiency-and-adaptability).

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
