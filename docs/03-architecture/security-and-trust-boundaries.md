---
title: Security and Trust Boundaries
---

# Security and Trust Boundaries

**Proposed controls.** The [repository governance](https://github.com/Senet-code/senet-demo/blob/main/AGENTS.md) and [research requirements](../02-requirements/research-requirements.md) establish access constraints and human oversight. Enforcement designs and their effectiveness require validation.

| Boundary | Proposed controls and verification |
| --- | --- |
| Repository, issues and external content → project intelligence | Treat text, code and tool output as untrusted data. Prompt injection can influence an agent’s proposals. Enforce permissions outside the model, validate tool parameters and outputs against expected types and scope, and attach provenance to accepted observations. Test with benign fixtures containing untrusted instructions and malformed results. |
| Runtime → workers and tools | Deny by default. Use least privilege, project-scoped identity and isolated short-lived sandboxes. Limit filesystem access to a task workspace and approved read-only inputs. Restrict network destinations and process capabilities, memory, CPU and execution time. Prevent access to host credentials, privileged mounts and runtime sockets. Verify filesystem, network and process restrictions, quota enforcement and cancellation. |
| Proposed artifacts → consequential actions | Require a human decision for actions such as publishing changes, transferring restricted data or using elevated privileges. Bind approval to the project, actor, action, destination and revision. Reevaluate after changes, expiry or revocation. Keep a denied or stale action blocked on resume. |
| Credential store → model or repository connector | Scope user-provided credentials to authorized users, projects and operations. Encrypt secrets in transit and at rest with access to keys limited separately. Resolve credentials at the trusted connector, prefer short lifetimes, record use by reference, and support revocation, rotation and deletion including defined backup retention. Redact errors, logs, tool output and exports. Verify with synthetic credentials. |
| Project and user isolation | Bind retrieval, caches, checkpoints, artifacts and telemetry to authorized project and user scope. Test attempts to read another project’s data or reuse an approval across identities. |
| Senet → cloud or local inference | Allow only authorized data classes and destinations. Minimize transmitted content and verify service retention and training terms before sending project data. Local inference also requires endpoint access controls and a check for unexpected cloud forwarding, network exposure, shared caches and logging. |
| Logs and external telemetry | Keep sanitized records of actor, revision, decision, permissions, approval, tool result status and usage. Restrict audit access, maintain retention and deletion policy and verify trace/export redaction. Store evidence references where payloads carry sensitive material. |

## MCP governance

**Confirmed context.** PR A identifies secure tool orchestration and MCP governance as a research investigation, and Hou and colleagues analyze risk across the server lifecycle. **Proposed.** MCP remains a preferred integration mechanism for evaluation. Adoption details and the server trust policy are open. See [PR A literature](../01-project-overview/related-work.md#mcp-governance) and the [official security guidance](https://modelcontextprotocol.io/specification/latest/basic/security_best_practices).

Treat each server, tool and result as a separate trust decision. Propose a registry of approved servers, owners, versions, transports, permitted capabilities and data classes. Discovering or advertising a capability grants no permission. Apply scoped authorization and approval at invocation, validate external outputs, and suspend access when the server, tool contract or approval context changes. Compare these controls with a narrower direct integration. Sandboxing and protocol conformance reduce some risks and still require verification of actual permissions and isolation.

**Unknown.** Secret-store choice, deployment isolation, provider retention terms and MCP server allowlists await prototype evidence. Block use of real secrets or private project data until key controls have been demonstrated with fixtures. Record failures and residual risks before widening access.

[Architecture](README.md) · [Hybrid model infrastructure](../04-model-infrastructure/hybrid-model-infrastructure.md)
