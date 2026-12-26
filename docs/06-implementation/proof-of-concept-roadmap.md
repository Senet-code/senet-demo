---
title: Proof of Concept Roadmap
---

# Proof of Concept Roadmap

**Proposed.** Each PoC delivers a small capability with evidence that later PoCs can reuse. Agree on revision, task, attempt, artifact and outcome references before splitting work. PoCs 01–03 can be developed partly in parallel using the same benign task fixtures and narrow contracts. APIs, schemas and detailed decision logic belong to Iteration 4. PR C owns experimental design and benchmark protocols.

![Proposed proof of concept dependencies](../../assets/diagrams/proof-of-concept-dependencies.svg)

## PoC-01 · Repository intelligence

- **Objective and dependencies.** Extract and retrieve structural evidence. Start from authorized repositories or fixtures and agree on file, symbol and revision references.
- **Inputs and outputs.** Starting tree and task query → indexed parser facts, retrieved context with source locations, and explicit unsupported inputs.
- **Success and validation.** A reviewer can locate retrieved facts at the pinned revision. Compare imports and symbols with hand-checked examples and inspect parse errors and ambiguous dependencies. Supports RR1 and RR7.
- **Risks and failure.** Generated files, parser mismatch and language-specific resolution can hide structure. Fail the gate if retrieval cannot identify its source revision or represents inferred links as observed.
- **Documentation.** Document index coverage, omissions, example evidence, resource use and reusable extraction and retrieval interfaces.

## PoC-02 · Agent execution

- **Objective and dependencies.** Run comparable authorized tasks through interchangeable executors. Start with the shared task envelope, sandbox controls and synthetic or explicitly permitted workloads.
- **Inputs and outputs.** Pinned task, model binding and tool/permission envelope → candidate patch, check results, execution status, usage and audit events.
- **Success and validation.** Use the same task and constraints with two adapters, one of which can be minimal. Verify output normalization, cancellation, access denial and that recoverable failures remain visible. Supports RR3, RR5 and RR6.
- **Risks and failure.** Differences in available tools or sandbox behavior can invalidate the comparison. Stop on out-of-scope effects, inconsistent statuses or missing evidence of the model actually used.
- **Documentation.** Record the reusable adapter contract, versions, permission tests and compatibility gaps.

## PoC-03 · Hybrid model gateway

- **Objective and dependencies.** Demonstrate eligible cloud and local access through a common interface. Start with approved endpoints, available test hardware, credentials scoped to fixtures and agreed usage fields.
- **Inputs and outputs.** Authorized model request with project scope and policy → model response, actual provider/model, token and time evidence or explicit unavailability.
- **Success and validation.** Run a request on each path. Verify manual binding, capability mismatch, denied access, quota and bounded retry cases. Compare sanitized usage with observations and provider billing where available. Supports RR3, RR5 and RR8.
- **Risks and failure.** Local tool support, quotas and automatic fallback may differ. Stop if credentials cross projects, a request takes an unauthorized route, or model identity cannot be audited.
- **Documentation.** Record reusable gateway configuration boundaries, supported capabilities, measurements and unresolved routing behavior.

## PoC-04 · Persistent project state

- **Objective and dependencies.** Reuse, recover and refresh project evidence across revisions. Depends on PoC-01 and versioned fact references.
- **Inputs and outputs.** Index observations, two revisions and earlier task evidence → facts reused, superseded, rejected or refreshed, with a trace through both revisions.
- **Success and validation.** Restart across tasks, compare facts before and after controlled edits, and verify provenance, stale-state handling and project isolation. Supports RR1, RR7 and RR8.
- **Risks and failure.** Lost provenance or mismatched checkpoints can cause reuse of stale results. Fail if an invalidated fact remains current or recovery cannot identify the plan’s assumptions.
- **Documentation.** Record storage and refresh behavior, recovery evidence and the state interface reused by planning.

## PoC-05 · Adaptive orchestration

- **Objective and dependencies.** Select ready tasks and eligible agent-model pairings using explicit project evidence. Depends on PoCs 02, 03 and 04.
- **Inputs and outputs.** Requirement, prior facts, task graph and policy envelope → candidate plan, assignment, rationale, checkpoints and validation obligations.
- **Success and validation.** Run a small dependent task chain. Check cycle and missing prerequisite handling, manual override, automatic selection, resource exhaustion and checkpoint resume. Supports RR2, RR3, RR5 and RR6.
- **Risks and failure.** Hidden selection or duplicate work makes results ambiguous. Fail if a blocked task dispatches, an unauthorized model is called or a repeated checkpoint causes duplicate effects.
- **Documentation.** Publish policy inputs and decisions, trace examples and reusable runtime boundaries.

## PoC-06 · Selective replanning

- **Objective and dependencies.** Revisit affected tasks and preserve justified earlier work. Depends on PoC-05 and the state evidence from PoC-04.
- **Inputs and outputs.** Controlled project change or failed premise plus a checkpointed plan → affected facts, revised plan, retained work reasons, new checks and refreshed evidence.
- **Success and validation.** Seed a known downstream impact and an independent result. Verify correct invalidation and retention. Check unclear impact, concurrent changes, failed validation and broader replanning. Supports RR4, RR6, RR7 and RR8.
- **Risks and failure.** Incomplete dependencies may miss regressions or force needless rework. Fail if stale checks authorize release or prior valid work is preserved without evidence.
- **Documentation.** Retain reusable change fixtures, plan and validation traces, and observed safeguards and performance limits.

## PoC-07 Research evaluation

- **Objective and dependencies.** Inspect comparable configurations through recorded inputs, costs and outcomes. Depends on PoC-06 and the reusable records from PoCs 01–05.
- **Inputs and outputs.** Authorized change sequences and bounded configurations → redacted run manifests, requirement-level validation, usage and outcomes including failed runs.
- **Success and validation.** Reconstruct starting conditions, policies, models, permissions and changes from artifacts. Check cost accounting and compare results across configurations with equivalent inputs. Supports RR5, RR6, RR7 and RR8.
- **Risks and failure.** Provider drift, task leakage and incomplete costs undermine comparability. Fail if a reviewer cannot reproduce inputs or distinguish failed checks or missing usage.
- **Documentation.** Publish run evidence structure, pilot limitations and useful measurement ranges for the [feasibility assessment](../01-project-overview/feasibility-analysis.md). PR C defines the formal protocols.

Each gate requires review of evidence before relying on the capability downstream. If one path fails, narrow the fixture or revisit the candidate integration and document the effect on the plan.

[Implementation](README.md) · [Development roadmap](development-roadmap.md)
