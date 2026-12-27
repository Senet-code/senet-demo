---
title: V0.1 Non-Functional Requirements
---

# V0.1 Non-Functional Requirements

**Proposed for repository review · Iteration 4.1.4.** This document establishes 39 quality requirements for the [V0.1 prototype scope](prototype-scope.md) and [47 functional requirements](functional-requirements.md) merged in PR E. It defines required behavior, measurement, verification, and evidence; it does not report implementation, measured results, formal standards compliance, or runtime compatibility.

The scope remains one authorized user, multiple isolated existing repositories (GitHub or local Git), bounded parallel tasks, Hermes-first interaction, Kandev orchestration, Antigravity as the sole initial implementation backend, Senet-owned project intelligence and independent verification, OpenRouter and eligible local inference for Hermes, SigNoz/OpenTelemetry operational telemetry, and Coolify self-hosted staging. No multi-user production SLA, greenfield workflow, or autonomous production release is introduced.

## Quality policy

- **Mandatory gates first.** Authorization, source/state integrity, applicable correctness and independent validation, preservation of previously applicable requirements, and required evidence are non-negotiable. A failed, skipped, stale or unknown mandatory gate blocks the relevant effect; no weighted score or lower cost can overturn it.
- **Bounded balanced optimization.** Among authorized feasible candidates, balance correctness/quality above mandatory gates, latency, financial cost, tokens and local computing resources. No fixed objective weights are established before pilot review. Treat local compute as consumption even without external billing.
- **Graceful degradation.** Isolate failures to affected capabilities; continue independent authorized work only while necessary evidence and controls remain available. User disconnection allows existing authorized work only until the next approval gate, budget limit or safe checkpoint. Reconcile on reconnect; never interpret disconnection as approval.
- **Hierarchical resource control.** Apply system, project, workflow and task limits and the effective remaining restrictions of all ancestors. Adaptive hardware allocation operates inside those limits, with reserved headroom for control and recovery. Reserve allowance before dispatch; do not start calls whose credible bounded exposure cannot be authorized. External provider receipts may arrive late: do not claim perfect external cost enforcement or treat unknown usage as zero.
- **Independent validation.** Check each task, integrate compatible task outputs, independently validate the exact integrated candidate, and compare approved baseline A against candidate B under matched conditions. Additional independent candidate generation is optional, budget-gated and uses the eligible Antigravity backend. No live randomized A/B testing is required.
- **Maintainability and recovery.** Pin component versions, independently validate upgrades before adoption, enforce repository-specific conventions and approved change scope, back up durable owner-specific state and prove restoration. Establish recovery objectives from pilots rather than making unsupported availability promises.

## Interpretation and acceptance

**Must** is mandatory for the applicable included V0.1 capability. **Should** is desired and deferrable with documented review. There are 38 Must and one Should requirements; extra portable export/import is the Should item, while backup/restore remains mandatory. Optional FR-32 or optional competing candidates do not become mandatory through NFR mapping.

Use three acceptance kinds: (1) invariant checks (e.g., zero unauthorized effects or duplicate consequential operations in defined negative fixtures); (2) mandatory measurement and reporting requirements; and (3) approved profile-dependent numerical targets. Zero observed violations is fixture-level evidence, not a claim of absolute real-world safety. For profile-dependent targets, establish the test envelope and conservative safety/budget ceilings **before** each pilot; the pilot informs proposed targets. Approve and freeze the thresholds and comparison procedure before release validation, and test against them using separate or explicitly held-out fixtures where feasible. Missing mandatory targets, measurements or supporting evidence leave the applicable release gate incomplete. An unresolved threshold does not authorize unlimited work.

Component owners listed below are logical responsibilities, not a decision that a particular upstream release already provides the capability. Detailed interfaces, security/credential mechanisms, storage, supported languages, versions, capacity and hardware values remain subject to later design and compatibility tests.

## Reliability

**Primary owners:** Senet Core, Kandev, independent verification layer.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-REL-01 | Mandatory correctness gates | Acceptance requires all applicable mandatory checks and authorization to pass for the exact integrated candidate. No score, timeout or optimization can override this gate. | Inject failing, skipped, stale and unknown checks and mismatched approvals; zero accepted, published or released candidates with unresolved mandatory gates in the fixture. | FR-24, FR-33, FR-34, FR-39, FR-41 | Must |
| NFR-REL-02 | Fault isolation | A failure is contained to affected tasks, project contexts or services; dependent operations block and independent authorized work may proceed. | Inject provider, worker and service faults in one workflow while another eligible operation runs; no cross-project mutation or false success; report affected and unaffected operations. | FR-05, FR-07, FR-22, FR-23, FR-25, FR-27 | Must |
| NFR-REL-03 | Graceful degradation | An unavailable component reduces only the capabilities that cannot be safely verified. Use alternatives only within explicit model/data/budget eligibility; no silent provider fallback, expanded permission or missing evidence bypass. | For each outage in the degradation matrix, verify the expected state, explicit reason, authorized continuity or block, and zero unauthorized effects. | FR-04, FR-24, FR-25, FR-29, FR-30, FR-31, FR-32, FR-44, FR-47 | Must |
| NFR-REL-04 | Bounded failure recovery | Retries and escalation respect approved scope, remaining time, cost and attempt limits. User disconnection does not implicitly cancel or grant approval; run only until the next approval gate, budget limit or safe checkpoint, whichever comes first. | Inject transient and permanent errors and disconnect Hermes user session; verify bounded attempts, persisted outcomes and no work past the permitted boundary or duplicate consequential effect. | FR-24, FR-25, FR-35, FR-36, FR-46 | Must |

## Performance efficiency

**Primary owners:** Hermes, Kandev, Senet Core, Antigravity.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-PER-01 | Conversational responsiveness | Measure time to user acknowledgement and meaningful Hermes response separately, including status and decision prompts. | Measure distributions on declared local and cloud scenarios; meet approved profile targets once derived from pilot; report timeouts and availability separately. | FR-01, FR-02, FR-04, FR-29, FR-30, FR-31 | Must |
| NFR-PER-02 | Engineering execution latency | Measure planning, queueing, implementation, verification, human-wait and end-to-end elapsed times separately per task and workflow. | Run declared fixtures and compare to approved profile targets; retain unsuccessful assigned-task durations and report human/provider wait separately. | FR-18, FR-19, FR-20, FR-22, FR-25, FR-26, FR-33, FR-34, FR-35, FR-45 | Must |
| NFR-PER-03 | Orchestration overhead | Measure coordination and state-management time/resources separately from worker execution and dependency waits. | Collect measured orchestration overhead and critical-path timing for serial and parallel fixtures; meet approved overhead targets without dropping required controls. | FR-20, FR-21, FR-22, FR-23, FR-25, FR-45 | Must |
| NFR-PER-04 | Graph indexing and retrieval performance | Measure initial indexing, incremental refresh, clean rebuild and retrieval latency and resource consumption by supported repository profile. | Compare like-for-like source snapshots, report cold/warm measurements, and meet approved profile targets without stale or incomplete facts being accepted as authoritative. | FR-09, FR-10, FR-11, FR-13, FR-15, FR-16, FR-17 | Must |

## Resource efficiency

**Primary owners:** Senet Core, Kandev, Hermes, worker runtimes.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-RES-01 | Token and cost efficiency | Record actual observable usage, costs and local compute for accepted and unsuccessful tasks including retries, verification, indexing and coordination. Compare cost per verified successful assigned task, not cost of successful attempts alone. | Reconcile available receipts and runtime measurements; report unknowns and denominators, including zero successes. Meet approved budget and pilot efficiency targets without compromising correctness. | FR-28, FR-29, FR-30, FR-31, FR-32, FR-44, FR-45, FR-46, FR-47 | Must |
| NFR-RES-02 | Adaptive hardware utilization | Adapt admitted concurrency and local inference/execution load to available CPU, RAM, disk and GPU/VRAM when present; preserve reserved service headroom and approved hard limits. | Run contention and constrained-hardware fixtures; measure idle/peak resources and admission decisions, reduce/queue or stop load safely when capacity is insufficient; no approved ceiling bypass. | FR-23, FR-26, FR-27, FR-30, FR-44, FR-46 | Must |
| NFR-RES-03 | Hierarchical resource ceilings | Apply system, project, workflow and task spending, duration, retry and concurrency limits, plus applicable hardware limits. Child allocations cannot exceed any effective ancestor's remaining authorized capacity. Account for concurrent reservations and in-flight usage; deny new work if required remaining allowance cannot be verified. | Exercise concurrent reservations, exhausted ancestor/child ceilings and unavailable metering. No new unauthorized admission or reservation oversubscription; stop/escalate on limit or unknown hard-limit exposure, report late provider receipts and overshoot rather than claiming exact external billing control. | FR-23, FR-24, FR-35, FR-45, FR-46 | Must |
| NFR-RES-04 | Comparative validation efficiency | Mandatory baseline/candidate checks receive sufficient reserved resources. Optional competing implementations may run only within explicit remaining budgets, using the eligible Antigravity backend; a budget failure blocks acceptance rather than skipping required checks. | Exercise mandatory comparison, optional candidates under an authorized cap and exhausted-cap cases; record costs of both baseline and candidate and unsuccessful attempts; verify no required check omitted to save resources. | FR-26, FR-33, FR-34, FR-35, FR-45, FR-46, FR-47 | Must |

## Data integrity

**Primary owners:** Senet Core, Kandev, Git, independent verification layer.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-INT-01 | Repository snapshot consistency | Treat committed, staged, human working and agent working states as distinct identifiable snapshots. Bind task inputs, graph context, artifacts and approvals to the applicable state; recheck before consequential effects. | Stage and edit files without changing HEAD, change target revision during execution and try stale approval; zero accepted stale/mismatched effects; preserve user and agent changes and reconcile or block. | FR-12, FR-14, FR-15, FR-24, FR-37, FR-38, FR-39, FR-47 | Must |
| NFR-INT-02 | Knowledge graph consistency | Record provenance and snapshot identity of facts; uncertainty and unsupported relationships are explicit. Supported derived facts from an incremental update agree with a clean rebuild on the same authorized snapshot or affected work is blocked. | Use known additions, removals, dependency edits, reverts and same-HEAD changes; compare supported fact sets and provenance, identify unresolved discrepancies and block dependent work. | FR-09, FR-10, FR-11, FR-12, FR-13, FR-14, FR-15, FR-16, FR-17, FR-47 | Must |
| NFR-INT-03 | Workflow and artifact consistency | Maintain authoritative task, dependency, lifecycle, approval and artifact identities under their respective owners; integrated candidates consume identified validated prerequisite outputs. Reconcile uncertain external effects before retry. | Inject incompatible parallel outputs, stale task result, missing response and invalid prerequisite; no silent overwrite, duplicate effect, false completion or acceptance of incompatible candidate. | FR-20, FR-21, FR-22, FR-23, FR-24, FR-25, FR-28, FR-33, FR-36, FR-39, FR-41, FR-47 | Must |
| NFR-INT-04 | Workspace ownership and isolation | Enforce exclusive Senet-managed write ownership at the affected workspace/branch; deny human staging, commit and merge through Senet during active ownership while preserving authorized read/pause/cancel. External Git/filesystem writes are detectable at checkpoints, not guaranteed preventable; block affected effects and reconcile safely. | Exercise competing owners, same-HEAD external staging and edits, cancellation and restart; zero accepted conflicting owners or unauthorized Senet writes; preserve both parties' changes and permit safe recovery handoff. | FR-07, FR-12, FR-23, FR-25, FR-27, FR-36, FR-37 | Must |

## Recoverability

**Primary owners:** Hermes, Kandev, Senet Core, Coolify, verification layer.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-REC-01 | Durable critical checkpoints | Persist acknowledged critical state and references under the authoritative owner before consequential effects: approved scope, snapshot, workflow/task identity, pending gates, ownership, usage reservations, validation and effect intent/outcomes. Persist only authorized memory and evidence. | Restart affected processes and perform approved service replacement; recover last verified critical checkpoint and pending gates or block with explicit loss/unknown state; no silent loss of acknowledged critical state in fixture. | FR-03, FR-08, FR-24, FR-25, FR-28, FR-36, FR-37, FR-45, FR-46, FR-47 | Must |
| NFR-REC-02 | Safe workflow resumption | Resume from a verified checkpoint where supported; otherwise safely restart permitted bounded work or escalate. Reconcile worker activity, locks, budget reservations, current snapshots and external effects before any retry. Never recreate approval implicitly. | Interrupt execution and external task/PR/release calls; verify all effects by authoritative read-back, no duplicates, stale gates blocked; measure recovery time and lost progress against approved profile objectives. | FR-12, FR-24, FR-25, FR-35, FR-36, FR-37, FR-39, FR-41, FR-47 | Must |
| NFR-REC-03 | Backup and restoration | Back up authorized durable Hermes memory, Kandev state, Senet graph/evidence and configuration under owner-specific procedures. Protect backups, preserve isolation and enforce deletion/correction retention semantics after restoration. Do not treat Git alone as a complete backup. | Restore disposable data to isolated environment; verify identity, integrity, usable references, applicable corrections/deletions, no cross-context access or external effects; record recovery point/time and compare to approved RPO/RTO after pilot. | FR-03, FR-07, FR-08, FR-14, FR-25, FR-36, FR-47 | Must |
| NFR-REC-04 | Deployment rollback | A failed release can restore the previously approved healthy immutable artifact and recover compatible persistent state or follow an approved safe recovery procedure; rollback cannot bypass new authorization or claim success from process health alone. | Inject staging failure, verify artifact identity, state, prior behavior and smoke tests after recovery; report rollback duration, loss and blockers against approved profile objectives. | FR-24, FR-36, FR-41, FR-42, FR-43, FR-47 | Must |

## Scalability and capacity

**Primary owners:** Senet Core, Kandev, local and staging infrastructure.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-SCA-01 | Multi-project capacity | Support one authorized user switching among isolated registered projects while preserving per-project state, configuration and budgets; enterprise multi-user or cross-project orchestration is outside V0.1. | Run an approved multi-project workload; measure registered/active counts, state growth and resource use; enforce isolation and published pilot capacity. | FR-05, FR-06, FR-07, FR-08, FR-23, FR-46 | Must |
| NFR-SCA-02 | Bounded parallel execution | Admit concurrent independent tasks within verified workspace ownership and hierarchical capacity limits, respecting dependencies and fair bounded queues rather than unbounded worker creation. | Exercise serial/dependent and independent parallel workloads including overload; measure queue time, actual concurrency and completion outcomes; no invalid dependency start or unauthorized oversubscription. | FR-21, FR-22, FR-23, FR-25, FR-37, FR-46 | Must |
| NFR-SCA-03 | Repository capacity limits | Measure supported repository profiles by files, size, languages/frameworks and graph size; identify unsupported or over-capacity work explicitly before unsafe resource use. | Run declared size/complexity profiles, indexing and updates; record limits, latency, resource peaks and coverage; above supported limits block or offer a clearly bounded supported scope with approval. | FR-06, FR-09, FR-10, FR-11, FR-13, FR-15, FR-16, FR-17, FR-46 | Must |

## Maintainability and code quality

**Primary owners:** Senet Core, independent verification layer, component owners.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-MNT-01 | Modularity and repository-specific code quality | Senet maintains documented component responsibilities and separable interfaces. Generated changes conform to approved repository-specific conventions, architecture and acceptance criteria; unrelated refactoring requires explicit scope approval. | Review interfaces and dependency boundaries; use fixtures with project conventions and unrelated change; verify applicable checks pass and unapproved unrelated changes block acceptance. | FR-08, FR-10, FR-11, FR-18, FR-19, FR-20, FR-24, FR-27, FR-33, FR-34, FR-40 | Must |
| NFR-MNT-02 | Testability | Provide repeatable unit, integration, failure and end-to-end fixtures for critical controls; checks must be independently executable against identified inputs/candidates, with negative cases and outcomes recorded. | Demonstrate known-good and deliberately failing fixtures, including incompatible task outputs; no failed/skipped/unknown mandatory check counted as positive evidence. | FR-21, FR-22, FR-27, FR-33, FR-34, FR-35, FR-47 | Must |
| NFR-MNT-03 | Controlled dependency upgrades | Pin eligible versions and configurations, document compatibility and independently verify changed dependencies before adoption in the supported profile. Preserve rollback/recovery paths; no implicit unreviewed upgrade of a pinned integration. | Record pins and change impact, rerun affected compatibility and acceptance fixtures, retain reviewed decision and restoration procedure; block adoption if required evidence is missing. | FR-08, FR-24, FR-26, FR-29, FR-30, FR-36, FR-40, FR-41, FR-43 | Must |

## Interoperability

**Primary owners:** Hermes, Kandev, Senet Core, Antigravity, integration owners.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-IOP-01 | Versioned integration contracts | Document and identify interface versions, request/response schemas, ownership, authorization, error/timeout semantics, and compatibility constraints for component boundaries; reject incompatible or unauthorized requests explicitly. | Verify contract fixtures with matching and incompatible schemas/versions and missing or invalid scope; record precise rejection, no unauthorized effects or false successful response. | FR-04, FR-08, FR-24, FR-25, FR-26, FR-29, FR-30, FR-39, FR-41, FR-44, FR-47 | Must |
| NFR-IOP-02 | Compatible component communication | Exchange only permitted inputs/outputs and stable correlation, project, task, source snapshot and artifact identities across eligible integrations. Antigravity retains native supported authentication/model access; do not assume interchangeable providers or unavailable fields. | Execute eligible integration fixtures, validate identities and authoritative read-back, report missing signals or capabilities as unknown/blocked; preserve local-only boundaries. | FR-04, FR-06, FR-07, FR-25, FR-26, FR-28, FR-29, FR-30, FR-31, FR-39, FR-41, FR-44, FR-47 | Must |

## Usability and interaction

**Primary owners:** Hermes, Kandev, Senet Core.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-USA-01 | Transparent engineering progress | Expose truthful, project-scoped progress, task status, dependencies, ownership, pending decisions and observed resource use through Hermes, with last-known state and gaps clearly labeled. | Compare status messages against authoritative state during running, blocked, failure and completion scenarios; no invented progress or success; measure update delay against approved profile. | FR-01, FR-04, FR-05, FR-22, FR-25, FR-37, FR-44, FR-45 | Must |
| NFR-USA-02 | Understandable human decisions | Approval prompts identify action, project, scope, relevant revision/artifact, consequences and alternatives; users can approve, decline, pause or cancel where applicable without implicit authorization. | Exercise valid, stale, mismatched and declined decisions with representative developer-first users; verify decision outcome, zero unauthorized effects and record comprehension/task completion feedback. | FR-02, FR-04, FR-18, FR-19, FR-24, FR-25, FR-31, FR-37, FR-39, FR-41 | Must |
| NFR-USA-03 | Actionable failure communication | Communicate blocked/failed/unknown states, reason, affected work, permitted next steps and evidence references without exposing secrets or fabricating outcomes. | Sample relevant failure scenarios; reviewer can locate cause/status and available recovery choices from redacted record; track observed clarification and recovery needs. | FR-04, FR-17, FR-25, FR-35, FR-36, FR-42, FR-43, FR-47 | Must |

## Observability

**Primary owners:** SigNoz, Coolify, OpenTelemetry, Senet Core.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-OBS-01 | End-to-end telemetry correlation | Correlate permitted logs, metrics and traces with project/workflow/task identifiers and relevant revisions, without secrets or private transcripts; report unavailable observations. Operational telemetry is not authoritative engineering evidence. | Query expected events across an eligible workflow; verify correlated event coverage and redaction using synthetic markers, report gaps and approved retention policy. | FR-04, FR-25, FR-28, FR-44, FR-45, FR-47 | Must |
| NFR-OBS-02 | Failure visibility and monitoring outages | Detect and expose component failures, blocked gates, budget exhaustion, monitoring gaps and reconciliation needs. If SigNoz is unavailable, continue only while authoritative evidence, required controls and safe buffering/storage capacity remain available; otherwise pause affected work safely. | Interrupt telemetry export and a monitored component; verify visible missing signals, preserved authoritative evidence, safe continuation or block, and recovery reconciliation; measure detection delay against approved profile. | FR-04, FR-24, FR-25, FR-35, FR-36, FR-44, FR-46, FR-47 | Must |
| NFR-OBS-03 | Bounded monitoring overhead | Measure CPU, RAM, disk growth, network and processing overhead of instrumentation, export and retention; apply approved limits without discarding required authoritative evidence. | Compare instrumented and controlled measurement baselines, include telemetry outages and storage pressure; enforce approved limits and report dropped optional signals, never count missing required evidence as a pass. | FR-44, FR-45, FR-46, FR-47 | Must |

## Reproducibility and evaluability

**Primary owners:** Senet Core, independent verification layer, evaluation owners.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-REP-01 | Traceable engineering evidence | Maintain redacted links from approved requirements to tasks, source snapshots, graph evidence, prerequisite outputs, integrated artifacts, checks, approvals, resource records and outcomes, including unsuccessful attempts. | Reviewer reconstructs a fixture from retained identifiers and records; report orphaned links, missing observations and unresolved evidence, block mandatory acceptance when it cannot be established. | FR-12, FR-14, FR-18, FR-20, FR-22, FR-28, FR-33, FR-34, FR-36, FR-39, FR-40, FR-45, FR-47 | Must |
| NFR-REP-02 | Controlled comparative evaluation | Compare exact baseline and integrated candidate under matched environments, fixtures and predeclared criteria; distinguish intended changes, known baseline failures and regressions. Optional competing implementations are budget-gated; offline comparison is not randomized live A/B testing or proof of research hypotheses. | Execute a known improvement and incompatible/regressive fixture; record baseline/candidate check outcomes, conditions and usage; missing mandatory evidence blocks acceptance, no empirical superiority claim without the separate research protocol. | FR-33, FR-34, FR-35, FR-45, FR-46, FR-47 | Must |
| NFR-REP-03 | Reproducible environment configuration | Record eligible tool/model identity where observable, pinned components, fixture and starting snapshot, environment, controls, relevant graph evidence and measurement configuration. Record unknowns and nondeterminism; repeatable setup does not guarantee identical stochastic outputs. | Recreate an authorized fixture from redacted records and repeat checks; report configuration differences, missing metadata, run-to-run variability and limits on reproducibility. | FR-08, FR-14, FR-26, FR-28, FR-29, FR-30, FR-31, FR-32, FR-33, FR-34, FR-45, FR-47 | Must |

## Portability and deployability

**Primary owners:** Senet Core, component owners, Coolify.

| ID | Non-functional requirement | Quality requirement | Proposed verification and acceptance | Related FRs | Priority |
| --- | --- | --- | --- | --- | --- |
| NFR-POR-01 | Local and self-hosted operation | Document and exercise supported local development and self-hosted staging profiles with pinned components, prerequisites, persistent state and configuration. Respect local-only inference/repository boundaries; no claim of support for arbitrary OS, hardware or deployment shapes. | Install or reproduce each approved profile, verify applicable smoke, local-only and recovery checks; identify unsupported environments as blocked rather than successful. | FR-06, FR-08, FR-26, FR-29, FR-30, FR-38, FR-41, FR-42, FR-43, FR-47 | Must |
| NFR-POR-02 | Data and configuration portability | Prefer documented, versioned, machine-readable export/import of authorized project configuration and Senet-owned facts/evidence using supported mechanisms. Keep secrets and unauthorized personal data out of exports; this optional capability does not replace mandatory owner-specific backup/restoration. | On disposable projects, export and import eligible redacted records and compare project, snapshot and evidence identities and limitations; report unsupported migrations without cross-context access. | FR-03, FR-07, FR-08, FR-14, FR-38, FR-40, FR-47 | Should |

## Graceful degradation matrix

| Unavailable boundary | Permitted behavior | Blocking condition |
| --- | --- | --- |
| Hermes user channel/session | Authorized work may progress to its next approval gate, budget limit or safe checkpoint; report authoritative state on reconnect. | No new approval or scope expansion without authorized user interaction. If required controls or state are unavailable, pause affected work. |
| Kandev | Preserve known task state, stop affected dispatch and reconcile running workers on recovery. | No new orchestration with unavailable authoritative task/ownership state. |
| Antigravity | Mark failure or unknown state; reconcile and retry only within authorized limits. | No unapproved alternative coding backend, false completion or acceptance without evidence. |
| OpenRouter or local inference | Use only an already eligible and authorized route under model, data and budget policies; otherwise report blocker. | No implicit fallback from a local-only or explicitly selected route; no new unauthorized transfer. |
| Project graph | Retrieve only valid supported facts; refresh/rebuild or escalate. | Block work requiring stale, inconsistent or unverified context. |
| Independent verification | Preserve candidate and diagnostics, resume the mandatory checks when available. | No acceptance, publication or deployment without required independent evidence. |
| SigNoz/telemetry transport | Expose outage, preserve authoritative records, continue only with mandatory controls/evidence and safe resource capacity. | Pause affected work when required evidence is missing or cannot be safely retained; never report missing telemetry as observed. |
| GitHub | Continue separately authorized local work if needed prerequisites are valid. | Block remote publication or any effect requiring unavailable remote identity/state. |
| Coolify | Continue authorized engineering where independent of release. | Block affected release, rollback or deployment-success claims without verified infrastructure state. |

These are required behaviors to test, not established guarantees. Operational telemetry does not replace authoritative state/evidence. Detailed retention, secret handling, prompt-injection controls and network/executor security are part of the forthcoming security requirements; existing authorization/isolation constraints are mandatory now.

## Measurement protocol and target register

A **service-level indicator (SLI)** is a defined measurement; a **service-level objective (SLO)** is an approved target for that measurement over a specified profile/window. Use SLI/SLO terminology where meaningful for active pilot sessions and supported local/staging deployments, not as a production SLA.

- Record fixture ID, source snapshot/revision, relevant workload size, declared environment and hardware (CPU, RAM, disk, GPU/VRAM if present), OS/runtime and component pins, model configuration/actual identity when observable, limits, instrumentation and cache state. Compare local/cloud or baseline/candidate runs under stated matched constraints; separately report observed provider variability and missing fields.
- Report assigned tasks, verified successes, failed/blocked/cancelled and inconclusive outcomes, attempts, timeouts, human waits and resource totals. Cost per verified success = total observed assigned-task cost (including unsuccessful attempts) divided by verified successes; also report unknown cost separately and undefined ratios when there are zero successes. Use equivalent denominators for token and resource efficiency; do not combine incommensurate quantities without declared normalization.
- Measure wall-clock elapsed time and attributable stage durations (queue, planning, implementation, integration, verification, graph work, external/human wait). Parallel stages may overlap; do not sum them to infer wall time. Report sample counts and distribution summaries (e.g., median and p95 where sample size supports interpretation), ranges and variability; avoid unsupported tail assertions.
- For code behavior, run baseline and candidate checks in matched approved environments using predeclared criteria. Record expected changes and baseline failures. For graph correctness, test source-supported facts, provenance and completeness within the chosen language/framework scope, compare incremental facts to a clean rebuild, and separately label inferred/uncertain claims. Controlled research comparisons remain governed by the research methodology.
- Monitor idle/peak and time-integrated compute where observable, token/cost receipts, queue/throughput, disk/telemetry growth, coordination and verification overhead. Mark unavailable values unknown, not zero. Record measurement overhead, file/graph size, run conditions, failure status and applicable stopping rules.
- Before pilot execution, define planned workload, resource ceilings, sample plan, data permissions, stopping rules and decision owner. At pilot exit, record measured baseline, proposed target, rationale and approved test envelope. Thresholds must be approved before final acceptance; preserve previous targets and justification for later changes.

| Target family | Measures and units | Profile or acceptance qualification | Status |
| --- | --- | --- | --- |
| Response and execution | acknowledgement, meaningful response, per-stage and end-to-end elapsed seconds; task outcomes and throughput | percentiles/summary, local/cloud and workload profiles, queue/human waits separately | Pilot-derived; NFR-PER-01–04 |
| Resource and cost | tokens, provider cost/currency, CPU/GPU time where observable, memory/disk peaks, overhead, concurrency | budget ceilings pre-authorized; efficiency per verified success; actual or unknown usage | Configurable pre-pilot ceilings; efficiency targets pilot-derived; NFR-RES-01–04 |
| Graph capacity and freshness | files/bytes/symbols/facts, supported coverage, indexing/retrieval/refresh seconds, stale or mismatched accepted facts | supported source snapshots and language/framework profiles; unresolved mismatch blocks relevant work | Invariant + pilot-derived profile; NFR-INT-01–02, NFR-SCA-03 |
| State and recovery | detection/reconciliation time, checkpoint age/loss, recovery time objective (RTO), recovery point objective (RPO), duplicate effects, restoration success | per owner and local/staging scenario; no accepted duplicate consequential effects in fixtures; RPO/RTO chosen after measured recovery | Invariant + pilot-derived; NFR-REC-01–04 |
| Load and capacity | registered/active projects, queued/running tasks, throughput, peak utilization, rejected/admitted work | one user; bounded concurrency and declared repositories; respect effective ceilings | Pilot-derived limits; NFR-SCA-01–03 |
| Observability | expected/observed signal coverage, detection and update delay, export drops, retention duration, overhead | report gaps, keep authoritative evidence available, approved redaction and storage policy | Invariant + pilot-derived; NFR-OBS-01–03 |
| Usability | task/decision comprehension, completion and observed error/recovery events; status freshness/time | developer-first representative scenarios, not a population claim | Pilot-derived; NFR-USA-01–03 |
| Comparative quality and reproducibility | mandatory check outcomes, regressions, reproducible configuration and trace links, fixture outcomes and run variability | exact approved inputs and candidate; no unresolved mandatory check or unexplained regression | Invariant + pilot-derived applicable quality limits; NFR-MNT-01–02, NFR-REP-01–03 |

No numerical SLO, RPO/RTO, throughput, repository size, availability percentage, dollar budget, hardware minimum or claimed improvement is fixed by this PR. For every threshold, record metric ID, definition/unit, owner, profile, sample/window, pilot evidence, threshold, required action when violated, version/date and approval. Unapproved values are unresolved.

## Research traceability and validation handoff

The per-requirement FR references are product traceability, not a new research hypothesis or claim of compliance. Relevant evidence directions are:

| Research requirement | Supporting quality groups | Evidence direction |
| --- | --- | --- |
| RR1 | NFR-INT-01–02, NFR-PER-04, NFR-REP-01 | Snapshot/provenance and measured graph reuse, refresh and retrieval |
| RR2 | NFR-INT-03, NFR-PER-03, NFR-SCA-02 | Dependency scheduling, coordination and capacity evidence |
| RR3 | NFR-REL-03, NFR-RES-01–03, NFR-REP-03 | Eligible Hermes routes, measured resource policy and configuration; project-aware agent-model allocation remains research work |
| RR4 | NFR-INT-01–03, NFR-REC-01–02 | Source changes, reconciliation and retained/invalidated evidence; selective replanning remains research work |
| RR5 | NFR-PER-01–04, NFR-RES-01–04, NFR-OBS-03 | Measured latency, costs, compute and failed-attempt/coordination overhead |
| RR6 | NFR-REL-01–04, NFR-MNT-02, NFR-REP-02 | Independent validation, negative outcomes and recovery decisions |
| RR7 | NFR-INT-01–03, NFR-MNT-01–02, NFR-REP-01–02 | Requirement-to-artifact/current-check trace and regressions |
| RR8 | NFR-REC-01–04, NFR-REP-01–03 | Durable state, reproducibility and continuity |

Read alongside [research requirements](research-requirements.md), [research methodology](../07-evaluation/research-methodology.md#research-traceability) and the [initial integration validation plan](../06-implementation/prototype-validation-plan.md). RR1–RR8, RQ1–RQ4, C1–C4 and Hypothesis B are unchanged. The 12 existing integration tests retain NOT RUN status. The new NFRs add acceptance coverage to plan; they are not new test results.

Introduce the applicable authorization, resource ceilings, ownership, independent task verification, baseline comparison and evidence controls at the first executable milestone. Apply multi-task integration checks when multiple task outputs exist. Subsequent detailed acceptance planning assigns scenario IDs, fixtures, measurement procedures, negative expectations, owners, profile thresholds, dependencies and evidence artifacts to every applicable FR/NFR. Use NOT RUN, PASS, FAIL, BLOCKED, INCONCLUSIVE; unrun, skipped, unknown and missing mandatory checks are not passes. Defer optional requirements only with documented review. A pilot is not a release or research validation result.

## References

- [ISO/IEC 25010:2023 — Product quality model](https://www.iso.org/standard/25010): reference for quality specification and evaluation, adapted for Senet rather than a claim of formal compliance.
- [Google SRE — Service Level Objectives](https://sre.google/sre-book/service-level-objectives/): reference for defining indicators and objectives.
- [OpenTelemetry — Signals](https://opentelemetry.io/docs/concepts/signals/): reference for operational telemetry categories and responsibilities.
- [Merged PR E](https://github.com/Senet-code/senet-demo/pull/13): agreed product/functional baseline.

[Functional requirements](functional-requirements.md) · [Prototype scope](prototype-scope.md) · [Requirements](README.md)
