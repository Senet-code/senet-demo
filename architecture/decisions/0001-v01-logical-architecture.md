---
title: ADR 0001 — V0.1 Logical Architecture
---

# ADR 0001 — V0.1 Logical Architecture

- Status: Maintainer decisions confirmed in design discussion; repository adoption pending PR J review and merge.
- Date: 29 December 2026
- Scope: Iteration 4.2.1, logical architecture only.

## Context

The [requirements baseline](../../docs/02-requirements/README.md) is merged. The project has documentation CI but no application runtime or executable acceptance evidence. The existing [prototype architecture](../../docs/03-architecture/prototype-architecture.md) and [integration requirements](../../docs/02-requirements/integration-requirements.md) constrain the design. This record chooses logical structure; it does not accept a specific runtime, database, broker or external component version.

| Decision | Selected choice | Alternatives and rationale / consequence |
| --- | --- | --- |
| J-01 | C — Modular Core with isolated executors | Prefer simplicity to microservices and separation to a tightly coupled monolith. Physical isolation and privilege enforcement still need evidence. |
| J-02 | C — Modular hexagonal architecture | Domain modules with ports/adapters rather than purely layered or one undifferentiated hexagon; avoid needless abstractions. |
| J-03 | C — Separate software ownership and integrated platform views | Avoid conflating software authored by Senet with integrated third-party services. Ownership depends on responsibility and authority, not hosting. |
| J-04 | C — Domain-based modules | Bound by responsibility and authority instead of indiscriminately coarse or fine-grained decomposition. Internal granularity evolves with evidence. |
| J-05 | B — Asynchronous-first internal communication | Prioritize message-based coordination over sync-first or hybrid-default. Native queries and atomic effect-boundary checks remain permitted; asynchronous notifications do not confer authority. Durable critical delivery and reconciliation are required. |
| J-06 | C — Hybrid event coordination | Policy coordinator for critical cross-domain gates and choreography for independent reactions; avoid a single universal controller or uncontrolled choreography. Kandev remains sole engineering execution lifecycle authority. |
| J-07 | A — Core-coordinated independent verification | Core policy coordinates isolated independent verification jobs, rather than a dedicated verification service or a committed future extraction. Separate verification identity, protected criteria and exact evidence remain mandatory. |
| J-08 | C — Shared authorization and specialized protected executors | Common policy with effect-boundary checks and scoped identities for Git, database mutations and deployment; avoid broad unified executor privileges. No worker mutation or publication/deployment authority. |
| J-09 | C — Domain ports with service-specific adapters | Avoid an all-purpose integration module and duplicated domain clients; native interfaces first; no wider shared credentials. |
| J-10 | C — Mermaid plus Structurizr | Use Mermaid for conventional diagrams and one version-controlled Structurizr DSL model for C4 views. A pinned local validation and export passed. Publishing and CI adoption need a reproducible build and a review of distribution terms. |

## Consequences and verification

See [detailed architecture](../../docs/03-architecture/detailed-architecture.md) for modules, authority, limits, failure behavior and test crosswalk. The implementation must retain mandatory security, human approvals, independent acceptance, bounded recovery and federated state ownership. Decisions do not authorize bypasses, provider substitution, production effects or scientific claims. Document any future change to these decisions through a reviewed successor ADR. Persisted schema, protocols, transport, executable isolation, compatibility, component versions and measured performance remain open.
