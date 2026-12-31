---
title: V0.1 Prototype Architecture
---

# V0.1 Prototype Architecture

**Proposed · Iteration 4.1.1.** Senet V0.1 is a bounded engineering integration prototype for an existing repository. Hermes is the user-facing intelligence layer; Kandev is its engineering orchestration backbone (a separate service controlled through authorized interfaces, not embedded in Hermes). Antigravity is the first implementation worker. OpenRouter initially serves Hermes, SigNoz receives available redacted operational signals, Coolify manages approved deployment, and GitHub is the source-control authority.

**Scope update · Iteration 4.1.2–4.1.3.** This PR D document describes the initial integration slice; the [expanded V0.1 scope](../02-requirements/prototype-scope.md) and [functional requirements](../02-requirements/functional-requirements.md) add local Git, multi-project isolation, hybrid inference and an initial Senet-owned project knowledge graph. Later detailed design and compatibility/validation coverage must reconcile these additions; existing integration contracts and TC-01–TC-12 retain their prior status. No runtime claim follows from the scope update.

**Integration policy update · Iteration 4.1.6.** The [integration requirements](../02-requirements/integration-requirements.md) refine this initial slice: hybrid integration boundaries, asynchronous-first engineering coordination (native synchronous calls and authoritative queries remain permitted), federated state ownership, collaborative planning, layered orchestration/acceptance, idempotent critical event processing and independent authorization/verification. The older workflow below remains a candidate initial slice, not a final interface topology or a runtime claim. The specific broker, adapters, schemas and version combinations remain design and pilot decisions.

**Logical design update · Iteration 4.2.1 (PR J).** The [detailed architecture](detailed-architecture.md) and [ADR 0001](../../architecture/decisions/0001-v01-logical-architecture.md) refine this slice into modular Core, asynchronous-first internal coordination, Core-coordinated isolated verification and specialized protected execution. The earlier diagram is a historical integration sketch, not an authoritative detailed topology. All runtime and compatibility verification remains open.

![Proposed V0.1 prototype architecture](../../assets/diagrams/prototype-architecture.svg)

[Canonical Mermaid source](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/prototype-architecture.mmd) · [Compatibility assessment](technology-compatibility.md)

## Ownership and boundaries

| State / authority | Proposed owner and responsibility |
| --- | --- |
| Communication, personal preferences, curated memory and conversation history | Hermes, using isolated authorized user profiles and controlled retention. Do not treat memory text as permission. |
| Engineering work, task and workflow state, agent assignment, workspace records and reviews | Kandev; expose permitted status and task IDs to Hermes. Agent-generated plans require applicable authorization. |
| Execution context, code edits and test attempts | Antigravity on a restricted executor; not authoritative for success or deployment. |
| Revisions, branches and reviewable changes | GitHub and authorized Git workspace; main remains protected. |
| Inference identity and receipts | Hermes/OpenRouter for its own calls; Antigravity's own eligible provider separately; never infer cost from a model label. |
| Operational traces, metrics and logs | SigNoz; observability is not a substitute for authoritative decisions, artifacts or evaluation records. |
| Application deployment state, release identity and health | Coolify; only a separately authorized release action may initiate deployment. |
| Revision-aware facts, dependency-aware plan and allocation/replanning decisions | Future Senet core. Neither Hermes memory nor Kandev workflow state is the authoritative project knowledge graph. |

## Proposed workflow

1. User describes an engineering change to Hermes. Hermes clarifies requirements and retrieves authorized preferences. User approves task scope and target repository.
2. Hermes calls Kandev's external MCP through a limited interface. Provide the authorized repository and revision, selected workflow/profile, concise task description and correlation ID. Keep personal histories and secrets out of the request. Verify that creating a task cannot bypass any approval required to start the worker.
3. Kandev manages authorized workflow transitions and launches Antigravity through the compatible ACP integration in a restricted executor. Separate source read, workspace write, review/publish and deployment permissions.
4. Worker examines the selected revision, implements and tests. Capture changed paths, diff, commands/exits, test results, failures and actual agent/model information when observable.
5. Kandev reports state to Hermes. An independent verification step checks acceptance and regression obligations; unknown, skipped or failed checks are not success. User reviews the diff and authorizes any PR publication.
6. GitHub receives a reviewable PR through an authorized path. Merge is a separate human decision. Coolify may deploy an explicitly approved staging revision after the release gate; verify deployed revision, health and outcome, and report failures.
7. Hermes communicates outcomes using task and revision references. Keep user-memory updates limited to approved durable preferences or relevant summaries; operational and research evidence remain separate.

## Trust and failure semantics

- Treat user input, repository text, model output and tool responses as untrusted. Enforce authorization independently of the agent. Restrict execution privileges, filesystem, environment and network, and disallow access across users/projects. A worktree is insufficient for hostile code isolation.
- Use separate least-privilege credentials for model, repository, coordination and deployment boundaries. Keep them out of prompts, logs and code. Supply only the credentials needed by the authorized runtime. Keep Antigravity credentials inside Google's approved runtime. The worker cannot inherit release credentials. Require explicit approval for publication and deployment independently of memory, model suggestions and any automatic tool approval.
- Use stable correlation IDs and task, session, revision, check and deployment references. A timeout or dropped session is unknown until reconciled; do not blindly retry externally visible actions. Record cancellation, failures and missing observations.
- Export redacted metadata through an approved OTel collector; retain logs only for justified purposes. Explicitly record unavailable instrumentation. Never claim traces across uninstrumented components.
- Start with one authorized user and a disposable repository, one restricted worker and staging only. Verify access control with isolated synthetic identities before widening the pilot. Separate homes, credentials, project retrieval and runtime permissions in any multi-user deployment.

## Relationship to research architecture

This prototype is not a replacement for the [proposed architecture](proposed-architecture.md), [three graph architecture](project-graph-architecture.md), or [research requirements](../02-requirements/research-requirements.md). Product integration can provide execution and evidence collection for later PoCs, but project intelligence, adaptive orchestration policy, selective replanning and controlled evaluation remain Senet-owned. Kandev may serve as a runtime adapter to those policies subject to later tests; no architecture decision is accepted here.

[Prototype validation plan](../06-implementation/prototype-validation-plan.md) · [Architecture](README.md)
