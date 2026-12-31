---
title: 03. Architecture
---

# 03. Architecture

**Proposed · Iteration 4.2.1 logical design.** The proposed layers, graph ownership and technology choices support the initial research platform. The repository baseline and proposed runtime diagrams describe different stages of work.

## Documents

| Document | Coverage |
| --- | --- |
| [Proposed architecture](proposed-architecture.md) | Layers, replaceable boundaries and traceability to RR1–RR8 and C1–C4 |
| [V0.1 prototype architecture](prototype-architecture.md) | Iteration 4.1.1 integration slice, state ownership and trust boundaries |
| [V0.1 detailed logical architecture](detailed-architecture.md) | Ten confirmed design decisions, domain responsibilities, independent verification, protected execution, and C4/conventional views |
| [V0.1 technology compatibility](technology-compatibility.md) | Upstream paths, licensing, risks, deployment feasibility and validation gates |
| [Project graph architecture](project-graph-architecture.md) | Project knowledge, dependency plans and execution state |
| [Technology assessment](technology-assessment.md) | Build versus reuse, alternatives, licensing and verification |
| [Security and trust boundaries](security-and-trust-boundaries.md) | Proposed permissions, isolation, credential handling and tool governance |

[ADR 0001](../../architecture/decisions/0001-v01-logical-architecture.md) records the design decisions. The [C4 workspace](../../architecture/c4/workspace.dsl) passed local Structurizr validation. Conventional diagrams use the existing Pages renderer. Iteration 4 still owns detailed interfaces, persistence and verification specifications. The [repository baseline](../00-repository-intelligence/gap-analysis.md) records the implemented documentation pipeline.

---

**Navigation:** [Documentation Portal Home](../../index.md) · [Repository README](https://github.com/Senet-code/senet-demo#readme) · [Previous: 02. Requirements](../02-requirements/README.md) · [Next: 04. Model Infrastructure](../04-model-infrastructure/README.md)
