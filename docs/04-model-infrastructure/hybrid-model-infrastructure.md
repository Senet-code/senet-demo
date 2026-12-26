---
title: Hybrid Model Infrastructure
---

# Hybrid Model Infrastructure

**Confirmed direction.** Senet should support manual and automatic selection, give local and cloud models equal consideration under the same policy, and support securely scoped user-provided provider credentials. **Proposed.** Ollama can supply local inference, supported provider APIs can supply cloud inference and LiteLLM is the preferred access abstraction. Actual availability, capability, price, latency and privacy differ by model and host. See [PR A scope](../02-requirements/scope-and-constraints.md) and the [repository baseline](../00-repository-intelligence/gap-analysis.md).

![Proposed hybrid model infrastructure and data boundaries](../../assets/diagrams/hybrid-model-infrastructure.svg)

## Access and routing authority

1. Establish the requesting user and project, task requirements and policy. Identify eligible agent-model pairings through [Senet’s allocation policy](adaptive-allocation.md).
2. Bind an assignment to a model identity and approved endpoint class. Resolve any provider credential at the connector under the requesting user and project scope.
3. Call the assigned model through the access adapter. Record the actual model and endpoint class, time, usage and failure category with redaction. Reconcile unavailable or conflicting usage as **Unknown**.
4. Treat a model, data destination or authorization change as a new allocation decision. Recheck eligibility, approvals and budget before dispatch.

LiteLLM could translate requests and handle configured operations such as retries within a bounded assignment. Its model routing and fallback capabilities are candidates for controlled support. Either restrict gateway retries and load balancing to equivalent approved endpoints or return alternate choices to Senet for authorization. Retain actual provider/model identity and count every attempt. Silent changes would confound C2 and C4.

## Alternatives and open choices

- Native provider adapters offer direct access to feature differences with additional adapter maintenance.
- A LiteLLM library integration avoids running a separate proxy. A proxy can centralize policy enforcement and usage but adds operations, credential and availability boundaries.
- OmniRoute remains a proposed alternative or supporting gateway from [repository governance](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md) and the [historical sketch](../00-repository-intelligence/codebase-sketch.md). A first-party project with that name documents provider routing and fallback. Confirm the intended distribution, version and licensing before testing it. Compare identity preservation, configured retry limits and whether model changes return to Senet. [OmniRoute candidate source](https://github.com/ChrisCompton/omniroute)
- Cloud access requires eligible endpoints and data handling terms. Use a network-scoped local endpoint and verify local execution and absence of unwanted forwarding where a task restricts data transmission.

**Unknown.** Gateway choice beyond the preferred candidate, concurrent provider capacity, local hardware and feature parity require PoC-03. Test tool calls, context limits, unavailable endpoints, quota responses, incompatible schemas, accounting and credential isolation. See [LiteLLM](https://docs.litellm.ai/docs/), [Ollama](https://docs.ollama.com/api/introduction) and [trust boundaries](../03-architecture/security-and-trust-boundaries.md).

[Model Infrastructure](README.md)
