---
title: Resource and Budget Planning
---

# Resource and Budget Planning

**Confirmed context.** PR B documents limited compute and funding, roughly 3–5 developers over 6–12 months, and hybrid inference. **Unknown.** Available credits, hardware, tariffs, task runtime, failure rates and achievable sample size require pilot observations. Use the [PR B worksheet](../01-project-overview/feasibility-analysis.md#resource-estimation) as the authoritative cost boundary.

| Stage | Illustrative planning size | Evidence and decision |
| --- | --- | --- |
| Infrastructure pilot | Approximately 5–10 development tasks | Validate the harness, pinned environments, permissions, telemetry and resource limits. Estimate build and retry ranges. |
| Exploratory study | Approximately 20–30 development tasks | Test viable experimental cells, coverage, effect variability and clustering. Refine the policy and scope before confirmation. |
| Confirmatory evaluation | Determined by sample-size and feasibility analysis | Freeze approved tasks, outcome definitions, repetition plan, monetary/compute ceilings and stopping rules after pilot analysis. |
| External validation | Independent tasks or repositories, count pending | Use an independently chosen slice where feasible. Estimate separate setup, access and evaluator costs. |

These counts are planning illustrations rather than sample-size estimates. They refer to task instances, with sequence or repository clustering documented separately.

## Parameterize the study

For a balanced design with *n* eligible tasks, *c* configurations and *r* repeats, start from *n × c × r* scheduled runs. For evolution studies use sequences as scheduling units and add the actual assigned tasks within each sequence. For partial or nested designs sum the specified repetitions over eligible task/configuration pairs. Count controlled continuations and shadows as separate workloads where they incur work. Use pilot-based ranges for the number of attempts and auxiliary calls per run.

- **Cloud inference.** For each provider, model and billing class, sum input tokens multiplied by the input price and output tokens multiplied by the output price. Add billed embeddings, cache class, tool fees and other applicable charges using the provider units and dated price source. Record all calls including planners, retries, evaluation and failures.
- **Local inference and execution.** Estimate device-hours, memory peaks and tokens separately. Track sandbox CPU-hours, elapsed setup and test time, image builds and transferred bytes. Account for concurrent limits and separate waiting from sum of compute time.
- **Storage and evaluation.** Estimate repository snapshots, container images, checkpoints and redacted artifacts by class and retention. Add isolated checks, expert review, reruns, artifact preparation and evaluator calls. Separate shared fixed costs and variable per-arm costs.
- **Contingency.** Model normal, higher-retry and constrained-capacity cases using measured ranges and explicit assumptions. Check total spend, capacity windows, budget enforcement and turnaround time before full scheduling.

Keep physical resource measures separate from monetary cost unless a conversion is supported. Reconcile receipts and report gaps. The confirmatory budget, tariff basis, resource ceilings and sample size need maintainer approval. See [statistical analysis](statistical-analysis.md) and [evaluation metrics](evaluation-metrics.md).

[Evaluation](README.md)
