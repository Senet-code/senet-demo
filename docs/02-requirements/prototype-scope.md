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
| Project management | Multiple isolated repository contexts, project configuration, local Git and authorized GitHub, committed, staged, human-working and agent-working state differentiation, external modification detection and reconciliation; no cross-project orchestration. |
| Project intelligence | Senet-owned graph schema, source snapshot identity, revision and provenance tracking independent of Hermes user memory and Kandev workflow state, repository structure, symbols, dependencies, architecture, requirements, tasks, revisions and validation evidence; hybrid build/reuse of parsers and indexing tools. |
| Graph synchronization | Incremental updates with conservative invalidation. Rebuild or block affected work when impact is uncertain. Initial language/framework support is bounded and must be chosen and tested. |
| Engineering control | Kandev coordinates task decomposition, dependency-aware scheduling, bounded parallelism, reconciliation of task outputs, workspace ownership, workflow state and approval gates. |
| Execution | Antigravity is the initial and only coding-agent backend; restricted workspaces, implementation, debugging and test attempts. A Senet-owned independent verification layer checks individual tasks and integrated candidates, including baseline-versus-candidate comparison; it cannot rely solely on the worker's claims. |
| Inference | OpenRouter and an eligible local runtime for Hermes; manual selection required, simple rule-based selection recommended. Antigravity retains its own supported authentication and native provider configuration. |
| Version control | Isolated agent workspaces, controlled human staging and branch writes, local reviewable diffs/commits and optional authorized GitHub PR publication; documentation is version-controlled in the project repository. |
| Deployment | Local development and self-hosted staging with Coolify; separately approved immutable artifacts, health verification, controlled rollback and persistent state recovery. Deploy only eligible applications; local-only code stays local unless separate authorization allows transfer. |
| Observability | SigNoz for correlated operational telemetry, Coolify for infrastructure and workload health, OpenTelemetry for approved instrumentation and transport. Authoritative evidence is recorded separately. |

## Governance and workflow

1. Hermes clarifies the request and identifies the authorized project, revision and constraints.
2. Senet Core identifies the committed revision, staged index, human working state and isolated agent working state. Capture the authorized baseline snapshot, retrieve context for that snapshot, refresh stale facts and flag uncertain or conflicting changes. Never overwrite unrelated user edits.
3. Prepare a design and a task plan with explicit dependencies. Require approval of the initial requirements, plan and execution boundaries.
4. Acquire and verify exclusive Senet-managed write ownership of the affected workspace and branch before execution. Kandev coordinates Antigravity in restricted, isolated workspaces; deny human staging and branch-changing operations through Senet while ownership is active. Independent tasks may run concurrently within authorization and resource limits; dependent work consumes the identified, validated outputs of its prerequisites.
5. Independently verify task outputs, reconcile them into a single integrated candidate, and independently check that candidate. Compare the approved baseline (A) and exact integrated candidate (B) using matched fixtures, environment and evaluation criteria; check intended changes, preserved requirements, regressions, security and applicable quality/resource limits. Retry bounded failures only within authorized scope; escalate material plan changes, integration conflicts and unresolved failures.
6. Recheck repository state and ownership before handing back the workspace. Invalidate affected evidence and reconcile or block if an external change is detected. Release ownership only after verified completion or a safe cancellation/recovery handoff that preserves user and agent changes; report the outcome to Hermes. Local delivery is permitted without publishing. Obtain explicit approval for publishing an exact validated revision; merging is a separate human decision.
7. For an eligible application, require separate release approval of an immutable artifact, then verify staging deployment and health. Recover or escalate failures.
8. Synchronize relevant documentation and revision-scoped evidence, report authoritative outcomes to the user, and curate approved durable preferences.

A Senet-managed write lock is an application authorization and coordination control, not a guarantee that a user with external Git/filesystem access cannot modify a local repository. Separate workspaces and indexes prevent routine collisions; detect external staging, commits and working-tree changes at execution checkpoints and before consequential effects. Preserve modifications, block affected effects and reconcile before resuming. Human read, progress, pause and cancellation operations remain available. Do not hold an abandoned lock indefinitely: recovery must verify ownership, active workers and repository state before safe handoff.

Treat repository content, outputs and memory as untrusted. Credentials and access are project/user-scoped, provider credentials remain in their supported runtimes, and logs are redacted. A worktree alone does not provide hostile-code isolation. A single-user pilot does not imply tested multi-user production operation; use synthetic identities for isolation checks.

## Development milestones

| Milestone | Scope and proposed gate |
| --- | --- |
| V0.1.1 | Integration foundation for one authorized task through Hermes, Kandev, Antigravity and OpenRouter. |
| V0.1.2 | Project management: isolated GitHub and local Git contexts with reviewable delivery. |
| V0.1.3 | Graph: construct, persist, retrieve and validate revision-scoped knowledge. |
| V0.1.4 | Knowledge-assisted engineering: coordinate multiple tasks using relevant graph evidence, integrate validated task outputs and compare the combined candidate to its baseline. |
| V0.1.5 | Revision reconciliation: detect external modifications and establish consistent graph state or block. |
| V0.1.6 | Hybrid inference and infrastructure: local inference, observability, staging deployment and recovery. |
| V0.1.7 | Integrated release: pass applicable functional/security/compatibility gates and retain reproducible evidence. |

Milestones are proposed work packages within one release. Introduce approval, isolation, resource control and independent verification at the first executable milestone. The first task uses the applicable gates even when the capabilities behind those gates are delivered in later milestones. Dependencies and estimated resource requirements will be established during detailed planning.

## Out of scope

- Full greenfield generation, custom frontend and enterprise-scale multi-tenant or cross-project orchestration.
- Multiple coding-agent backends, research-grade adaptive agent-model allocation and dependency-aware selective replanning; simple allocation rules and revision reconciliation are not evidence of those research mechanisms.
- Autonomous production deployment, live user-traffic A/B experimentation, continuous autonomous maintenance and foundation-model training.

Generating competing independent candidates for comparison is an optional, budget-gated extension using the same eligible Antigravity backend; it is not required for V0.1. Baseline-versus-candidate comparison is mandatory. This offline comparative validation is not a randomized online A/B experiment.

## Decisions pending design or pilot evidence

Exact supported languages/frameworks, graph schema and storage selection, graph construction tools, snapshot identity and lock/recovery mechanisms, comparator fixtures and quality thresholds, versions, approved providers, secret storage, network/executor topology, numeric performance thresholds, concurrency, retry/time/cost limits and benchmark subset are unresolved. Consider Tree-sitter, SCIP, Graphify, NetworkX, PostgreSQL and pgvector as candidates, not fixed dependencies. Select eligible models and pinned versions only after compatibility, licensing and security review. The team remains resource constrained; one user, disposable repositories and staged integration are the initial pilot, not a claim of production readiness.

Product validation and research validation are distinct. Use proposed SenetBench scenarios and eligible public benchmarks for calibration/comparison subject to the existing [evaluation methodology](../07-evaluation/research-methodology.md) and benchmark review. Pilot evidence establishes numeric targets; correctness, authorization and independent verification are mandatory gates.

[Functional requirements](functional-requirements.md) · [Initial integration architecture](../03-architecture/prototype-architecture.md) · [Requirements](README.md)
