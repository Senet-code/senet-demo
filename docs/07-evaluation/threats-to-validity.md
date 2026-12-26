---
title: Threats to Validity
---

# Threats to Validity

**Inferred** threats reflect the proposed design. **Proposed** mitigations are candidates for pilot and confirmatory protocols. Residual uncertainty belongs in the eventual paper.

| Validity domain and threat | Proposed mitigation | Remaining uncertainty |
| --- | --- | --- |
| Internal · Model, tool and agent configuration differences | Match interfaces and eligible choices within internal controls. Pin and record actual models, tools, policy and permissions. Report external comparisons separately. | Provider behavior and hidden runtime state may vary despite identical requests. |
| Internal · Extra reasoning or sampling and context retrieval differences | Count auxiliary calls and tokens. Isolate retrieval or budgets in separate ablations. Match context limits and task information. | Token equality across models may imply different compute and effective information. |
| Internal · Component dependencies and carryover | Verify treatment independence, use a nested design if necessary and isolate arms. Counterbalance run order, cache and provider timing. | Some effects are conditional on prerequisites and have no independent estimate. |
| Internal and external · Dataset leakage or training contamination | Separate development and confirmation, protect evaluator artifacts, audit overlap and record provenance and dates. Report sensitivity by exposure flags. | Provider training corpora and human prior exposure are often unknown. |
| External · Task selection bias and custom benchmark bias | Prespecify selection and exclusions. Use independent review of SenetBench and reserve different repositories or task families for external validation. Report coverage by language and change type. | A feasible portfolio may represent a narrow slice of projects and changes. |
| Construct · Weak or biased evaluator and metric mismatch | Audit task clarity and test coverage. Validate untreated and acceptable alternative solutions where feasible. Distinguish scenario-level behavior, feature acceptance and test pass rate. Blind expert adjudication and measure disagreement. | Hidden checks cannot establish all functional obligations or maintainability. |
| Construct · Measurement uncertainty | Reconcile recorded and billed usage. Report meters, unknowns, timer boundaries, attempt costs and per-resource units. | Hosted compute and provider-internal operations may remain opaque. |
| Conclusion · Small samples and correlated repetitions | Estimate sample size from pilot data and cluster structure. Use paired or cluster-aware inference. Report effect sizes, uncertainty and minimum detectable effects. | Few repositories may constrain precision and generalizability even with many repeated runs. |
| Conclusion · Selective reporting, missing observations and failed runs | Preregister hypotheses, primary metrics, analysis, exclusions and stopping rules. Retain failures and deviations and run missing-data sensitivity. Use Holm for planned families. | Failures may be informative and outcome ascertainment may differ by configuration. |
| Reproducibility · Provider changes, access and licenses | Pin public artifacts, record model IDs and dates, and disclose inaccessible sources and drift. Publish a redacted record and access procedure. | Exact outputs and proprietary data may be unavailable to later investigators. |

Preregister the confirmatory protocol after PoC-07 and exploratory feasibility review. Open an explicit review for changes to a hypothesis, thresholds, benchmark identity or primary outcome. See [statistical analysis](statistical-analysis.md) and [artifact requirements](reproducibility.md).

[Evaluation](README.md)
