---
title: Statistical Analysis
---

# Statistical Analysis

**Proposed.** Use the [PR A hypotheses](../02-requirements/research-requirements.md) as written. The operational contrasts below translate them into evaluation quantities for approval. If operational definitions change the scientific hypothesis, submit the change for maintainer review. Candidate family-wise significance level is 0.05 with 95% uncertainty intervals, subject to final protocol. Report absolute effects and intervals with denominators.

| Hypothesis | Candidate primary contrast | Analysis implication |
| --- | --- | --- |
| RQ1 · E1 | Absolute difference in correct task completion with versus without persistent evidence. | Paired binary analysis at task/repository level, with repeated-run modeling when needed. |
| RQ2 · E2 | Difference in redundant recovery work per assigned event under selective versus full replanning, conditional on meeting predefined recovery and preservation requirements at the arm level. | Compare resource use on the assigned events. Apply a correctness and preservation gate before interpreting work savings. A run that stops immediately is an observed recovery failure. |
| RQ3 · E3 | Resource per successful assigned task for adaptive versus fixed eligible pairing, gated on comparable correctness and reliability. | First test an approved non-inferiority margin for correctness on an absolute success difference scale. Use a prespecified reliability guardrail or non-inferiority limit as appropriate. If the lower confidence bound exceeds minus the tolerated loss, assess a prespecified efficiency contrast. Compare latency separately. |
| RQ4 · E4 | Absolute difference in complete sequences preserving earlier obligations versus the partial configuration selected using development evidence. | Pair on starting sequence and group by repository. Report milestone-level outcomes as secondary and account for within-sequence dependence. |

## Models and uncertainty

- **Paired binary designs.** With one paired binary result per independent unit, McNemar’s test compares discordant pairs. Use an exact variant when discordant counts are sparse. Multiple tasks from a repository may be correlated, so prefer clustered analysis when independence is implausible. Report paired success differences and intervals. [Exact McNemar documentation](https://cran.stat.auckland.ac.nz/web/packages/exact2x2/vignettes/exactMcNemar.pdf)
- **Repeated and clustered outcomes.** Use mixed-effects logistic models for binary outcomes where data support estimation, with prespecified random effects for repository and nested or repeated task/sequence as appropriate. Diagnose separation or convergence and use a prespecified paired aggregate or cluster bootstrap alternative when the model is unstable. Report marginal risk differences as well as model-scale estimates where useful.
- **Bootstrap and resources.** Resample repositories or independent task/sequence clusters with paired arms intact. Declare the resampling unit and weighting. For resource outcomes report paired absolute differences or ratios and distribution summaries. Keep unsuccessful attempts in totals, and recompute cost per success in each resample when defined. Report uncertainty when clusters are few or success denominators approach zero.
- **Factorial designs.** Encode the validated P/A/R cells and estimate main effects, interactions and simple contrasts with the appropriate outcome model. In a nested design estimate effects only where comparisons exist. Fix weights, reference levels and interaction terms before confirmation. [Factorial reference](https://itl.nist.gov/div898/handbook/pri/section3/pri333.htm)
- **Multiple comparisons.** Define a primary family across RQ1–RQ4 and the gated RQ3 sequence before evaluation. Apply Holm adjustment to planned tests in the declared family, with any hierarchical gates accounted for in the protocol. Predefine or label secondary families and exploratory analyses. Clearly label pointwise versus adjusted intervals. [Holm article](https://www.ime.usp.br/~abe/lista/pdf4R8xPVzCnX.pdf)
- **Missing data and failures.** Include observed run failures in treatment or operational summaries according to the frozen protocol. Preserve unresolved outcomes, outage reasons and over-limit events. Compare primary coding with best/worst-case bounds or other justified sensitivity scenarios for missing results. Check conclusions across predeclared benchmark quality and exposure strata. A non-significant comparison leaves effects within its uncertainty range. Equivalence and non-inferiority require predefined bounds.

## Power and decision rules

Choose minimum practically meaningful changes in success, recovery and cost with maintainers. Set non-inferiority margins before confirmatory evaluation using engineering consequence and domain evidence. Estimate variances, discordance, correlations and expected missingness from exploratory tasks. Estimate sample needs analytically or by simulation over the actual block and cluster structure, planned comparisons and resource limits. Repetitions inform stochastic variance but do not create independent repositories or tasks. Report the minimum detectable effect for the affordable design and narrow confirmatory contrasts or retain exploratory status if evidence is insufficient.

Predefine outcome directions, analysis populations, pairing, weights, confidence procedures, outcome gates, missingness rules and stopping conditions. No final sample size, effect magnitude or margin has been established. See [protocol](experimental-protocol.md) and [resource planning](resource-and-budget-planning.md).

[Evaluation](README.md)
