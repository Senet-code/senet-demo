---
title: Research Methodology
---

# Research Methodology

**Confirmed.** PR A established the initial product and research questions. PR B describes a proposed architecture and seven evidence gates. **Proposed.** Design Science Research provides the artifact-development cycle. Controlled empirical software engineering experiments estimate mechanism effects, benchmarks supply comparable workloads, and software evolution case studies expose sequences and failures that aggregate scores can hide. Comparative baselines and factorial or nested ablations support statistical inference. **Inferred.** Repeated, interdependent changes are the most direct setting for the project-state hypothesis. **Unknown.** Implementation readiness, measurement precision, comparative performance and novelty require further evidence.

![Proposed research methodology from problem framing through communication](../../assets/diagrams/research-methodology.svg)

| Design Science Research activity | Senet evidence and milestone |
| --- | --- |
| Identify the problem and motivation | PR A documents the existing-repository problem, literature overlap and G1–G8. Review full texts before settling the contribution claim. |
| Define objectives | C1–C4, RQ1–RQ4, the preliminary hypotheses and RR1–RR8 define what the artifact and evaluation must address. |
| Design and develop | PR B proposes the graph and workflow boundaries. Iteration 4 defines algorithms and contracts. PoC-01 through PoC-06 progressively exercise them. |
| Demonstrate | Trace an authorized change through retrieval, planning, execution, validation and replan. Use versioned evidence from PoCs and representative case studies. |
| Evaluate | Use PoC-07, benchmark pilots, comparisons and ablations. Freeze confirmatory decisions after exploratory work. |
| Communicate | Report methods, results, uncertainties, failures and artifact access. Review the paper and artifact package against the planned scope. |

Sources for these connections are the [PR A literature map](../01-project-overview/related-work.md), [scope and constraints](../02-requirements/scope-and-constraints.md), [PoC roadmap](../06-implementation/proof-of-concept-roadmap.md) and [development roadmap](../06-implementation/development-roadmap.md).

## Exploratory and confirmatory work

Pilots check harnesses, task feasibility, measurement reliability, resource needs and factor separability. Exploratory studies can refine configurations and outcomes on development tasks. Tag their results and record the changes they motivate. Confirmatory work uses a separately frozen task set and approved hypotheses, primary metrics, thresholds, comparisons and stopping rules. Later deviations are reported as such. Case studies purposefully sample contrasting project changes and record process evidence. They inform mechanisms and boundary conditions, while experimental estimates use the declared study population. See the [protocol](experimental-protocol.md) and [statistical plan](statistical-analysis.md).

## Conceptual model

A decision event is indexed by *t*. The same repository revision can span several events.

```text
S_t     = (K_t, D_t, H_t, R_t, E_t)
A_t     = π(S_t, T_t, B_t)
S_(t+1) = F(S_t, A_t, O_t, Δ_t)
```

| Symbol | Conceptual meaning and graph connection |
| --- | --- |
| S_t | Available project state at event t, scoped to authorized evidence and its revisions. |
| K_t | Project facts, artifacts and provenance from Graph G1. |
| D_t | Structural dependencies in Graph G1 and task prerequisites in Graph G2. Keep project and task relationships distinguishable. |
| H_t | Historical execution, check and resource outcomes observed by Graph G3 and carried into Graph G1 as evidence. |
| R_t | Requirements, permissions and constraints linked to Graph G1 and materialized as obligations in Graph G2. |
| E_t | Current execution status, approvals, checkpoint and active plan reference in Graph G3. |
| T_t | Requested engineering task or eligible work item, linked to Graph G2 and its objective. |
| B_t | Remaining allowed resources, such as cost, elapsed execution time and compute. |
| π and A_t | Policy and chosen action, such as selecting a task, assigning an eligible agent and model, pausing or requesting a replan. |
| O_t and Δ_t | Observed execution and validation outcome, and external change such as a new revision, requirement or dependency. |
| F and S_(t+1) | Transition and resulting state after recording outcomes, refreshing facts, invalidating stale decisions and updating applicable plan and runtime references. |

This abstraction describes evidence and decision boundaries. Iteration 4 specifies algorithms, interfaces and schemas. The symbol A_t denotes an action. The ablation factor A denotes adaptive allocation. See [three-graph architecture](../03-architecture/project-graph-architecture.md).

## Research traceability

![Proposed traceability from PR A and PR B to experimental evidence](../../assets/diagrams/research-traceability.svg)

Abbreviations in the table refer to the [candidate gaps and contributions](../01-project-overview/research-gap-analysis.md), [authoritative research questions, hypotheses and requirements](../02-requirements/research-requirements.md), [architectural mappings](../03-architecture/proposed-architecture.md#minimum-viable-research-platform), [PoC gates](../06-implementation/proof-of-concept-roadmap.md), [configurations](ablation-studies.md), [benchmark portfolio](benchmark-selection.md) and [metrics](evaluation-metrics.md).

| Gaps and contributions | Questions and requirements | Mechanism and PoC | Candidate contrast and task source | Primary and secondary evidence |
| --- | --- | --- | --- | --- |
| G1, G7 · C1 | RQ1 · RR1, RR7 | Graph G1 retrieval and revision-aware fact reuse · PoC-01, PoC-04 | E1 · Cfg-100 vs Cfg-000 on related SenetBench tasks and eligible FeatureLoop prefixes | Verified success over assigned tasks · retrieval precision/recall, context tokens, refresh time and cost |
| G2, G4 · C2, C3 | RQ2 · RR2, RR4 | Graph G2 dependencies and selective invalidation · PoC-05, PoC-06 | E2 · Cfg-101 vs Cfg-100 under controlled SenetBench changes and eligible SWE-Shift cases | Verified recovery over assigned events and gated redundant-work contrast · missed impact, false invalidation, regressions and cost |
| G3, G5 · C2, C4 | RQ3 · RR3, RR5 | Graph G2 assignment and Graph G3 execution and usage receipts · PoC-02, PoC-03, PoC-05 | E3 · Cfg-110 vs Cfg-100 plus fixed and task-only comparators · same eligible SWE-bench Pro public or SenetBench tasks | Cost or compute per success within correctness and reliability bounds · latency, actual identities, retries and escalations |
| G6–G8 · C1–C4 | RQ4 · RR6–RR8 | Cross-graph feedback, cumulative checks and trace evidence · PoC-04–PoC-07 | E4 · Cfg-111 vs frozen strongest partial and Cfg-000 · SWE-Milestone, FeatureLoop or SenetBench sequences | Sustained milestone success · cumulative costs, regressions and requirements preserved |

The RR identifiers specify observable engineering evidence. RR2 and RR3 include execution and authorization gates, RR5 and RR8 specify accounting and reproducibility, and RR7 requires traceability across revisions. Treat these as acceptance or governance constraints across all arms. RQ1–RQ4 supply the scientific questions. The existing governance constraint applies in every condition.

## Methodology references

- Ken Peffers, Tuure Tuunanen, Marcus A. Rothenberger and Samir Chatterjee. *A Design Science Research Methodology for Information Systems Research*. JMIS 24(3), 45–77, Winter 2007–08. Its six activities motivate the roadmap mapping above. [Journal record](https://www.jmis-web.org/articles/765) · [DOI](https://doi.org/10.2753/MIS0742-1222240302)
- Claes Wohlin, Per Runeson, Martin Höst, Magnus C. Ohlsson, Björn Regnell and Anders Wesslén. *Experimentation in Software Engineering*. Springer, 2012. Its experiment planning, operation and interpretation focus informs the study protocol. The Lund record verified the metadata when the publisher page was unavailable. [Lund University record](https://portal.research.lu.se/en/publications/experimentation-in-software-engineering/) · [DOI](https://doi.org/10.1007/978-3-642-29044-2)
- ACM artifact review and badging guidance informs publication planning. The current central policy text could not be retrieved. ACM SenSys guidance corroborates the functional and reusable artifact criteria used here. Recheck the central and target-venue policies before submission. [ACM policy](https://www.acm.org/publications/policies/artifact-review-and-badging-current) · [ACM SenSys guidance](https://sensys.acm.org/2024/art/)

[Evaluation](README.md)
