---
title: V0.1 Prototype Scope
---

# V0.1 Prototype Scope

**Proposed for repository review · Iteration 4.1.2.** The proposed prototype uses project-aware, supervised engineering workflows to evolve existing software repositories. It extends the initial integration slice with Senet-owned persistent project intelligence, local Git and hybrid inference. Implementation, compatibility and detailed design remain open. [Research requirements](research-requirements.md) and [research scope](scope-and-constraints.md) continue to govern work under Hypothesis B.

## Product and users

Developers are the primary audience; non-technical users are a secondary audience, with accessibility improved over time. One authorized user can manage multiple isolated projects, with each engineering request scoped to one selected project. Support existing GitHub repositories and local Git repositories, including repositories without a remote. Use Hermes' native interfaces initially, deferring a custom frontend. The intended lifecycle spans requirements clarification, analysis, design, planning, multi-task implementation, independent validation, review, optional publication and authorized staging deployment.

## Scope and ownership

| Area | Included in V0.1 |
| --- | --- |
| User intelligence | Hermes communication, requirements clarification, curated user preferences, conversation history, project selection, progress and approval requests; inspect, correct and request deletion according to retention policy. |
| Project management | Multiple isolated repository contexts, project configuration, local Git and authorized GitHub, external revision detection and reconciliation; no cross-project orchestration. |
| Project intelligence | Senet-owned graph schema, revision and provenance tracking independent of Hermes user memory and Kandev workflow state, repository structure, symbols, dependencies, architecture, requirements, tasks, revisions and validation evidence; hybrid build/reuse of parsers and indexing tools. |
| Graph synchronization | Incremental updates with conservative invalidation. Rebuild or block affected work when impact is uncertain. Initial language/framework support is bounded and must be chosen and tested. |
| Engineering control | Kandev coordinates task decomposition, dependency-aware scheduling, bounded parallelism, workflow state and approval gates. |
| Execution | Antigravity is the initial and only coding-agent backend; restricted workspaces, implementation, debugging and test attempts. Independent validation cannot rely solely on the worker's claims. |
| Inference | OpenRouter and an eligible local runtime for Hermes; manual selection required, simple rule-based selection recommended. Antigravity retains its own supported authentication and native provider configuration. |
| Version control | Local reviewable diffs/commits and optional authorized GitHub PR publication; documentation is version-controlled in the project repository. |
| Deployment | Local development and self-hosted staging with Coolify; separately approved immutable artifacts, health verification, controlled rollback and persistent state recovery. Deploy only eligible applications; local-only code stays local unless separate authorization allows transfer. |
| Observability | SigNoz for correlated operational telemetry, Coolify for infrastructure and workload health, OpenTelemetry for approved instrumentation and transport. Authoritative evidence is recorded separately. |

## Governance and workflow

1. Hermes clarifies the request and identifies the authorized project, revision and constraints.
2. Senet Core discovers/retrieves current graph context, refreshes stale facts and flags uncertain or conflicting changes. Never overwrite unrelated user edits.
3. Prepare a design and a task plan with explicit dependencies. Require approval of the initial requirements, plan and execution boundaries.
4. Kandev coordinates Antigravity in restricted workspaces. Independent tasks may run concurrently within authorization and resource limits; dependent work waits for required prerequisites.
5. Independently verify candidate changes and previous applicable behavior. Retry bounded failures only within authorized scope; escalate material plan changes and unresolved failures.
6. Obtain explicit approval for publishing an exact validated revision. Local delivery is permitted without publishing; merging is a separate human decision.
7. For an eligible application, require separate release approval of an immutable artifact, then verify staging deployment and health. Recover or escalate failures.
8. Synchronize relevant documentation and revision-scoped evidence, report authoritative outcomes to the user, and curate approved durable preferences.

Treat repository content, outputs and memory as untrusted. Credentials and access are project/user-scoped, provider credentials remain in their supported runtimes, and logs are redacted. A worktree alone does not provide hostile-code isolation. A single-user pilot does not imply tested multi-user production operation; use synthetic identities for isolation checks.

## Development milestones

| Milestone | Scope and proposed gate |
| --- | --- |
| V0.1.1 | Integration foundation for one authorized task through Hermes, Kandev, Antigravity and OpenRouter. |
| V0.1.2 | Project management: isolated GitHub and local Git contexts with reviewable delivery. |
| V0.1.3 | Graph: construct, persist, retrieve and validate revision-scoped knowledge. |
| V0.1.4 | Knowledge-assisted engineering: coordinate multiple tasks using relevant graph evidence. |
| V0.1.5 | Revision reconciliation: detect external modifications and establish consistent graph state or block. |
| V0.1.6 | Hybrid inference and infrastructure: local inference, observability, staging deployment and recovery. |
| V0.1.7 | Integrated release: pass applicable functional/security/compatibility gates and retain reproducible evidence. |

Milestones are proposed work packages within one release. Introduce approval, isolation, resource control and independent verification at the first executable milestone. The first task uses the applicable gates even when the capabilities behind those gates are delivered in later milestones. Dependencies and estimated resource requirements will be established during detailed planning.

## Out of scope

- Full greenfield generation, custom frontend and enterprise-scale multi-tenant or cross-project orchestration.
- Multiple coding-agent backends, research-grade adaptive agent-model allocation and dependency-aware selective replanning; simple allocation rules and revision reconciliation are not evidence of those research mechanisms.
- Autonomous production deployment, continuous autonomous maintenance and foundation-model training.

## Decisions pending design or pilot evidence

Exact supported languages/frameworks, graph schema and storage selection, graph construction tools, versions, approved providers, secret storage, network/executor topology, numeric performance thresholds, concurrency, retry/time/cost limits and benchmark subset are unresolved. Consider Tree-sitter, SCIP, Graphify, NetworkX, PostgreSQL and pgvector as candidates, not fixed dependencies. Select eligible models and pinned versions only after compatibility, licensing and security review. The team remains resource constrained; one user, disposable repositories and staged integration are the initial pilot, not a claim of production readiness.

Product validation and research validation are distinct. Use proposed SenetBench scenarios and eligible public benchmarks for calibration/comparison subject to the existing [evaluation methodology](../07-evaluation/research-methodology.md) and benchmark review. Pilot evidence establishes numeric targets; correctness, authorization and independent verification are mandatory gates.

[Functional requirements](functional-requirements.md) · [Initial integration architecture](../03-architecture/prototype-architecture.md) · [Requirements](README.md)
