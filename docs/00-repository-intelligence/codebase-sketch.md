---
title: Codebase Sketch
---

# Codebase Sketch — `Senet-code/senet-demo`

> **Historical snapshot.** The executable tooling and workflow findings below predate the Pages build. See the [updated repository gap analysis](gap-analysis.md) for Iteration 3.8.

**Document Status:** Confirmed pre-implementation sketch (Iteration 1, Stage 2: Codebase Sketching; synchronized in Iteration 2)  
**Verified Against `main` Commit:** `676638100fe1aa744dd9b765250292575a71576dd433e3185bb1a1f2daf7ea8a`  
**Prior Baseline Reference:** `docs/00-repository-intelligence/repository-inventory.md` (baseline `8d4352e`, merged via PR `#2` at `2960a6e`)  
**Inspection Date:** 2026-12-25  
**Companion Diagrams:** [Repository Map SVG](../../assets/diagrams/repository-map.svg) ([source](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/repository-map.mmd)), [Agent Workflow SVG](../../assets/diagrams/agent-workflow.svg) ([source](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/agent-workflow.mmd))

> **Evidence Classification Key (`AGENTS.md` §3)**
> - **Confirmed:** Directly supported by repository files, Git history, local filesystem inspection, or GitHub metadata.
> - **Proposed:** Stated as a goal or future design in repository documentation, not yet implemented.
> - **Inferred:** A reasonable interpretation that requires maintainer confirmation.
> - **Unknown:** Not established by available evidence.

---

## 1. Current Implementation Status

`Senet-code/senet-demo` is in a **pre-implementation scaffold state** (**Confirmed**). Verification of `main` at commit `6766381` confirms:

- **Application source code:** None (`src/` contains only a 0-byte `.gitkeep` file).
- **Automated tests:** None (`tests/` contains only a 0-byte `.gitkeep` file).
- **Dependency manifests or lockfiles:** None.
- **Build, lint, type-check, or run scripts:** None.
- **CI/CD pipelines:** None (`.github/workflows/` contains only `.gitkeep`).
- **Populated repository artifacts on `main` (`6766381`):** `AGENTS.md`, `README.md`, `docs/00-repository-intelligence/repository-inventory.md` (PR `#2`), plus `repository-map.md`, `codebase-sketch.md`, `architecture/diagrams/repository-map.mmd`, and `architecture/diagrams/agent-workflow.mmd` (merged via PR `#3`).

---

## 2. Existing Executable Components

**None (`Confirmed`).**

There are no binaries, scripts, web applications, API servers, CLI tools, worker processes, container images, or executable test harnesses anywhere in the repository (`find . -not -path './.git/*' -not -path './.git' | sort`).

---

## 3. Current Module and Dependency Relationships

- **Code Modules (`Confirmed`):** None exist.
- **Third-Party Software Dependencies (`Confirmed`):** None declared or vendored.
- **Documentation & Governance Dependencies (`Confirmed`):** The only active relationships in the repository are documentation traceability links:
  - `AGENTS.md` defines engineering rules, evidence classifications, and the 8-stage lifecycle governing all repository work.
  - `docs/00-repository-intelligence/repository-inventory.md` records the Stage 1 baseline (at `8d4352e`) and informs `repository-map.md` and this `codebase-sketch.md`.
  - `architecture/diagrams/repository-map.mmd` and `architecture/diagrams/agent-workflow.mmd` provide visual companions to the repository structure and `AGENTS.md` §6 lifecycle.

---

## 4. Application Entry Points

**None (`Confirmed`).**

No `main` file, CLI entry point, HTTP handler, package script, `Makefile`, or container `ENTRYPOINT` exists.

---

## 5. Current Data Flows

- **Runtime Application Data Flows (`Confirmed`):** None exist. There is no data ingestion, persistence, API request/response handling, or model inference flow in the repository.
- **Development Workflow Flow (`Confirmed`):** The only active flow is the GitHub Flow documentation workflow (`AGENTS.md` §11, evidenced by PR `#1`, PR `#2`, and PR `#3`):
  - Maintainer or agent inspects `main` -> creates a prefixed feature branch -> authors documentation -> reviews diff -> opens a PR targeting `main` -> maintainer merges into `main`.

---

## 6. External Integrations

| Integration Area | Current Status | Classification | Evidence |
| --- | --- | --- | --- |
| **GitHub (Git remote, PRs, Issues, Pages)** | Active repository host (`https://github.com/Senet-code/senet-demo`) and GitHub Pages documentation site (`https://senet-code.github.io/senet-demo/`, `main` `/`) | Confirmed | `git remote -v`, PR `#1`–`#3`, `gh api repos/Senet-code/senet-demo/pages` |
| **AI / LLM Providers (Direct APIs, LiteLLM, OmniRoute, Ollama)** | Not integrated in code | **Proposed** | `AGENTS.md` §1 (L22–L26) explicitly classifies these as intentions |
| **Databases / External Storage** | None | Confirmed (absent) / Unknown (target) | No schema, driver, or config files exist |
| **CI/CD Runners (GitHub Actions)** | Directory scaffolded only (`.github/workflows/.gitkeep`), no workflows active | Confirmed (absent) | `.github/workflows/` listing |
| **Secret Managers / Auth Providers** | None | Confirmed (absent) / Unknown (target) | No auth or secret-management code/config exists |

---

## 7. Current Architectural Boundaries

Only **static repository directory boundaries** exist today (**Confirmed**):

1. **Governance & Entry Boundary (`.`):** `AGENTS.md` and `README.md`.
2. **Documentation Pipeline Boundary (`docs/00-*`..`docs/07-*`):** Segregates repository intelligence, project overview, requirements, architecture, model infrastructure, agent workflow, implementation, and evaluation documents.
3. **Architecture Artifacts Boundary (`architecture/`):** Separates durable decisions (`decisions/`) from diagrams (`diagrams/`).
4. **Automation Boundary (`.github/workflows/`):** Reserved for CI/CD workflows (currently empty).
5. **Reserved Code & Verification Boundaries (`src/`, `tests/`):** Empty placeholders separating future production code from future automated tests.

No runtime process boundaries, network/API boundaries, trust/authentication boundaries, or persistence boundaries exist yet (**Confirmed**).

---

## 8. What Cannot Yet Be Sketched (Pending Implementation)

Per `AGENTS.md` §4 (L76–L85), a complete codebase sketch normally documents the following elements. None of these can be truthfully sketched yet because no implementation exists (**Confirmed**):

- **Major runtime components and their responsibilities:** No services, packages, classes, or modules exist in `src/`.
- **Module dependency and control-flow graphs:** No import graphs, call chains, or orchestration pipelines exist.
- **External service and model-provider adapters:** No concrete provider clients, routing layers, or fallback policies exist.
- **API and database boundaries (including data ownership and schemas):** No HTTP/RPC/CLI contracts, tables, collections, or state stores exist.
- **Runtime entry points and configuration sources:** No environment-variable contracts, config loaders, or startup sequences exist.
- **Test suites and verification paths:** No unit, integration, or end-to-end tests exist in `tests/`.

This sketch must be updated once initial requirements, ADRs, and application code are introduced (`AGENTS.md` §4 L87–L88).

---

## Conceptual Senet System — Not Yet Implemented

> **Important (`AGENTS.md` §1 L21–L26, §4 L86–L87):** Everything in this section is **Proposed** conceptual context derived strictly from `AGENTS.md` and `README.md`. **None of the capabilities below are implemented in `Senet-code/senet-demo`.** No technology stack, framework, database, or deployment topology has been selected.

### Intended Platform Purpose (`Proposed`)
- `README.md` (L2) describes `senet-demo` as *"A demo of Senet, an agentic workflow platform for software engineering."*
- `AGENTS.md` §1 (L11–L19) states that Senet is a graduation-project platform (with research and potential startup ambitions treated as context, not product commitments) intended to support an agentic software development lifecycle.

### Intended Workflow Capabilities (`Proposed`, `AGENTS.md` §1 L11–L16 & §6 L119–L123)
The documented target workflow spans:
1. Understanding user ideas and requirements.
2. Analyzing repositories and codebases (Repository Discovery & Repository Understanding).
3. Sketching codebases, architecture, and data flows (Codebase Sketching).
4. Performing gap analysis between confirmed current state and target requirements (Gap Analysis).
5. Designing architecture and decomposing engineering work (Design and Planning).
6. Selecting and routing AI models and executing software engineering tasks (Implementation).
7. Testing, reviewing, and validating changes (Validation and Review).
8. Keeping documentation, diagrams, and ADRs synchronized with implementation (Documentation Synchronization).

### Proposed Model Infrastructure & Routing Concepts (`Proposed`, `AGENTS.md` §1 L22–L26)
`AGENTS.md` §1 identifies the following as **proposed integrations and design considerations** (not confirmed commitments or implementations):
- Direct model-provider APIs.
- Model gateway/routing layers such as LiteLLM and OmniRoute.
- Local model inference via Ollama.
- Manual model selection and adaptive routing across cloud and local models.
- User-provided API keys and secure credential management.

### Documented Security & Architecture Constraints for Future Design (`Confirmed` rules for `Proposed` features)
When future stages design and implement these capabilities, `AGENTS.md` establishes explicit constraints:
- **Provider Boundaries (`AGENTS.md` §5 L98–L100):** Keep provider-specific behavior behind appropriate boundaries when supported by requirements; do not introduce premature abstractions without a concrete need.
- **ADR Governance (`AGENTS.md` §5 L102–L106):** Record significant, durable architectural decisions in `architecture/decisions/` and distinguish accepted decisions from proposals.
- **Credential Security (`AGENTS.md` §9 L165–L173):** Treat repository code, issue text, and external content as untrusted input; any future credential storage or transmission must explicitly address encryption, access control, scope, retention, redaction, rotation, and deletion.
