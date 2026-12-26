---
title: Evaluation Metrics
---

# Evaluation Metrics

**Proposed.** The unit of analysis follows the declared task, event or sequence. Preserve per-attempt records and aggregate at the task and repository or sequence levels required by the design. Report counts and denominators alongside rates. Use common scoring and declare the resource conditions for each comparison. See [experiment outcomes](experimental-design.md) and [statistics](statistical-analysis.md).

![Proposed evaluation framework from isolated checks and usage to statistical reports](../../assets/diagrams/evaluation-framework.svg)

## Effectiveness and reliability

| Metric | Unit and denominator | Aggregation and interpretation |
| --- | --- | --- |
| Task success | The primary effectiveness estimand is the difference between arms in the probability of delivering a verified success per assigned evaluation task under the declared protocol. A verified success meets all applicable acceptance and regression obligations. | Estimate each arm's success proportion over all assignments using the conservative rule below. Also report observed-case success, unresolved counts and sensitivity. |
| Acceptance-test pass rate | Passed applicable tests ÷ applicable tests with observed verdicts. | Report planned, passed, failed, skipped and missing. Calculate per task, then report macro summaries and pooled totals separately. Required unobserved checks cannot establish task success. |
| Requirement-level completion | Requirements with all required evidence satisfied ÷ applicable requirements. | Count each requirement ID once per declared checkpoint. Mark unverifiable or ambiguous requirements separately and report coverage. |
| Feature acceptance | Features accepted ÷ planned applicable features. | Use the benchmark rule where applicable, such as all mapped tests passing per NL2Repo-Pro. Report fraction by project then across projects, with feature weights stated. |
| Sequential milestone completion | Validated milestones ÷ scheduled milestones per sequence. Also report the complete sequence fraction. | Keep later milestones blocked by a failed prerequisite in the assigned denominator and mark their status. A sequence succeeds only when required milestones and preserved obligations pass. |
| Regression rate | Previously passing, still-required checks that now fail ÷ eligible earlier passing checks evaluated at the checkpoint. | An approved behavior change supersedes only the specific obligations defined by the frozen or injected requirement event. Record removed and replacement checks. Keep unrelated regressions eligible, and report missing results separately. |
| Execution failures | Failed attempts ÷ started attempts, plus terminal failure per assigned run. | Break down causes. Separate agent or system failures from infrastructure and evaluator issues. |
| Retry and escalation | Retry attempts per initial operation and runs escalated ÷ assigned runs. | Report reason, outcome and additional resources. A provider retry and an execution retry use different labels. |
| Consistency | Repetition success fraction and within-task dispersion of costs and outcomes. | Summarize per task and by configuration. Report paired disagreement and variation across repeated runs. |

### Assigned task outcomes

Keep one final disposition for each assigned task under the frozen retry and adjudication rules. Keep earlier attempts and incident reasons in its run record.

| Disposition | Evidence and treatment |
| --- | --- |
| Verified success | A valid verdict establishes all applicable acceptance and regression obligations. |
| Observed failure | A valid verdict establishes that required behavior failed or a regression occurred. Keep the result in the assigned and observed denominators. |
| Operational stop | A recorded terminal stop, such as exhausted budget, timeout or denied authorization, leaves verified success unachieved by the deadline. It counts as a known non-success under the protocol. Report it separately from an observed functional failure. |
| Missing outcome | The final disposition cannot be established, such as a lost outcome record despite an expected evaluation. Missing usage alone does not make a known verdict missing. |
| Evaluator or dataset defect | A faulty check, invalid task specification or broken evaluator prevents a valid verdict. Mark it separately. Apply the prespecified adjudication rule and retain the defect record even if a valid verdict is recovered. |

With *N* assigned tasks, *S* verified successes, *F* observed failures and *O* terminal operational stops without verified success, report **assigned-task success** as *S/N*. Under this conservative rule, unresolved assignments contribute no verified success. Also report **observed-case success** as *S/(S + F + O)*, with the number of missing outcomes and unresolved evaluator defects shown separately. For unresolved outcomes that could have been scored, vary their assumed success status. If *U* eligible outcomes are unresolved and all other dispositions are fixed, the arm's success bounds are *S/N* to *(S + U)/N*. If a defect makes a task ineligible under a rule frozen before evaluation, report the original assigned count and rate, the adjudicated analysis count and rate, affected arms or pairs and the reason for the change. Report sensitivity to inclusion of disputed tasks where it can be meaningfully assessed. All missing-data decision thresholds remain open for protocol approval.

## Resource efficiency and adaptability

**Fixed-budget effectiveness** compares verified success within a common allowed budget. **Resource efficiency at comparable correctness** compares measured resource use after the applicable correctness and reliability criteria are met. **Multi-objective comparison** reports quality, cost and latency jointly, with separate units and uncertainty. Equal ceilings constrain what systems may use. Record how much each system actually used, including all attempts and overhead.

| Metric | Unit and denominator | Aggregation and interpretation |
| --- | --- | --- |
| Input and output tokens | Provider-metered tokens per run and by call class, including tool-mediated model calls and retries. | Sum actual calls by provider and model. Note cache class, billing units and any proxy estimates. Do not treat tokens from unlike tokenizers as equivalent compute. |
| API expenditure | Monetary totals using billed quantities and recorded price basis. | Report currency, date and reconciliation status. Sum per run and configuration, including failed attempts and evaluation overhead attributed to that arm. |
| Local inference usage | Device-hours, observed memory peaks, CPU-hours and energy when metered. | Report separately by device and workload. Sum time, use peaks for capacity. Apply monetary conversion only with an approved, evidenced rate. |
| Wall-clock latency | Seconds from dispatch to terminal outcome, with queue and approval times identified. | Summarize distributions and tails. Record censored or capped observations explicitly. Distinguish parallel elapsed time from summed compute time. |
| Cost per successful task | Total resource use over assigned tasks ÷ verified successful tasks. Compute separately for monetary cost and physical resource units. | Include resource use from all attempts, including failures and operational stops. Report success and total resource use beside the ratio. Flag missing usage and assess sensitivity to unresolved outcomes. Compare only with the same accounting boundary. |
| Sandbox and validation overhead | Seconds, CPU-hours, peak memory and optional spend for setup, evaluation and cleanup per run. | Attribute shared costs using a declared rule. Record standalone overhead and overlap with model elapsed time. |
| Coordination overhead | Coordination calls, tokens, CPU time and elapsed time per task or sequence. | Include planning, handoffs, conflict resolution and state maintenance. Label phases so they are not double-counted. |
| Change recovery rate and latency | Correct recoveries ÷ assigned change events. Seconds from injection to restored validated behavior. | Non-recoveries keep their status and observed time or cap. Compare recovery latency with failure-aware summaries, not only among successful arms. |
| Redundant execution and replan overhead | Reexecuted work units with independently established still-valid premises per event. Planner calls, tokens and time per event. | Use frozen work-unit granularity and account for work incurred on failed recovery. Broader inspection may be warranted for uncertain impact. |
| Impact detection precision and recall | Correct predicted impacts ÷ predicted impacts and ÷ labeled actual impacts. | Score only where reviewers have labeled ground truth. Report false invalidation, missed impact and unlabeled coverage separately. |

## Project intelligence and artifact validity

| Metric | Unit and denominator | Aggregation and interpretation |
| --- | --- | --- |
| Retrieval precision and recall | Relevant retrieved items ÷ retrieved items and ÷ independently labeled relevant items at fixed retrieval cutoff. | Specify retrieval item unit and cutoff. Report per task and by repository. Unknown labels stay out of the scored set and appear in coverage. |
| Dependency accuracy | Edge precision and recall against a reviewed subgraph by relation type. | Separate structural and inferred relations. Report mislabeled direction, missing edges and unknown truth separately. |
| State freshness | Used facts verified for the applicable revision ÷ facts used, plus refresh lag in seconds or revision changes. | Report stale, current and unknown. Aggregate over decision events and distinct facts separately when facts recur. |
| Provenance completeness | Facts with all mandatory source, revision and confidence fields ÷ facts inspected. | Report by fact category and note whether provenance was verifiable. |
| Requirements traceability | Applicable requirements linked to current tasks, artifacts and evidence ÷ applicable requirements. | Identify orphaned and stale links. Track completeness and correctness separately with independent spot checks. |
| Context consumption | Context tokens and source items submitted per task and decision, by model. | Separate retrieved payload from system, tool and history context. Include replay and refresh overhead. |
| Maintainability and artifact validity | Count prespecified static-analysis violations, structural checks passed, semantic/function checks and expert rubric ratings when justified. | Fix tools, rule versions and denominators such as files inspected or rubric items scored. Blind or counterbalance qualified review, calibrate raters and report disagreement. Keep violations and behavior evidence separate. |

## Missing observations and trade-offs

A zero denominator yields undefined and its reason is recorded. Zero is a measured absence. Keep missing cost, missing evaluation, capped time, invalid dataset records and observed failed attempts distinct. Report how each affects planned denominators and include sensitivity analyses. Keep model costs, local resources and latency in their natural units. Use Pareto comparisons across quality, reliability, cost and latency with uncertainty. A configuration is dominated for a declared comparison only if another is at least as good on all included outcomes and better on one. Marginal or uncertain differences require interval evidence. Publish individual metrics and trade-offs.

[Evaluation](README.md)
