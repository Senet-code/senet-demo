---
title: 04. Model Infrastructure
---

# 04. Model Infrastructure

**Section Status:** Planned (**Confirmed:** no model-provider integrations or infrastructure documents authored yet)

## Purpose & Scope

This section is reserved for documentation of Senet's model-provider boundaries, model selection/routing design, and credential security (`Inferred` from directory structure and [`AGENTS.md`](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md) §1, §5, §9).

> **Important (`AGENTS.md` §1 L21–L26):** Integrations mentioned in `AGENTS.md` — including direct provider APIs, LiteLLM, OmniRoute, Ollama, user-provided API keys, secure credential management, manual model selection, and adaptive routing across cloud and local models — are **Proposed** project intentions, not implemented capabilities.

## Existing Documents

None yet. See [Codebase Sketch](../00-repository-intelligence/codebase-sketch.md) (*Conceptual Senet System — Not Yet Implemented*) for a summary of the proposed concepts cited from [`AGENTS.md`](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md).

## Planned Documents

- **Planned:** Model Provider Boundary & Integration Design (after maintainers choose the initial provider path).
- **Planned:** Model Selection & Routing Strategy (distinguishing manual selection from any future adaptive routing).
- **Planned:** Credential Management & Security Design (addressing encryption, access control, scope, retention, redaction, rotation, and deletion per `AGENTS.md` §9).

---

**Navigation:** [Documentation Portal Home](../../index.md) · [Repository README](https://github.com/Senet-code/senet-demo#readme) · [Previous: 03. Architecture](../03-architecture/README.md) · [Next: 05. Agent Workflow](../05-agent-workflow/README.md)
