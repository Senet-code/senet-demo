---
title: Senet Technical Documentation Portal
---

# Senet Technical Documentation Portal

Welcome to the technical documentation portal for **`Senet-code/senet-demo`**.

This portal documents the **engineering and technical aspects of Senet** — a graduation-project platform intended to support an agentic software development lifecycle. It is published directly from the repository's `main` branch as Markdown-first documentation.

- **GitHub Repository:** [https://github.com/Senet-code/senet-demo](https://github.com/Senet-code/senet-demo)
- **Repository README:** [Senet-code/senet-demo#readme](https://github.com/Senet-code/senet-demo#readme)
- **Engineering Governance (`AGENTS.md`):** [AGENTS.md on GitHub](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md)

> **Confirmed.** The repository contains governance, research documentation and Pages automation. Application source and tests remain placeholders. Product capabilities and research contributions are **Proposed**.

## Research foundation

Start with [Senet’s product direction](docs/01-project-overview/product-positioning.md) and [capabilities](docs/01-project-overview/product-decomposition.md).
Compare the [competitor evidence](docs/01-project-overview/competitor-analysis.md) and [ten-domain literature map](docs/01-project-overview/related-work.md) behind the [candidate gaps](docs/01-project-overview/research-gap-analysis.md).
The [research questions and hypotheses](docs/02-requirements/research-requirements.md) apply within the [initial scope](docs/02-requirements/scope-and-constraints.md).

## Technical feasibility and architecture

Review the [feasibility assessment and risks](docs/01-project-overview/feasibility-analysis.md), the [proposed system architecture](docs/03-architecture/proposed-architecture.md), the [V0.1 detailed logical architecture](docs/03-architecture/detailed-architecture.md) and the [proof-of-concept gates](docs/06-implementation/proof-of-concept-roadmap.md).

## Research evaluation

See how the proposed studies connect research questions to [experimental outcomes](docs/07-evaluation/research-methodology.md#research-traceability), [benchmark candidates](docs/07-evaluation/benchmark-selection.md) and the [statistical analysis plan](docs/07-evaluation/statistical-analysis.md).

---

## Key Repository Intelligence & Architecture Artifacts

Start here to understand the verified state of the repository:

- [Repository Inventory](docs/00-repository-intelligence/repository-inventory.md) — Stage 1 baseline inventory of repository files, Git history, readiness, and open maintainer decisions.
- [Repository Map](docs/00-repository-intelligence/repository-map.md) — Historical structural baseline.
- [Codebase Sketch](docs/00-repository-intelligence/codebase-sketch.md) — Confirmed pre-implementation status and clearly separated conceptual overview.
- [Repository Gap Analysis](docs/00-repository-intelligence/gap-analysis.md) — Updated baseline and evidence needed for research.

### Architecture Diagrams

Conventional diagrams are authored in Mermaid (`architecture/diagrams/*.mmd`) and automatically rendered to SVG (`assets/diagrams/*.svg`) during the GitHub Pages build. The [C4 model](architecture/c4/workspace.dsl) passed local Structurizr validation. Its export and publishing workflow remains a tooling decision.

#### Repository Map at the PR A Baseline

![Repository Map](assets/diagrams/repository-map.svg)

*Canonical Mermaid source: [`architecture/diagrams/repository-map.mmd`](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/repository-map.mmd)*

#### Agent Engineering Lifecycle

![Agent Engineering Lifecycle](assets/diagrams/agent-workflow.svg)

*Canonical Mermaid source: [`architecture/diagrams/agent-workflow.mmd`](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/agent-workflow.mmd)*

---

## Documentation Sections

| # | Section | Description | Status |
| --- | --- | --- | --- |
| 00 | [Repository Intelligence](docs/00-repository-intelligence/README.md) | Inventory, map, sketch and repository gaps | Populated |
| 01 | [Project Overview](docs/01-project-overview/README.md) | Product direction, comparisons and candidate research contributions | Populated |
| 02 | [Requirements](docs/02-requirements/README.md) | Research questions, evidence requirements and scope boundaries | V0.1 requirements baseline |
| 03 | [Architecture](docs/03-architecture/README.md) | V0.1 logical architecture, C4 model, graph representations, technology and security assessment | Proposed |
| 04 | [Model Infrastructure](docs/04-model-infrastructure/README.md) | Hybrid provider access, allocation and credential boundaries | Proposed |
| 05 | [Agent Workflow](docs/05-agent-workflow/README.md) | Logical roles, execution adapters and selective replanning | Proposed |
| 06 | [Implementation](docs/06-implementation/README.md) | Seven proofs of concept and a 36-week planning scenario | Proposed |
| 07 | [Evaluation](docs/07-evaluation/README.md) | Research methodology, experiments, metrics and reproducibility | Proposed |
