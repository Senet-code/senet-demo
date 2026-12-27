---
title: Repository Map
---

# Repository Map — `Senet-code/senet-demo`

> **Historical snapshot.** The tables below describe the Stage 2 baseline. The companion diagram records the PR A layout. See the [Iteration 3 closure audit](iteration-3-closure.md) for the post-PR C inventory.

**Document Status:** Confirmed structural map (Iteration 1, Stage 2: Repository Understanding; synchronized in Iteration 2)  
**Verified Against `main` Commit:** `676638100fe1aa744dd9b765250292575a71576dd433e3185bb1a1f2daf7ea8a`  
**Prior Baseline References:** `docs/00-repository-intelligence/repository-inventory.md` (baseline `8d4352e`, merged via PR `#2` at `2960a6e`)  
**Inspection Date:** 2026-12-25  
**Companion Diagram:** [Rendered SVG](../../assets/diagrams/repository-map.svg) · [Canonical Mermaid Source (`architecture/diagrams/repository-map.mmd`)](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/repository-map.mmd)

> **Evidence Classification Key (`AGENTS.md` §3)**
> - **Confirmed:** Directly supported by repository files, Git history, local filesystem inspection, or GitHub metadata.
> - **Proposed:** Stated as a goal or future capability in repository documentation, not yet implemented.
> - **Inferred:** A reasonable interpretation from directory naming or standard repository conventions that requires maintainer confirmation.
> - **Unknown:** Not established by available evidence.

---

## 1. Baseline Verification (Incremental Change Since Inventory)

Per `AGENTS.md` §3 (L70–L72), this map verifies changes on `main` since the Stage 1 inventory baseline (`8d4352e`):

- **PR `#2` (`8d4352e..2960a6e`, `Confirmed`):** Added `docs/00-repository-intelligence/repository-inventory.md` (+286 lines), merged from `docs/repository-intelligence` into `main` on 2026-12-25T15:46:29Z.
- **PR `#3` (`2960a6e..6766381`, `Confirmed`):** Added the four Stage 2 artifacts — `docs/00-repository-intelligence/repository-map.md`, `docs/00-repository-intelligence/codebase-sketch.md`, `architecture/diagrams/repository-map.mmd`, and `architecture/diagrams/agent-workflow.mmd` (+373 lines total), merged from `docs/repository-sketch` into `main` on 2026-12-25T15:53:31Z.
- **Unchanged Implementation State (`Confirmed`):** `AGENTS.md` and all 13 `.gitkeep` placeholder directories remain present. No application code, tests, manifests, CI workflows, or ADRs exist on `main`.

---

## 2. Actual Repository Structure

Complete repository layout on `main` at commit `6766381` (verified via Git history and local tree inspection), distinguishing **existing populated files** from **empty placeholder directories** (0-byte `.gitkeep` files):

```text
.
├── AGENTS.md                                      [Populated — Root agent governance guide]
├── README.md                                      [Populated — Repository documentation index*]
├── .github/
│   └── workflows/
│       └── .gitkeep                               [Placeholder — Empty]
├── architecture/
│   ├── decisions/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   └── diagrams/
│       ├── .gitkeep                               [Placeholder]
│       ├── agent-workflow.mmd                     [Populated — Stage 2 lifecycle diagram]
│       └── repository-map.mmd                     [Populated — Stage 2 repository map diagram]
├── docs/
│   ├── 00-repository-intelligence/
│   │   ├── .gitkeep                               [Placeholder]
│   │   ├── codebase-sketch.md                     [Populated — Stage 2 codebase sketch]
│   │   ├── repository-inventory.md                [Populated — Stage 1 baseline inventory]
│   │   └── repository-map.md                      [Populated — Stage 2 structural map]
│   ├── 01-project-overview/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   ├── 02-requirements/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   ├── 03-architecture/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   ├── 04-model-infrastructure/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   ├── 05-agent-workflow/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   ├── 06-implementation/
│   │   └── .gitkeep                               [Placeholder — Empty on main*]
│   └── 07-evaluation/
│       └── .gitkeep                               [Placeholder — Empty on main*]
├── src/
│   └── .gitkeep                                   [Placeholder — Empty]
└── tests/
    └── .gitkeep                                   [Placeholder — Empty]
```

*\*Note: Iteration 2 (`docs/markdown-pages-portal`) expands `README.md`, adds root `index.md` for the GitHub Pages portal, and adds section-level `README.md` indexes across `docs/00-repository-intelligence/` through `docs/07-evaluation/`.*

### Visual Repository Map

![Repository Map](../../assets/diagrams/repository-map.svg)

*Canonical Mermaid source: [`architecture/diagrams/repository-map.mmd`](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/repository-map.mmd)*

---

## 3. Directory Responsibilities (Existing vs. Intended Future Structure)

| Directory | Current Confirmed State (`6766381`) | Intended Future Responsibility | Responsibility Classification | Evidence |
| --- | --- | --- | --- | --- |
| `.` (root) | Contains `AGENTS.md` and `README.md` on `main` (plus `index.md` added in Iteration 2) | Top-level entry docs, GitHub Pages landing page, repository hygiene files (`.gitignore`, `LICENSE`), and project manifests once stack is chosen | Confirmed (docs) / Inferred (manifests & hygiene) | Root file listing, `AGENTS.md` §3, §10 |
| `.github/workflows/` | Empty (`.gitkeep` only) | GitHub Actions CI/CD pipelines (lint, test, build, validation) | Inferred (standard GitHub convention) | Commit `44d5b6a`, directory path |
| `architecture/decisions/` | Empty (`.gitkeep` only) | Architecture Decision Records (ADRs) documenting durable architectural choices | Confirmed (`AGENTS.md` §5 L103–L106, §10 L184) | `AGENTS.md` §5, §10 |
| `architecture/diagrams/` | Contains `.gitkeep`, `repository-map.mmd`, and `agent-workflow.mmd` on `main` | Architecture, repository, and workflow diagrams (e.g., Mermaid `.mmd`) | Confirmed (`AGENTS.md` §3 L57, §10 L184, PR `#3`) | Commit `6766381`, `AGENTS.md` §3, §10 |
| `docs/00-repository-intelligence/` | Contains `.gitkeep`, `repository-inventory.md`, `repository-map.md`, and `codebase-sketch.md` on `main` | Repository discovery, mapping, and codebase sketching artifacts | Confirmed (PR `#2`, PR `#3`, `AGENTS.md` §3, §4) | Commits `2960a6e`, `6766381` |
| `docs/01-project-overview/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Project scope, vision, goals, and stakeholder context | Inferred (directory name) | Commit `44d5b6a` |
| `docs/02-requirements/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Functional/non-functional requirements, constraints, acceptance criteria | Inferred (directory name & `AGENTS.md` §6) | Commit `44d5b6a`, `AGENTS.md` §6 |
| `docs/03-architecture/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | System architecture narratives and component specifications | Inferred (directory name & `AGENTS.md` §5) | Commit `44d5b6a`, `AGENTS.md` §5 |
| `docs/04-model-infrastructure/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Model provider integrations, routing strategies, and credential/inference docs | Inferred (directory name & `AGENTS.md` §1, §9) | Commit `44d5b6a`, `AGENTS.md` §1, §9 |
| `docs/05-agent-workflow/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Agent lifecycle orchestration, prompts/tools, and workflow specifications | Inferred (directory name & `AGENTS.md` §6) | Commit `44d5b6a`, `AGENTS.md` §6 |
| `docs/06-implementation/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Implementation guides, engineering conventions, and setup instructions | Inferred (directory name & `AGENTS.md` §7) | Commit `44d5b6a`, `AGENTS.md` §7 |
| `docs/07-evaluation/` | Empty on `main` (`.gitkeep` only; section index added in Iteration 2) | Testing strategy, benchmarks, validation methodology, and evaluation results | Inferred (directory name & `AGENTS.md` §8) | Commit `44d5b6a`, `AGENTS.md` §8 |
| `src/` | Empty (`.gitkeep` only) | Application source code | Inferred (standard repository convention) | Commit `44d5b6a` |
| `tests/` | Empty (`.gitkeep` only) | Automated test suites | Inferred (standard repository convention) | Commit `44d5b6a` |

---

## 4. Existing Files and Their Roles

| File Path | Status on `main` (`6766381`) | Role | Classification |
| --- | --- | --- | --- |
| `AGENTS.md` | Present (237 lines, 11,710 bytes) | Authoritative root engineering guide governing AI coding agents across all 13 policy areas (identity, principles, inspection, sketching, architecture/ADRs, 8-stage lifecycle, implementation, testing, security, docs, GitHub Flow, reporting, prohibited actions) | Confirmed |
| `README.md` | Present (stub on `6766381`; expanded to documentation hub in Iteration 2) | Canonical human-facing repository overview and documentation navigation hub | Confirmed |
| `docs/00-repository-intelligence/repository-inventory.md` | Present (287 lines, merged via PR `#2`) | Stage 1 baseline inventory (at `8d4352e`) documenting repository profile, branches, commit log, directory/file inventory, stack/readiness gaps, and maintainer questions | Confirmed |
| `docs/00-repository-intelligence/repository-map.md` | Present (merged via PR `#3`) | Stage 2 structural map of repository layout, directory responsibilities, documentation organization, and missing components | Confirmed |
| `docs/00-repository-intelligence/codebase-sketch.md` | Present (merged via PR `#3`) | Stage 2 pre-implementation codebase sketch and clearly separated conceptual overview | Confirmed |
| `architecture/diagrams/repository-map.mmd` | Present (merged via PR `#3`) | Mermaid flowchart of actual repository structure and governance/documentation relationships | Confirmed |
| `architecture/diagrams/agent-workflow.mmd` | Present (merged via PR `#3`) | Mermaid flowchart of the eight-stage agent engineering lifecycle documented in `AGENTS.md` §6 | Confirmed |
| 13 × `**/.gitkeep` | Present (0 bytes each) | Empty placeholder files preserving scaffolded directory structure in Git since commit `44d5b6a` | Confirmed |

---

## 5. Documentation Organization

The repository organizes documentation into three distinct tiers (**Confirmed** by directory layout and `AGENTS.md` §10):

1. **Root Governance & Entry Tier (`.`):**
   - `AGENTS.md` establishes engineering rules, evidence standards, and lifecycle discipline.
   - `README.md` serves as the canonical repository documentation hub (and `index.md`, added in Iteration 2, serves as the GitHub Pages portal landing page).
2. **Numbered Lifecycle & Domain Documentation Tier (`docs/00-*` through `docs/07-*`):**
   - Structured as an eight-folder sequence (`00-repository-intelligence` -> `07-evaluation`).
   - `docs/00-repository-intelligence/` is populated on `main` (`6766381`) with Stage 1 and Stage 2 documents (`Confirmed`); `01` through `07` have no technical specifications yet (`Confirmed`), with section-level navigation indexes added in Iteration 2.
3. **Architectural Artifacts Tier (`architecture/`):**
   - Split cleanly into `architecture/decisions/` (durable ADRs, currently empty) and `architecture/diagrams/` (populated on `main` at `6766381` with `repository-map.mmd` and `agent-workflow.mmd`).

---

## 6. GitHub Workflow and Repository Organization

- **Workflow Model (`Confirmed`):** GitHub Flow (`AGENTS.md` §11) — keep `main` stable, perform focused work on prefixed branches (`docs/`, `feat/`, `fix/`, `refactor/`, `test/`), and merge via pull requests.
- **Observed History (`Confirmed`):**
  - PR `#1` (`docs/root-agents` -> `main`, merged 2026-12-24T23:13:39Z): added `AGENTS.md`.
  - PR `#2` (`docs/repository-intelligence` -> `main`, merged 2026-12-25T15:46:29Z): added `docs/00-repository-intelligence/repository-inventory.md`.
  - PR `#3` (`docs/repository-sketch` -> `main`, merged 2026-12-25T15:53:31Z): added `repository-map.md`, `codebase-sketch.md`, `repository-map.mmd`, and `agent-workflow.mmd`.
- **Remote Branches (`Confirmed` via `git ls-remote --heads origin`):**
  - Existing on `origin` at current `main` (`6766381`): `main` (`6766381`), `docs/root-agents` (`7acbc79`, merged), `docs/repository-intelligence` (`8b0b1ba`, merged), and `docs/repository-sketch` (`ca670db`, merged).
  - Created after `6766381` for Iteration 2: `docs/markdown-pages-portal`.
- **GitHub Pages Publishing (`Confirmed` via `gh api repos/Senet-code/senet-demo/pages`):** Enabled and built (`status: "built"`, `build_type: "legacy"`, `source: main /`, `https_enforced: true`), publishing to `https://senet-code.github.io/senet-demo/`.
- **Automation & Governance Gaps (`Confirmed` / `Unknown`):** `.github/workflows/` has no workflow files (`Confirmed`); no `CODEOWNERS`, PR template, or issue templates exist (`Confirmed`); classic branch protection on `main` is `protected: false` via GitHub Branches API (`Confirmed`), while separate GitHub repository rulesets remain unverified (`Unknown`).

---

## 7. Relationships Between Existing Repository Artifacts

Because no application code exists yet, all confirmed relationships are **governance, traceability, and documentation relationships** (`Confirmed`):

- **`AGENTS.md` -> All Repository Areas:** Governs agent behavior across `docs/`, `architecture/decisions/`, `architecture/diagrams/`, `README.md`, `src/`, `tests/`, and GitHub Flow PRs (`AGENTS.md` §10, §11).
- **`AGENTS.md` §6 -> `architecture/diagrams/agent-workflow.mmd`:** Defines the 8-stage engineering lifecycle and feedback rules visualized in the workflow diagram.
- **`README.md` + `AGENTS.md` + Git/GitHub State -> `docs/00-repository-intelligence/repository-inventory.md`:** Primary evidence inputs that produced the Stage 1 inventory.
- **`repository-inventory.md` -> `repository-map.md` & `codebase-sketch.md`:** Serves as the verified baseline reference extended by this Stage 2 structural map and codebase sketch.
- **`repository-map.md` <-> `architecture/diagrams/repository-map.mmd`:** Prose and Mermaid representations of the same verified repository structure.

---

## 8. Missing Structural Components

The following standard repository components are **Confirmed absent** at commit `6766381`:

| Category | Missing Components | Impact |
| --- | --- | --- |
| **Application & Tests** | Source files in `src/`, test suites in `tests/` | Repository is non-executable and non-testable |
| **Build & Dependencies** | Language manifests/lockfiles (`package.json`, `pyproject.toml`, `go.mod`, etc.), build/lint/test scripts | No reproducible environment or validation commands |
| **CI/CD & GitHub Governance** | Workflow YAML files in `.github/workflows/`, `CODEOWNERS`, PR/issue templates | No automated checks on pull requests |
| **Repository Hygiene & Legal** | `.gitignore`, `.editorconfig`, `LICENSE`, `SECURITY.md`, `CONTRIBUTING.md` | Risk of committing secrets/artifacts; unclear licensing and vulnerability reporting |
| **Architecture & Requirements** | Populated docs in `docs/01-*`..`docs/07-*`, ADR template and ADRs in `architecture/decisions/` | Technology stack, runtime boundaries, and scope remain undecided |
| **Runtime Configuration** | `.env.example`, configuration schemas, secret-management conventions | No established configuration or credential boundary |
