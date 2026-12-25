---
title: 05. Agent Workflow
---

# 05. Agent Workflow

**Section Status:** Planned (**Confirmed:** no agent-workflow specifications authored yet beyond root governance and lifecycle diagram)

## Purpose & Scope

This section is reserved for documentation of Senet's agent orchestration model, task decomposition workflow, human-in-the-loop approval gates, and tool boundaries (`Inferred` from directory structure and [`AGENTS.md`](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md) §6, §13).

## Existing Related Artifacts

- [`AGENTS.md`](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md) (§6, §12, §13) — defines the eight-stage engineering lifecycle, reporting requirements, and approval gates currently governing repository work.
- **Agent Workflow Diagram:** [Rendered SVG](../../assets/diagrams/agent-workflow.svg) · [Canonical Mermaid Source (`agent-workflow.mmd`)](https://github.com/Senet-code/senet-demo/blob/main/architecture/diagrams/agent-workflow.mmd)

![Agent Engineering Lifecycle](../../assets/diagrams/agent-workflow.svg)

## Planned Documents

- **Planned:** Agent Lifecycle & Orchestration Specification (defining how automated agents execute or assist across SDLC stages).
- **Planned:** Approval Gates, Safety Controls, and Untrusted-Input Handling (`AGENTS.md` §9, §13).
- **Planned:** Agent Context & Documentation Synchronization Workflow.

---

**Navigation:** [Documentation Portal Home](../../index.md) · [Repository README](https://github.com/Senet-code/senet-demo#readme) · [Previous: 04. Model Infrastructure](../04-model-infrastructure/README.md) · [Next: 06. Implementation](../06-implementation/README.md)
