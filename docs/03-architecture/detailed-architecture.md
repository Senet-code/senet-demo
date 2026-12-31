---
title: V0.1 Detailed Logical Architecture
---

# V0.1 Detailed Logical Architecture

**Design proposal for repository review · Iteration 4.2.1 (PR J).** The ten maintainer-confirmed design choices are recorded in [ADR 0001](../../architecture/decisions/0001-v01-logical-architecture.md). They refine the merged [V0.1 scope](../02-requirements/prototype-scope.md), [functional](../02-requirements/functional-requirements.md), [non-functional](../02-requirements/non-functional-requirements.md), [security](../02-requirements/security-and-privacy-requirements.md), [integration](../02-requirements/integration-requirements.md) and [acceptance](../02-requirements/evaluation-and-acceptance-requirements.md) obligations. No requirement counts, scientific hypotheses, implementation status, compatibility results or test status change. The 154 product/integration IDs, 24 AT families, 11 SC scenarios, 12 TCs and RR1–RR8 remain authoritative there; runtime tests remain NOT RUN.

## 1. Architectural scope and views

Senet-owned software uses a modular hexagonal Core with domain-based modules, asynchronous-first internal and external engineering communication, hybrid policy coordination, Core-coordinated independent verification, specialized protected executors and domain ports with service-specific adapters. Kandev remains the separate execution orchestration backbone; Hermes owns user interaction and curated memory, and Antigravity is the sole initial implementation worker. The Core is not a second scheduler, conversation store, model gateway or infrastructure manager.

Two complementary views distinguish software responsibility (what Senet develops) from integrated platform composition (what the product operates or depends on). External services remain external to the Senet-owned system in C4, even when self-hosted in the same deployment. Ownership is capability- and authority-specific, not inferred from installation, physical storage or presentation. The conventional platform diagram includes these services without claiming that their implementations or research contributions belong to Senet.

![Proposed integrated platform composition; not a deployment map](../../assets/diagrams/v01-platform-composition.svg)

[Canonical conventional diagram](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/v01-platform-composition.mmd) · [Draft C4 workspace](../../architecture/c4/workspace.dsl)

## 2. Logical module register

Module names below are design labels, not source-package names or a commitment to language, framework or deployment process. Separate authoritative state by domain even when later stored on shared infrastructure. Modules may not directly change another owner's records. A shared event mechanism can reference state but is not itself authority for success, approvals or protected effects.

| Core responsibility | Inputs and outputs | Authority / exclusion |
| --- | --- | --- |
| Project management | Authorized project, repository and snapshot references; local/GitHub registration, workspace ownership, delivery references | Project identity and observations; Git remains authoritative for source/index/working tree, Kandev for execution state. |
| Project intelligence | Source observations, evidence, graph candidates, reviewed facts, context queries | Revision-scoped graph facts; each new or materially changed fact requires authorized review before trusted use. Does not own user memory or execution state. |
| Planning policy | Approved requirements, graph context, dependency constraints, proposed eligible prerequisites, versioned plan | Senet policy and plan acceptance/eligibility; Kandev retains scheduling and execution lifecycle. Collaborative plans require applicable human approval. |
| Verification policy | Exact approved baseline and candidate, protected criteria, independent observations, acceptance decision | Senet acceptance evidence and decisions; worker claims, test output alone and telemetry cannot establish success. Coordinates separately isolated verification jobs, not a dedicated verification service in V0.1. |
| Authorization and security | Authenticated identity, capabilities, exact approval scope, state/version references, revocation | Trusted human approval and policy decisions (not Hermes text or a message); enforce at dispatch and actual protected effects with independently checked scope, freshness and identity. |
| Resource governance | Hierarchical limits, approved caps, usage/receipt references, reservations | Admission and resource policy; actual provider/executor observations remain with owners. Unknown allowance blocks further affected work. |
| Reconciliation | Revision, state-version, timeout, interruption and external-effect observations | Invalidation, recovery policy and verified handoff evidence; do not overwrite human edits or infer failure from timeout. |
| Policy coordination and integration | Commands, events, correlation, domain ports, owner read-back and reconciliation | Coordinates policy gates, not a second execution runtime. Adapters translate native interfaces; unable to enforce/observe required control means block or approved narrow adapter. |

### Module isolation and integration

Domain ports expose minimum required capabilities; service-specific adapters implement eligible native API/MCP/ACP paths where appropriate. Keep independently scoped identities and credentials, even for shared client code. Credentials are resolved only at trusted boundaries, never placed in event payloads or prompts. Hermes retains its eligible cloud/local inference paths, including mandatory manual selection. Antigravity retains native supported authentication/provider configuration via Kandev; do not route all its inference through OpenRouter. Optional automatic selection (FR-32) remains optional. SigNoz receives redacted approved OpenTelemetry signals; Coolify records infrastructure/deployment health. Neither replaces independent evidence or the authority of the actual revision/artifact and domain owner.

## 3. Communication and state semantics

Asynchronous-first applies within Core and across engineering services, not an event-only prohibition on native calls, current-state reads or atomic local guards. Modules exchange scoped commands/events and correlated responses; critical handoffs must be durable and processed at least once with idempotency, expected-state/version checks, bounded retry, and owner read-back. A message is not an authorization decision or proof of effect. No global ordering or exactly-once execution is promised. Async graph refresh must not delay invalidation of affected facts, approvals, eligibility or evidence: stale or unknown required context blocks affected effects immediately.

Hybrid coordination uses an explicit policy coordinator for multi-domain decisions and critical lifecycle gates (scope, plan, independent acceptance, approval, release and recovery), and event-driven module reactions for eligible independent work such as graph candidate refresh and redacted notifications. Kandev schedules authorized tasks and owns execution transitions; Core supplies versioned constraints, prerequisite acceptance and gate outcomes but never creates a competing authoritative workflow replica. Protect domain transitions at the effect boundary, including concurrent revocation and state changes; a previously received event alone cannot authorize a later effect. Exact transport, schemas, transactional boundaries, outbox/inbox, sequencing, broker and persistence choices belong to PR K/N; no product is selected.

![Proposed critical policy and orchestration interaction](../../assets/diagrams/v01-policy-coordination.svg)

[Canonical sequence](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/v01-policy-coordination.mmd)

## 4. Independent verification and protected effects

Core coordinates independently scoped verification jobs using matched approved baseline A and exact candidate B under protected fixtures, environment and criteria. Independently verify each prerequisite output and the integrated candidate. Detect weakened checks, regressions, invalid persistent state and false worker success. Failed, missing, stale, inconclusive or unrun mandatory evidence blocks acceptance. Bind evidence to the project, snapshot or artifact, plan, task, attempt, checks and versions. Verification runs in isolation with its own identity and no publication, deployment or database mutation authority. Route every engineering-related database write, including test setup and cleanup in disposable fixtures, through the separate authorized mutation path. Verification independently reads the applicable baseline and resulting state. Escalate material ambiguity or unverified recovery.

A shared trusted authorization mechanism binds an authenticated human decision to the exact request and canonical details presented through a trusted channel when approval is required. Specialized execution paths have separately scoped identities for Git publication, database mutation and staging deployment. At the effect boundary they recheck current authority, request identity, approved scope and exact revision or artifact, enforce replay protection and reconcile uncertain outcomes before retry. Worker database access, including indirect tool, API and test routes, is read-only and limited to verified authorized operations. Keep mutation, release and approval credentials outside the worker. Verify relevant effects through source and remote PR read-back, database state and invariants, or deployed artifact read-back. Merge remains a separate human decision. Deployment requires independent acceptance of the exact immutable artifact and separate approval. High-impact persistent changes require separate approval and verified recovery.

During active exclusive Senet-managed workspace/branch ownership, reject human staging/branch changes **through Senet**; external Git/filesystem modifications remain possible and must be detected and reconciled without losing unrelated user edits. An uncertain effect is blocked until authoritative reconciliation; high/critical incident containment suspends affected identities/effects and corrective recovery requires human control and independent verification. Observability outages permit only authorized unaffected work while authoritative evidence and mandatory controls remain available. No runtime security or isolation guarantee follows from diagrams.

## 5. C4 and conventional documentation

The [Structurizr workspace](../../architecture/c4/workspace.dsl) defines the system landscape, system context, conceptual containers and Core components from one model. The execution boundaries are logical isolation units. Dynamic C4 views, deployment views and finer diagrams belong to their respective design tasks. Mermaid `.mmd` files remain the source for conventional diagrams. Keep C4 views generated from the DSL.

Local validation used the official Structurizr 2026.09.19 WAR with Java 21.0.4. The `validate` command accepted the workspace and `export -format mermaid` produced all four views. Validation and export ran on a local copy without uploading the model. The prebuilt binary permits free use of these commands. Structurizr Server has separate licensing terms. [Structurizr binaries and terms](https://docs.structurizr.com/binaries) · [Validation](https://docs.structurizr.com/validate) · [Export](https://docs.structurizr.com/export)

GitHub Pages renders the conventional Mermaid sources through the existing workflow. C4 publishing remains a separate decision that needs a reproducible CI build and an accessibility and distribution review. The temporary exports were kept outside the repository.

Official guidance: [C4 model diagrams](https://c4model.com/diagrams), [Structurizr getting started](https://docs.structurizr.com/getting-started), [Mermaid C4 diagrams](https://mermaid.js.org/syntax/c4.html).

## 6. Decision-to-evidence crosswalk

These are primary design validation anchors, not replacements for any originating acceptance conditions. Each remains NOT RUN until executed with exact fixtures and independent evidence.

| Design decisions | Primary requirements | Evidence families | Principal risk |
| --- | --- | --- | --- |
| J-01–J-04 modular boundaries and ownership views | FR-07, FR-13, NFR-INT-04, SEC-MEM-03, IR-BND-04 | AT-02, AT-03, AT-04, AT-06, AT-08, AT-20, AT-22 | Unreviewed facts, state duplication, coupling or cross-project access. |
| J-05–J-06 asynchronous-first, hybrid coordination | FR-22, NFR-REC-02, IR-BND-03, IR-EXE-04 | AT-05, AT-06, AT-08, AT-15, AT-16, AT-23 | Late, duplicate, out-of-order or lost messages, stale gates or concurrent ownership. |
| J-07 independent Core-coordinated verification | FR-33, FR-34, NFR-REP-02, SEC-AGT-03, IR-EXE-03 | AT-07, AT-11, AT-13, AT-23, AT-24 | False success, candidate substitution, unprotected evaluator or persistent-state regression. |
| J-08 shared authorization, specialized executors | FR-24, SEC-AUT-03, SEC-DB-01, SEC-DB-02, SEC-DB-03, IR-EXE-06 | AT-09, AT-10, AT-12, AT-13, AT-17, AT-18 | Scope or identity confusion, replay or unauthorized mutation, release or publication. |
| J-09 domain ports and service-specific adapters | NFR-IOP-01, SEC-CRD-02, SEC-MCP-02, IR-BND-02, IR-BND-05 | AT-08, AT-10, AT-14, AT-19, AT-20 | Unsupported interface, silent fallback, disclosure or drift. |
| J-10 C4 model and conventional diagrams | Documentation toolchain decision | Documentation review, model validation and Pages rendering pilot | Inconsistent hierarchy, stale views or unverified toolchain. |

## 7. Remaining design and feasibility decisions

PR K–L: persistence, data ownership/transactions, graph schema/provenance, parser and storage candidates and revision semantics. PR M–N: state machines, dependencies, message/contract schemas and transports, idempotency, recovery and interface compatibility. PR O–Q: concrete trust boundary enforcement, credential isolation, model/resource controls, telemetry and local/staging deployment. Later planning defines fixtures, pinned versions, platform limits and backlog. These work-package labels are proposed planning aids, not adopted runtime components. No database, broker, language, local inference runtime, execution isolation technology, physical deployment layout, numerical SLA, automatic allocation research mechanism or compatible component release is selected here. Preserve the existing-repository research scope and distinct controlled research evaluation.

[Architecture index](README.md) · [Requirements](../02-requirements/README.md)
