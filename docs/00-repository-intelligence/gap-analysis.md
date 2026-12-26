---
title: Repository Gap Analysis
---

# Repository Gap Analysis

**Iteration 3.8 · PR A** compares [main at 19aa838](https://github.com/Senet-code/senet-demo/tree/19aa838) with the [initial research scope](../02-requirements/scope-and-constraints.md).
This is a readiness assessment. The [research gap analysis](../01-project-overview/research-gap-analysis.md) asks a separate question about prior work.

## What changed since discovery

**Confirmed.** The [inventory](repository-inventory.md) records `8d4352e`. The [map](repository-map.md) and [sketch](codebase-sketch.md) describe `6766381`. Their findings about missing automation apply to those snapshots.
At the PR A base, `.gitignore` covers generated diagrams, Jekyll outputs and Node dependencies. The [Pages workflow](https://github.com/Senet-code/senet-demo/blob/19aa838/.github/workflows/pages.yml) installs the locked Mermaid CLI with Node 22, renders the two diagram sources, builds Jekyll and checks the SVGs. PRs to main run the build. Deployment requires a non-PR run on main.

The [renderer](https://github.com/Senet-code/senet-demo/blob/19aa838/scripts/diagrams/render-diagrams.mjs) reads `architecture/diagrams/*.mmd` and writes `assets/diagrams/*.svg`. These are documentation dependencies and data flows. The [lifecycle diagram](../../assets/diagrams/agent-workflow.svg) describes contributor practice.

## From baseline to research evidence

The first column records **Confirmed** findings from the tracked tree (`git ls-files`) and configuration. The second describes **Proposed** capabilities. The third identifies **Unknown** choices or evidence still needed.

| Baseline | Target | Open work |
| --- | --- | --- |
| Sections 01 and 02 held indexes only. Governance described broad intentions. | Bound the initial product and its research claims. | PR A records [positioning](../01-project-overview/product-positioning.md), comparisons and [research requirements](../02-requirements/research-requirements.md). The title and hypotheses remain provisional. |
| Repository intelligence consisted of manually authored snapshots. No application state store, parser or dependency extractor exists. | Reuse revision-specific project evidence across tasks. | Determine how to identify stale facts, handle incomplete dependencies and protect repository data. |
| `src/` contains only `.gitkeep`. No application manifest, entry point, API, database or provider integration exists. | Split work, assign agent-model pairs and revisit affected tasks as the project changes. | Assess feasibility, resource ceilings, trust boundaries and approval points in PR B. No ADR exists in `architecture/decisions/`. |
| `tests/` contains only `.gitkeep`. There is no application test, lint, build or benchmark command. | Check change correctness and earlier behavior, then compare orchestration decisions. | Define comparable controls, costs, failure handling and measurement in PR C. No experimental outcomes are available. |

**Inferred.** A useful first demonstration would follow one existing requirement through a subsequent change. A static repository summary alone cannot show whether a prior decision was reused safely. This inference motivates the [capability breakdown](../01-project-overview/product-decomposition.md) without selecting an architecture.

[Repository Intelligence](README.md) · [Project Overview](../01-project-overview/README.md)
