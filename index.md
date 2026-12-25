---
title: Senet Technical Documentation Portal
---

# Senet Technical Documentation Portal

Welcome to the technical documentation portal for **`Senet-code/senet-demo`**.

This portal documents the **engineering and technical aspects of Senet** — a graduation-project platform intended to support an agentic software development lifecycle. It is published directly from the repository's `main` branch as Markdown-first documentation.

- **GitHub Repository:** [https://github.com/Senet-code/senet-demo](https://github.com/Senet-code/senet-demo)
- **Repository README:** [Senet-code/senet-demo#readme](https://github.com/Senet-code/senet-demo#readme)
- **Engineering Governance (`AGENTS.md`):** [AGENTS.md on GitHub](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md)

> **Current Status (`Confirmed`):** This repository currently contains engineering governance, repository intelligence documentation, and structural/lifecycle Mermaid diagrams. Application code (`src/`), tests (`tests/`), dependency manifests, and CI workflows (`.github/workflows/`) have **not yet been implemented**. Capabilities described in `AGENTS.md` as project goals remain **Proposed** until backed by implementation and verification.

---

## Key Repository Intelligence & Architecture Artifacts

Start here to understand the verified state of the repository:

- [Repository Inventory](docs/00-repository-intelligence/repository-inventory.md) — Stage 1 baseline inventory of repository files, Git history, readiness, and open maintainer decisions.
- [Repository Map](docs/00-repository-intelligence/repository-map.md) — Confirmed structural map of directories, files, governance, and missing components.
- [Codebase Sketch](docs/00-repository-intelligence/codebase-sketch.md) — Confirmed pre-implementation status and clearly separated conceptual overview.

### Architecture Diagrams

Diagrams are authored in Mermaid (`architecture/diagrams/*.mmd`) and automatically rendered to SVG (`assets/diagrams/*.svg`) during the GitHub Pages build.

#### Repository Map

![Repository Map](assets/diagrams/repository-map.svg)

*Canonical Mermaid source: [`architecture/diagrams/repository-map.mmd`](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/repository-map.mmd)*

#### Agent Engineering Lifecycle

![Agent Engineering Lifecycle](assets/diagrams/agent-workflow.svg)

*Canonical Mermaid source: [`architecture/diagrams/agent-workflow.mmd`](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/agent-workflow.mmd)*

---

## Documentation Sections

| # | Section | Description | Status |
| --- | --- | --- | --- |
| 00 | [Repository Intelligence](docs/00-repository-intelligence/README.md) | Discovery inventory, structural map, and pre-implementation codebase sketch | Populated |
| 01 | [Project Overview](docs/01-project-overview/README.md) | Project vision, demo scope, goals, and stakeholder context | Planned |
| 02 | [Requirements](docs/02-requirements/README.md) | Functional and non-functional requirements, constraints, and acceptance criteria | Planned |
| 03 | [Architecture](docs/03-architecture/README.md) | System architecture narratives, component boundaries, and links to ADRs/diagrams | Planned |
| 04 | [Model Infrastructure](docs/04-model-infrastructure/README.md) | Proposed model-provider integration, routing, and credential-handling documentation | Planned |
| 05 | [Agent Workflow](docs/05-agent-workflow/README.md) | Agent orchestration, lifecycle stages, and tool/workflow documentation | Planned |
| 06 | [Implementation](docs/06-implementation/README.md) | Developer setup, engineering conventions, and implementation guides | Planned |
| 07 | [Evaluation](docs/07-evaluation/README.md) | Verification strategy, testing methodology, benchmarks, and evaluation results | Planned |
