---
title: Ablation Studies
---

# Ablation Studies

**Proposed.** Test persistence (P), allocation (A) and selective replanning (R) under controlled internal configurations. The configuration IDs encode P, A and R in that order. Scientific contributions retain IDs C1–C4. See [experimental design](experimental-design.md).

![Proposed full factorial and conditional fallback design](../../assets/diagrams/ablation-design.svg)

| Factor | On | Off |
| --- | --- | --- |
| P | Reuse authorized, versioned project facts and historical evidence between related tasks. Preserve provenance and refresh stale evidence. | Reconstruct project context from permitted current inputs for each task. Retain transient task state, necessary execution checkpoints and evaluator-only records. Hide those research records from allocation and planning unless part of the declared treatment. |
| A | Allocate an eligible agent-model pairing using Senet policy and project evidence available in that arm. | Use a predefined eligible pairing or table fixed before the trial. If no assignment is eligible, pause or end using the same policy and log the reason. |
| R | Determine affected dependencies and revise the affected plan portion while preserving independently justified work. | Rebuild the applicable plan when a trigger fires, using the same authorization, validity checks and stop rules. |

| Configuration | P | A | R |
| --- | --- | --- | --- |
| Cfg-000 | Off | Off | Off |
| Cfg-100 | On | Off | Off |
| Cfg-010 | Off | On | Off |
| Cfg-001 | Off | Off | On |
| Cfg-110 | On | On | Off |
| Cfg-101 | On | Off | On |
| Cfg-011 | Off | On | On |
| Cfg-111 | On | On | On |

## Feasibility and fallback

PoC-04 through PoC-07 should check that a fresh reconstruction still permits meaningful adaptive allocation and impact analysis with current dependencies, without accessing prior persistent facts. Within-task transient state can support a mid-task replan in a P-off arm. Across-task selective reuse may require earlier facts, and a P-off arm might have no defensible way to perform the same intervention. Verify toggles through traces, check actual information access, and log invalid cells before approval. Keep underlying tool permissions, task inputs, resource ceilings and evaluator behavior consistent.

If A or R requires P, compare P-on and P-off under the common fixed/full configuration, then compare A and/or R within P-on using the cells that remain valid. For example, Cfg-000 versus Cfg-100 estimates persistence under fixed allocation and full replanning. Cfg-100, Cfg-110, Cfg-101 and Cfg-111 support conditional A/R contrasts only if those four cells are meaningful. Disclose effects that cannot be identified under the chosen design. Selective replanning versus no replanning in E2 is a separate diagnostic since R-off specifies full replanning.

For a valid full factorial, average main effects over the other factors under the prespecified design. Interactions ask whether the effect of one factor changes with the setting of another. Report simple contrasts and uncertainty, especially if interactions are material. Power, viable cells, repetitions and contrasts are gated by pilot evidence and approval. See [statistical analysis](statistical-analysis.md).

[Evaluation](README.md)
