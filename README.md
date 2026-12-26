# senet-demo

A demo repository for **Senet**, a graduation-project platform intended to support an agentic software development lifecycle (SDLC).

- **Published Documentation Portal:** [https://senet-code.github.io/senet-demo/](https://senet-code.github.io/senet-demo/) (published from `main` via GitHub Pages)
- **Portal Landing Page Source:** [`index.md`](index.md)
- **Agent Engineering Governance:** [`AGENTS.md`](AGENTS.md)

---

## Current Project Status

| Area | Status | Summary |
| --- | --- | --- |
| **Documentation & Governance** | **Confirmed (Active)** | Root governance ([`AGENTS.md`](AGENTS.md)), Repository Intelligence docs ([`docs/00-repository-intelligence/`](docs/00-repository-intelligence/README.md)), and baseline Mermaid diagrams ([`architecture/diagrams/`](architecture/diagrams/repository-map.mmd)) are present on `main`. |
| **Research direction** | **Confirmed direction, proposed capabilities** | [Start with the Project-Aware Adaptive Engineering Platform](docs/01-project-overview/product-positioning.md) and progressively extend it toward a Full Agentic Software Factory. |
| **Application Implementation** | **Confirmed (Not Yet Started)** | `src/` and `tests/` contain only placeholders. The [Pages workflow](.github/workflows/pages.yml) builds documentation. There is no application manifest, test suite or runtime. |
| **Platform & Model Integrations** | **Proposed (Not Implemented)** | Agentic SDLC automation and model integrations (direct provider APIs, LiteLLM, OmniRoute, Ollama, user-provided API keys, adaptive routing) described in [`AGENTS.md`](AGENTS.md) are project intentions, not implemented features. |
| **Technical feasibility** | **Conditional** | The [feasibility assessment](docs/01-project-overview/feasibility-analysis.md) identifies resource measurements and proof-of-concept gates for the [proposed architecture](docs/03-architecture/proposed-architecture.md). |

---

## Documentation Navigation

All technical documentation is organized into eight numbered sections under `docs/`:

| Section | Index | Status |
| --- | --- | --- |
| **00. Repository Intelligence** | [Repository Intelligence](docs/00-repository-intelligence/README.md) | Baselines and [repository gap analysis](docs/00-repository-intelligence/gap-analysis.md) |
| **01. Project Overview** | [Project Overview](docs/01-project-overview/README.md) | Positioning, capabilities, comparisons and [candidate research gaps](docs/01-project-overview/research-gap-analysis.md) |
| **02. Requirements** | [Requirements](docs/02-requirements/README.md) | Scope, constraints and [preliminary hypotheses](docs/02-requirements/research-requirements.md) |
| **03. Architecture** | [Architecture](docs/03-architecture/README.md) | Proposed layers, graphs, technology assessment and security |
| **04. Model Infrastructure** | [Model Infrastructure](docs/04-model-infrastructure/README.md) | Proposed hybrid access and adaptive allocation |
| **05. Agent Workflow** | [Agent Workflow](docs/05-agent-workflow/README.md) | Proposed roles, execution and selective replanning |
| **06. Implementation** | [Implementation](docs/06-implementation/README.md) | Proposed proofs of concept and roadmap |
| **07. Evaluation** | [Evaluation](docs/07-evaluation/README.md) | Proposed methodology, benchmarks, statistics and artifact requirements |

---

## Architecture Diagrams & Decision Records

- **Canonical Mermaid Sources (`architecture/diagrams/`):**
  - [Repository Map (`architecture/diagrams/repository-map.mmd`)](architecture/diagrams/repository-map.mmd) — repository layout at the PR A baseline.
  - [Agent Workflow (`architecture/diagrams/agent-workflow.mmd`)](architecture/diagrams/agent-workflow.mmd) — eight-stage engineering lifecycle documented in [`AGENTS.md`](AGENTS.md) §6.
  - [Proposed architecture and planning diagrams](docs/03-architecture/README.md) — rendered figures are embedded where each proposal is described.
- **Rendered Diagrams (GitHub Pages):** View rendered SVGs visually in the [Documentation Portal](https://senet-code.github.io/senet-demo/).
- **Architecture Decision Records (`architecture/decisions/`):**
  - Reserved for durable ADRs per [`AGENTS.md`](AGENTS.md) §5 (currently empty; no ADRs have been recorded yet).

---

## Diagram Rendering & GitHub Pages Publishing

- **Source of Truth:** Author and edit diagrams as `.mmd` files in `architecture/diagrams/`. Do not commit generated `.svg` files (`assets/diagrams/` is ignored by Git).
- **Automated SVG Generation:** During CI builds, [`scripts/diagrams/render-diagrams.mjs`](scripts/diagrams/render-diagrams.mjs) discovers every `architecture/diagrams/*.mmd` file and renders a matching SVG into `assets/diagrams/` using the pinned `@mermaid-js/mermaid-cli` dependency in [`scripts/diagrams/package.json`](scripts/diagrams/package.json). Any invalid Mermaid syntax fails the build.
- **Adding or Modifying a Diagram:**
  1. Add or update `architecture/diagrams/<name>.mmd`.
  2. Reference the rendered SVG in Markdown pages using relative image syntax (e.g., `![Title](assets/diagrams/<name>.svg)` from root or `![Title](../../assets/diagrams/<name>.svg)` from `docs/<section>/`) and optionally link the canonical `.mmd` source file on GitHub.
- **Local Validation:**
  ```bash
  npm --prefix scripts/diagrams ci
  npm --prefix scripts/diagrams run render
  ```
- **CI & GitHub Pages Deployment ([`.github/workflows/pages.yml`](.github/workflows/pages.yml)):**
  - Pull requests targeting `main` render all `.mmd` diagrams, build the Jekyll site, and verify every generated SVG is present in `_site/assets/diagrams/` without deploying.
  - Pushes to `main` (or manual `workflow_dispatch` runs on `main`) run the same build/validation steps and deploy the resulting Pages artifact to [https://senet-code.github.io/senet-demo/](https://senet-code.github.io/senet-demo/).

---

## Governance & Contribution Workflow

- **Engineering Rules:** All contributors and AI coding agents follow [`AGENTS.md`](AGENTS.md), including evidence classifications (**Confirmed**, **Proposed**, **Inferred**, **Unknown**) and the eight-stage lifecycle.
- **GitHub Flow (`AGENTS.md` §11):** Keep `main` stable, create focused feature branches using descriptive prefixes (`docs/`, `feat/`, `fix/`, `refactor/`, `test/`), validate changes before handoff, and open a pull request targeting `main` for review.
- **Documentation Synchronization (`AGENTS.md` §10):** Keep `README.md`, `index.md`, `docs/`, `architecture/diagrams/`, and `architecture/decisions/` synchronized as the repository evolves.
