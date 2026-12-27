---
title: V0.1 Functional Requirements
---

# V0.1 Functional Requirements

**Proposed for repository review · Iteration 4.1.3.** These 47 functional requirements describe the expanded [V0.1 prototype scope](prototype-scope.md). **Must** means mandatory for the included V0.1 capability. **Should** means desired and deferrable with documented review. The acceptance conditions guide future validation. Numerical limits, supported languages, provider eligibility, storage and interfaces remain open.

## User interaction and memory

**Primary components:** Hermes Agent.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-01 | Accept natural-language engineering requests | User can describe an intended feature, fix or modification and receive a contextual response. | Must |
| FR-02 | Conduct requirements clarification | Missing or conflicting requirements trigger clarification before consequential execution. | Must |
| FR-03 | Maintain persistent user preferences and conversation history | Authorized information remains available across sessions and restarts; users can inspect, correct and request deletion according to retention policy. | Must |
| FR-04 | Communicate engineering progress and request decisions | Hermes reports authoritative task status, blockers, approvals and verified outcomes. | Must |

## Project management

**Primary components:** Hermes, Senet Core, Kandev.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-05 | Register multiple projects | One user can register and select between multiple authorized projects. | Must |
| FR-06 | Connect GitHub and local Git repositories | Both repository types can be registered and accessed without requiring local repositories to have a remote. | Must |
| FR-07 | Manage isolated project contexts | Register two disposable projects with distinct task records, graph facts and synthetic credentials. After switching projects, verify the selected project can access its own permitted records and access to the other project's records is denied. | Must |
| FR-08 | Maintain project configuration | Repository location, target branch, workflow settings and authorized resources can be configured and retrieved. | Must |

## Repository intelligence

**Primary components:** Senet Core, Antigravity.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-09 | Discover repository structure | Identify relevant files, directories, languages, manifests and project conventions within the supported scope. | Must |
| FR-10 | Analyze codebase structure and dependencies | Extract supported symbols, imports and relationships with evidence and explicit limitations. | Must |
| FR-11 | Generate repository architecture sketches | Produce reviewable, source-supported component and dependency descriptions. | Must |
| FR-12 | Detect and reconcile repository source states | Distinguish the committed revision, staged index, human working state and isolated agent working state with identifiable snapshots. Detect external staged, unstaged, added/deleted files and revision changes, including when HEAD is unchanged, before starting/resuming affected work and before consequential effects. Preserve user changes, invalidate affected evidence and reconcile or block. | Must |

## Project knowledge graph

**Primary components:** Senet Core.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-13 | Construct a project knowledge graph | Represent repository structure, code entities, dependencies, architecture, requirements, tasks and validation evidence where available. | Must |
| FR-14 | Persist snapshot-aware project knowledge | Stored facts retain their project identity, applicable revision and source snapshot, provenance and evidence status. Distinct staged, human and agent snapshots at the same committed revision cannot be mistaken for one another. | Must |
| FR-15 | Retrieve relevant project context | For a fixture request, return relevant facts for the authorized project and actual source snapshot. Detect stale or uncertain facts, including changes at the same committed revision, before they can guide execution. | Must |
| FR-16 | Update the graph incrementally | For representative edits, additions, deletions, staged/unstaged changes and revision changes, record facts refreshed, invalidated and retained with their evidence. Supported repository-derived facts agree with a clean rebuild of the same authorized snapshot. Report unresolved discrepancies and block affected work under FR-17. | Must |
| FR-17 | Rebuild or reconcile unreliable graph state | If an update is incomplete or inconsistent, rebuild and verify the graph or block affected work pending resolution. | Must |

## Engineering planning

**Primary components:** Hermes, Senet Core, Kandev.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-18 | Establish an engineering specification | User requirements are converted into a reviewable specification with acceptance conditions. | Must |
| FR-19 | Produce a proposed engineering design | The design identifies relevant components, constraints and intended modifications. | Must |
| FR-20 | Decompose objectives into engineering tasks | Complex objectives produce individually identifiable tasks connected to their originating requirements. | Must |
| FR-21 | Establish task dependencies | Identify prerequisites, independent tasks, unresolved dependencies and invalid dependency cycles. | Must |

## Workflow orchestration

**Primary components:** Kandev.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-22 | Execute dependency-aware workflows and integrate task outputs | Dependent tasks start only after prerequisites are satisfied and consume identified, validated prerequisite outputs. Missing, failed or cyclic prerequisites block affected tasks visibly. Reconcile task outputs into one identifiable candidate, record conflicts and block acceptance until resolved or escalated. | Must |
| FR-23 | Support bounded parallel execution | Independent tasks run concurrently only in authorized isolated workspaces under verified ownership, task policies and resource limits. A fixture with overlapping or incompatible outputs cannot silently overwrite changes or bypass integrated validation. | Must |
| FR-24 | Enforce human approval gates | Consequential actions cannot proceed without explicit applicable authorization; stale or mismatched approval blocks the effect. | Must |
| FR-25 | Maintain workflow lifecycle state | Kandev exposes task progress, failures, cancellation, pauses and completion. Recovery preserves the recorded workflow and its last verified state. | Must |

## Agent execution

**Primary components:** Kandev, Antigravity.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-26 | Invoke Antigravity as the engineering worker | An authorized Kandev task launches the pinned, eligible Antigravity runtime and receives execution status. | Must |
| FR-27 | Perform engineering operations in restricted workspaces | An authorized fixture task supports analysis, implementation, debugging and checks in its restricted workspace. A benign out-of-scope operation is denied and recorded. | Must |
| FR-28 | Retain execution artifacts | Record redacted commands, exit states, changed files, candidate revisions and available runtime information for successful and failed attempts. | Must |

## Hybrid model infrastructure

**Primary components:** Hermes, OpenRouter, local inference runtime.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-29 | Support cloud inference | Hermes completes an authorized inference request through OpenRouter and records the route and actual model when observable. | Must |
| FR-30 | Support local inference | Hermes completes a permitted request through the configured local model and records the route and actual model when observable. A local-only request stays local when that model is unavailable and reports the blocker. | Must |
| FR-31 | Support manual model selection | The user can select an eligible provider and model. The execution record identifies the actual route, or reports the blocker if the authorized selection is unavailable. | Must |
| FR-32 | Support rule-based automatic model selection | Configured eligibility, resource and availability rules determine selection, with the rationale and actual model recorded. | Should |

## Validation and recovery

**Primary components:** Senet-owned independent verification layer, Kandev, Senet Core.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-33 | Validate task and integrated engineering outcomes independently | Run applicable acceptance checks, tests and static analysis independently against the exact task outputs and the exact integrated candidate. With a fixture in which individually successful tasks are incompatible when combined, detect the failure and block acceptance. Record outcomes and unresolved checks. | Must |
| FR-34 | Compare baseline and candidate and detect regressions | Evaluate the approved baseline (A) and exact integrated candidate (B) using matched fixtures, environment and predeclared criteria, including intended behavior, prior requirements, known baseline failures, regressions, security and applicable quality/resource constraints. Record differences, expected changes and unresolved checks; an unresolved mandatory check or unexplained regression blocks acceptance. | Must |
| FR-35 | Execute bounded recovery | Retry permitted failures within configured limits. Record the trigger and decision for each retry, stop or escalation. Escalate material plan changes and unresolved failures. | Must |
| FR-36 | Recover interrupted engineering state | After a process restart and an applicable authorized infrastructure redeployment, verify authorized Hermes memory and Kandev workflow state under their respective owners. Resume or escalate from a verified checkpoint without duplicating tasks, publication or deployment. | Must |

## Version control and documentation

**Primary components:** Git, GitHub, Senet Core, Kandev, Antigravity.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-37 | Manage isolated engineering workspaces and controlled write ownership | Acquire exclusive Senet-managed ownership of the affected workspace and branch before execution; deny human staging, commit and merge through Senet while active, but permit reads, progress, pause and cancellation. Verify that external changes are detected without overwriting user changes and block affected effects until reconciliation. Release ownership only after verified completion or safe cancellation/recovery handoff, including restart recovery without conflicting owners. | Must |
| FR-38 | Support local engineering delivery | Produce a reviewable local diff or commit without requiring remote publication. | Must |
| FR-39 | Publish authorized GitHub pull requests | Verify human approval, repository, source and target branches, and exact validated revision before publishing. Read back a successfully published PR and confirm the repository, branches and head revision match, then report the result and PR link to Hermes. | Must |
| FR-40 | Synchronize technical documentation | Relevant architecture, requirements and implementation documentation reflect verified changes and are version-controlled. | Must |

## Deployment

**Primary components:** Coolify.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-41 | Deploy eligible applications to staging | An eligible staging deployment uses the immutable artifact approved for the target environment. If local-only data would leave the authorized boundary, verify separate transfer approval before deployment. | Must |
| FR-42 | Verify deployment outcomes | Confirm deployed artifact identity, service health and applicable smoke tests; report the result to Hermes. | Must |
| FR-43 | Support controlled rollback | Restore a previously approved healthy artifact and verify recovery, including applicable persistent-state requirements. | Must |

## Observability, resource control and evidence

**Primary components:** SigNoz, Coolify, OpenTelemetry, Senet Core.

| ID | Functional requirement | Proposed acceptance condition | Priority |
| --- | --- | --- | --- |
| FR-44 | Collect operational telemetry | An authorized reviewer can retrieve available redacted logs, metrics and traces by workflow correlation ID. Report gaps in expected observations. | Must |
| FR-45 | Record model and execution consumption | For each run, record observable actual model identity, costs, tokens, elapsed time, local compute, auxiliary calls, coordination and state-update overhead, and failed attempts. Mark unavailable values as unknown. | Must |
| FR-46 | Enforce configured execution budgets | Tasks respect configured limits on spending, duration, retries and concurrency, or terminate/escalate when limits are reached. | Must |
| FR-47 | Preserve engineering and evaluation evidence | An authorized reviewer can trace requirements to tasks, prerequisite and integrated artifacts, source snapshots, graph facts, ownership and reconciliation events, approvals, individual/integrated checks and baseline/candidate comparison results. Reconstruct the starting revision, configuration and outcomes from redacted records. | Must |

## Cross-cutting interpretation

- FR-24 requires explicit human authorization for consequential effects. Obtain fresh validation and approval as applicable after material revision or scope changes.
- FR-29–FR-32 concern Hermes. Antigravity keeps its supported native authentication and model access. Manual selection and both inference paths are mandatory. Rule-based selection is optional within V0.1. Advanced adaptive allocation remains deferred.
- FR-38 supports repositories without a remote. FR-39 applies to authorized GitHub publication. Merging and release each require separate human decisions. FR-41–FR-43 apply to supported deployment configurations with separate approval for deployment and for any transfer of local-only code.
- FR-12–FR-17 and FR-37 distinguish actual source snapshots from commit IDs. The Senet-managed lock controls actions through Senet; it cannot guarantee exclusion of external local Git/filesystem changes. Check external changes and ownership at execution checkpoints and before consequential effects, preserving both user and agent work. Stale ownership after interruption requires verified recovery or escalation before another writer starts.
- FR-22–FR-23 and FR-33–FR-36 require validated prerequisite outputs, integration, independently verified exact task and combined candidate outputs, and preservation of previously applicable requirements. Block acceptance, publication and deployment when mandatory evidence, ownership or authorization is missing.
- FR-34 baseline-versus-candidate comparison is mandatory offline comparative/differential validation, not a claim of randomized live A/B testing. Use equivalent fixtures, configuration and criteria; distinguish intended changes and pre-existing failures from new regressions. Competing independent implementations using Antigravity are optional and budget-gated, not a separate mandatory requirement. Do not infer correctness from comparative scores or an LLM judgment alone.
- FR-44–FR-47 require redacted evidence that excludes secrets and private transcripts. SigNoz and Coolify provide monitoring. Senet owns domain-specific instrumentation and authoritative evidence. Mark unavailable usage or telemetry as unknown.
- Validate graph coverage with fixtures for supported languages and frameworks. Check provenance, revision freshness and labels for inferred or uncertain relationships.

## Research traceability

The mapping identifies product capabilities that could supply evidence for individual [research requirements](research-requirements.md). The [research traceability matrix](../07-evaluation/research-methodology.md#research-traceability) remains the authority for linking RR1–RR8, RQ1–RQ4 and C1–C4 to controlled evaluations under Hypothesis B.

| Research requirement | Supporting functional requirements | Evidence direction |
| --- | --- | --- |
| RR1 | FR-12–FR-17, FR-47 | Revision-aware retrieval and evidence of reuse, refresh and invalidation |
| RR2 | FR-20–FR-23 | Dependency-aware planning |
| RR3 | FR-29–FR-32, FR-45–FR-46 | Hermes model eligibility, selection and resource evidence. Project-aware agent-model allocation remains a research question. |
| RR4 | FR-12, FR-16–FR-17, FR-35 | Change awareness and recovery evidence. Selective replanning and retention of unaffected tasks remain research work. |
| RR5 | FR-28, FR-44–FR-47 | Outcome and achieved resource accounting, including unsuccessful work and overhead |
| RR6 | FR-33–FR-36, FR-47 | Independent checks and traceable follow-up decisions |
| RR7 | FR-13–FR-14, FR-18, FR-20, FR-33–FR-34, FR-47 | Requirement-to-task, artifact and verification traceability |
| RR8 | FR-25, FR-28, FR-36, FR-47 | Reproducibility and continuity |

## Milestone allocation

| Milestone | Primary functional requirements |
| --- | --- |
| V0.1.1 Integration foundation | FR-01–FR-04, FR-26–FR-29 |
| V0.1.2 Project management | FR-05–FR-08, FR-37–FR-39 |
| V0.1.3 Knowledge graph | FR-09–FR-11, FR-13–FR-15 |
| V0.1.4 Knowledge-assisted orchestration | FR-18–FR-25, FR-33–FR-35 |
| V0.1.5 Revision reconciliation | FR-12, FR-16–FR-17, FR-40 |
| V0.1.6 Hybrid inference and infrastructure | FR-30–FR-32, FR-36, FR-41–FR-46 |
| V0.1.7 Integrated validation | FR-47 and end-to-end verification of all applicable mandatory requirements |

Each FR is assigned to one work package for primary delivery. Earlier milestones use the applicable subset of controls and prerequisites, including FR-12, FR-24, FR-33–FR-34, FR-37 and FR-46 from the first executable task; multi-task integration applies when multiple task outputs exist. Detailed planning will establish delivery dependencies.

## Validation handoff

The [initial integration validation plan](../06-implementation/prototype-validation-plan.md) retains TC-01–TC-12. All 12 runtime tests remain NOT RUN. Later requirements stages will define additional coverage for local-only Git, multiple projects, graph completeness and provenance, incremental consistency against a rebuild at the same source snapshot, same-HEAD human edits, managed lock denial and external bypass detection, ownership recovery, dependency scheduling and incompatible parallel outputs, baseline/candidate comparison including intentional regressions and local inference. Non-functional, security, integration and evaluation requirements and a complete FR-to-test acceptance ledger will follow. Numeric targets remain subject to pilot measurements and review.

[Prototype scope](prototype-scope.md) · [Requirements](README.md)
