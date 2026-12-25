# Repository Map — `Senet-code/senet-demo`

**Document Status:** Confirmed structural map (Iteration 1, Stage 2: Repository Understanding)  
**Verified Against `main` Commit:** `2960a6ef3627ab46797468ce622bd2690553fafad325c38fe9b10d568f664a90`  
**Prior Baseline Reference:** `docs/00-repository-intelligence/repository-inventory.md` (baseline `8d4352e`, merged via PR `#2`)  
**Inspection Date:** 2026-12-25  
**Companion Diagram:** `architecture/diagrams/repository-map.mmd`

> **Evidence Classification Key (`AGENTS.md` §3)**
> - **Confirmed:** Directly supported by repository files, Git history, local filesystem inspection, or GitHub metadata.
> - **Proposed:** Stated as a goal or future capability in repository documentation, not yet implemented.
> - **Inferred:** A reasonable interpretation from directory naming or standard repository conventions that requires maintainer confirmation.
> - **Unknown:** Not established by available evidence.

---

## 1. Baseline Verification (Incremental Change Since Inventory)

Per `AGENTS.md` §3 (L70–L72), this map verifies the baseline recorded in `docs/00-repository-intelligence/repository-inventory.md` against the current `main` branch (`git diff 8d4352e..2960a6e --stat`):

- **Incremental Change (`Confirmed`):** Exactly one file was added to `main` since baseline `8d4352e` — `docs/00-repository-intelligence/repository-inventory.md` (+286 lines), merged via PR `#2` (`docs/repository-intelligence` -> `main`, merged 2026-12-25T15:46:29Z).
- **Unchanged State (`Confirmed`):** `AGENTS.md`, `README.md`, and all 13 `.gitkeep` placeholder directories remain unchanged. No application code, tests, manifests, CI workflows, or ADRs exist on `main`.

---

## 2. Actual Repository Structure

Complete repository layout on `main` at commit `2960a6e` (verified via `find . -not -path './.git/*' -not -path './.git' | sort`), distinguishing **existing populated files** from **empty placeholder directories** (0-byte `.gitkeep` files):

```text
.
├── AGENTS.md                                      [Populated — Root agent governance guide]
├── README.md                                      [Populated — Minimal repository stub]
├── .github/
│   └── workflows/
│       └── .gitkeep                               [Placeholder — Empty]
├── architecture/
│   ├── decisions/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   └── diagrams/
│       └── .gitkeep                               [Placeholder — Empty on main*]
├── docs/
│   ├── 00-repository-intelligence/
│   │   ├── .gitkeep                               [Placeholder]
│   │   └── repository-inventory.md                [Populated — Stage 1 inventory*]
│   ├── 01-project-overview/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   ├── 02-requirements/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   ├── 03-architecture/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   ├── 04-model-infrastructure/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   ├── 05-agent-workflow/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   ├── 06-implementation/
│   │   └── .gitkeep                               [Placeholder — Empty]
│   └── 07-evaluation/
│       └── .gitkeep                               [Placeholder — Empty]
├── src/
│   └── .gitkeep                                   [Placeholder — Empty]
└── tests/
    └── .gitkeep                                   [Placeholder — Empty]
```

*\*Note: On branch `docs/repository-sketch`, this Stage 2 work adds `docs/00-repository-intelligence/repository-map.md`, `docs/00-repository-intelligence/codebase-sketch.md`, `architecture/diagrams/repository-map.mmd`, and `architecture/diagrams/agent-workflow.mmd` without altering existing files.*

---

## 3. Directory Responsibilities (Existing vs. Intended Future Structure)

| Directory | Current Confirmed State (`2960a6e`) | Intended Future Responsibility | Responsibility Classification | Evidence |
| --- | --- | --- | --- | --- |
| `.` (root) | Contains `AGENTS.md` and `README.md` only | Top-level entry docs, repository hygiene files (`.gitignore`, `LICENSE`), and project manifests once stack is chosen | Confirmed (docs) / Inferred (manifests & hygiene) | Root file listing, `AGENTS.md` §3, §10 |
| `.github/workflows/` | Empty (`.gitkeep` only) | GitHub Actions CI/CD pipelines (lint, test, build, validation) | Inferred (standard GitHub convention) | Commit `44d5b6a`, directory path |
| `architecture/decisions/` | Empty (`.gitkeep` only) | Architecture Decision Records (ADRs) documenting durable architectural choices | Confirmed (`AGENTS.md` §5 L103–L106, §10 L184) | `AGENTS.md` §5, §10 |
| `architecture/diagrams/` | Empty on `main` (`.gitkeep` only); populated on `docs/repository-sketch` | Architecture, repository, and workflow diagrams (e.g., Mermaid `.mmd`) | Confirmed (`AGENTS.md` §3 L57, §10 L184) | `AGENTS.md` §3, §10 |
| `docs/00-repository-intelligence/` | Contains `.gitkeep` and `repository-inventory.md` on `main` | Repository discovery, mapping, and codebase sketching artifacts | Confirmed (Stage 1 inventory present) / Inferred (Stage 2 artifacts) | Commit `2960a6e`, `AGENTS.md` §3, §4 |
| `docs/01-project-overview/` | Empty (`.gitkeep` only) | Project scope, vision, goals, and stakeholder context | Inferred (directory name) | Commit `44d5b6a` |
| `docs/02-requirements/` | Empty (`.gitkeep` only) | Functional/non-functional requirements, constraints, acceptance criteria | Inferred (directory name & `AGENTS.md` §6) | Commit `44d5b6a`, `AGENTS.md` §6 |
| `docs/03-architecture/` | Empty (`.gitkeep` only) | System architecture narratives and component specifications | Inferred (directory name & `AGENTS.md` §5) | Commit `44d5b6a`, `AGENTS.md` §5 |
| `docs/04-model-infrastructure/` | Empty (`.gitkeep` only) | Model provider integrations, routing strategies, and credential/inference docs | Inferred (directory name & `AGENTS.md` §1, §9) | Commit `44d5b6a`, `AGENTS.md` §1, §9 |
| `docs/05-agent-workflow/` | Empty (`.gitkeep` only) | Agent lifecycle orchestration, prompts/tools, and workflow specifications | Inferred (directory name & `AGENTS.md` §6) | Commit `44d5b6a`, `AGENTS.md` §6 |
| `docs/06-implementation/` | Empty (`.gitkeep` only) | Implementation guides, engineering conventions, and setup instructions | Inferred (directory name & `AGENTS.md` §7) | Commit `44d5b6a`, `AGENTS.md` §7 |
| `docs/07-evaluation/` | Empty (`.gitkeep` only) | Testing strategy, benchmarks, validation methodology, and evaluation results | Inferred (directory name & `AGENTS.md` §8) | Commit `44d5b6a`, `AGENTS.md` §8 |
| `src/` | Empty (`.gitkeep` only) | Application source code | Inferred (standard repository convention) | Commit `44d5b6a` |
| `tests/` | Empty (`.gitkeep` only) | Automated test suites | Inferred (standard repository convention) | Commit `44d5b6a` |

---

## 4. Existing Files and Their Roles

| File Path | Status on `main` (`2960a6e`) | Role | Classification |
| --- | --- | --- | --- |
| `AGENTS.md` | Present (237 lines, 11,710 bytes) | Authoritative root engineering guide governing AI coding agents across all 13 policy areas (identity, principles, inspection, sketching, architecture/ADRs, 8-stage lifecycle, implementation, testing, security, docs, GitHub Flow, reporting, prohibited actions) | Confirmed |
| `README.md` | Present (3 lines, 84 bytes) | Minimal public entry-point description ("A demo of Senet, an agentic workflow platform for software engineering") | Confirmed |
| `docs/00-repository-intelligence/repository-inventory.md` | Present (287 lines, 26,584 bytes) | Stage 1 baseline inventory documenting repository profile, branches, commit log, directory/file inventory, stack/readiness gaps, and maintainer questions | Confirmed |
| 13 × `**/.gitkeep` | Present (0 bytes each) | Empty placeholder files preserving scaffolded directory structure in Git since commit `44d5b6a` | Confirmed |

---

## 5. Documentation Organization

The repository organizes documentation into three distinct tiers (**Confirmed** by directory layout and `AGENTS.md` §10):

1. **Root Governance & Entry Tier (`.`):**
   - `AGENTS.md` establishes engineering rules, evidence standards, and lifecycle discipline.
   - `README.md` serves as the human-facing repository landing page (currently minimal).
2. **Numbered Lifecycle & Domain Documentation Tier (`docs/00-*` through `docs/07-*`):**
   - Structured as an eight-folder sequence (`00-repository-intelligence` -> `07-evaluation`).
   - Only `docs/00-repository-intelligence/` is currently populated (`Confirmed`); `01` through `07` are empty scaffolds (`Confirmed`) whose intended scopes are **Inferred** from folder names and `AGENTS.md`.
3. **Architectural Artifacts Tier (`architecture/`):**
   - Split cleanly into `architecture/decisions/` (durable ADRs, currently empty) and `architecture/diagrams/` (visual architecture/workflow diagrams, empty on `main`, receiving the first two `.mmd` diagrams in this stage).

---

## 6. GitHub Workflow and Repository Organization

- **Workflow Model (`Confirmed`):** GitHub Flow (`AGENTS.md` §11) — keep `main` stable, perform focused work on prefixed branches (`docs/`, `feat/`, `fix/`, `refactor/`, `test/`), and merge via pull requests.
- **Observed History (`Confirmed`):**
  - PR `#1` (`docs/root-agents` -> `main`, merged 2026-12-24T23:13:39Z): added `AGENTS.md`.
  - PR `#2` (`docs/repository-intelligence` -> `main`, merged 2026-12-25T15:46:29Z): added `docs/00-repository-intelligence/repository-inventory.md`.
- **Remote Branches (`Confirmed` via `git ls-remote --heads origin`):**
  - Existing on `origin` at current `main` (`2960a6e`): `main` (`2960a6e`), `docs/root-agents` (`7acbc79`, merged), and `docs/repository-intelligence` (`8b0b1ba`, merged).
  - Created after `2960a6e` for Stage 2: `docs/repository-sketch`.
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

The following standard repository components are **Confirmed absent** at commit `2960a6e`:

| Category | Missing Components | Impact |
| --- | --- | --- |
| **Application & Tests** | Source files in `src/`, test suites in `tests/` | Repository is non-executable and non-testable |
| **Build & Dependencies** | Language manifests/lockfiles (`package.json`, `pyproject.toml`, `go.mod`, etc.), build/lint/test scripts | No reproducible environment or validation commands |
| **CI/CD & GitHub Governance** | Workflow YAML files in `.github/workflows/`, `CODEOWNERS`, PR/issue templates | No automated checks on pull requests |
| **Repository Hygiene & Legal** | `.gitignore`, `.editorconfig`, `LICENSE`, `SECURITY.md`, `CONTRIBUTING.md` | Risk of committing secrets/artifacts; unclear licensing and vulnerability reporting |
| **Architecture & Requirements** | Populated docs in `docs/01-*`..`docs/07-*`, ADR template and ADRs in `architecture/decisions/` | Technology stack, runtime boundaries, and scope remain undecided |
| **Runtime Configuration** | `.env.example`, configuration schemas, secret-management conventions | No established configuration or credential boundary |
