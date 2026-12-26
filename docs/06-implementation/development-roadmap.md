---
title: Development Roadmap
---

# Development Roadmap

**Proposed planning scenario.** Thirty-six relative project weeks fit within the [6–12 month horizon](../02-requirements/scope-and-constraints.md). Calendar dates, developer assignments and deadlines remain open. Plan around evidence gates and review capacity for approximately 3–5 developers. Shift time between stages when measurements warrant it.

![Proposed 36-week roadmap with overlapping work](../../assets/diagrams/development-roadmap.svg)

| Project weeks | Work and dependencies | Milestone acceptance |
| --- | --- | --- |
| 1–4 | Refine requirements and Iteration 4 design. Agree on safe fixtures, evidence ownership, interfaces and resource measurement. | Maintainers review scope, handoff fields, risk and access limits. Identify authorized pilot workloads. |
| 5–10 | Partly parallel repository intelligence, agent execution and hybrid model gateway work. Use shared fixtures and review controls. | PoCs 01–03 demonstrate provenance, comparable isolated adapter execution and eligible access on both inference paths. Record costs and hardware limitations. |
| 11–15 | Persist and refresh project state after PoC-01. Continue integration review of execution and model access where needed. | PoC-04 recovers state, handles revision change and records reuse or rejection. |
| 16–21 | Integrate adaptive planning and allocation after state, execution and model paths are ready. | PoC-05 records ready work, eligibility and decisions, and handles blocked prerequisites and resume. |
| 22–26 | Add selective replanning and integration validation. Exercise conflicts, incorrect impact and safe recovery. | PoC-06 shows fresh evidence after a controlled change and justification for retained work. |
| 27–32 | Build and verify evaluation harness, run pilots, then execute research experiments when controls, budget and procedures reviewed in PR C permit. | PoC-07 produces comparable redacted records. Proceed with experiments only after reproducibility, resource and safety gates. |
| 33–36 | Prepare paper, document limitations and results, and rehearse the presentation. Start outlining during pilot analysis when capacity allows. | Trace claims to completed runs, include limitations and review artifacts and presentation with maintainers. |

Use the [risk register](../01-project-overview/feasibility-analysis.md#risk-register) when adjusting dates. If a gate slips, preserve the existing-repository research slice and reassess framework integrations and optional investigations with maintainers.

[Implementation](README.md) · [Proof of concept roadmap](proof-of-concept-roadmap.md)
