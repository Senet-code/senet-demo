---
title: Baseline Systems
---

# Baseline Systems

**Proposed.** Internal controls compare Senet mechanisms under a common harness and policy envelope. External system comparisons describe end-to-end performance under a documented configuration. Interpret them separately because model access, prompts, context assembly, permissions, search, tool interfaces and retry policies can differ. See [PR A related work](../01-project-overview/related-work.md) and the [technology assessment](../03-architecture/technology-assessment.md).

| Candidate external comparison | Purpose and controllable conditions | Residual confounders or feasibility gate |
| --- | --- | --- |
| Direct LLM with tools | Minimal execution reference using the same task, eligible model, tools and sandbox budget where supported. | Prompt template, context assembly and action parsing can differ. Record all prompts by authorized digest or version. |
| mini-SWE-agent | Compact shell-based initial comparator. Use the same model where supported, start tree, evaluator and resource ceilings. | Tool interface and linear context behavior differ. Verify permissions, checkpoint feasibility and usage reporting. |
| OpenHands | Candidate framework comparison if PoC-02 establishes parity of task and artifact delivery. | Native memory, prompts and tools can affect outcomes. Record adapter boundaries and actual model identity. |
| Agentless | Localization, repair and validation stages as a reference for a narrow issue-resolution workload. Match eligible models, task split and patch tests. | Retrieval, sampling and validation differ from an agent harness. Confirm executable artifact and compatible task classes. |
| Static multi-agent workflow | Fixed roles, schedule and eligible model policy with the same evaluator. A reference implementation may be derived from prior work. | A different framework or prompt budget can confound the result. The same-harness static baseline is the controlled Cfg-000 reference. |
| RepoGraph-enhanced workflow | Structural navigation comparator under matched retrieval limits and task snapshots. | Graph language coverage and query surfaces may differ. Freeze graph inputs and distinguish initial indexing from between-task persistence. |
| RouteLLM-inspired routing | Predefined task-only comparison in E3 with the declared candidate pool and accounting. | Calibration data, threshold and model support vary. Mark an adaptation separately from a faithful reproduction. |
| AOrchestra-inspired delegation | Candidate dynamic delegation comparison for E3 or E4. Match eligible models, task boundaries and tool authorization. | Context curation, agent generation and nested calls may differ substantially. Verify interface and usable artifact first. |

The experimental factor controls and fixed inexpensive, fixed high-capability and fixed pairing arms are specified in [experimental design](experimental-design.md) and [ablation studies](ablation-studies.md). Match starting revision, tasks, access and evaluator across systems where possible. For fixed-budget effectiveness, use common applicable ceilings and compare assigned-task success. For efficiency, establish comparable correctness and reliability before comparing measured use under a shared accounting boundary. For multi-objective analysis, report quality, cost and elapsed time separately with their uncertainty. Equal ceilings are limits and actual consumption may differ.

Record actual model identity, permission and prompt differences, input/output tokens, auxiliary model and tool calls, failed attempts, parallelism, fallback, stopping rules, local compute and coordination, sandbox and validation overhead. Publish separate strata when configurations cannot be matched. Exclude infeasible comparisons according to the pilot criteria, with reasons. See [resource metrics](evaluation-metrics.md#resource-efficiency-and-adaptability).

PairCoder, BEST-Route, contrastive routing, Agent Forest, CodeS, MapCoder and the artifact validity study inform targeted comparisons in E5–E11. They are candidate mechanisms and evaluation precedents. Integration and faithful reproduction remain **Unknown**. Prioritize the same-harness controls, one minimal external coding comparator, then one richer comparator if PoCs show that it can share tasks and the evaluation envelope.

[Evaluation](README.md)
