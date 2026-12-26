---
title: Competitor Analysis
---

# Competitor Analysis

**Targeted comparison · Iteration 3.8 · Sources checked 26 December 2026.** The two panels form one capability matrix. The evidence notes below give the primary URLs for each row. Ratings cover the specific product surfaces described, which may differ by version, plan or configuration. We did not run these systems or verify vendor performance claims.

- **D — Documented.** A first-party source explicitly describes the capability. This confirms the description only.
- **P — Partial evidence.** An adjacent mechanism is documented. Extending it to the whole capability would be an inference.
- **U — Unknown or not established.** The reviewed sources do not settle the question. This is never a finding of non-support.
- **S — Proposed Senet capability.** A research or supporting target. The [baseline](../00-repository-intelligence/gap-analysis.md) establishes no implementation.

## Project understanding and coordination

**Repo** means repository intelligence. **Knowledge** means project knowledge retained between tasks. **Split** means task decomposition. **Agents** means multi-agent orchestration. **Workflow** means configurable workflows. **Route** means automatic model routing. **Configure** means custom model configuration, including explicit per-worker choice. Selecting a model manually does not establish automatic routing.

| System | Repo | Knowledge | Split | Agents | Workflow | Route | Configure |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Augment Cosmos | D | D | D | D | D | U | D |
| Factory | D | D | D | D | D | D | D |
| Warp Factories | P | D | P | D | D | U | D |
| Devin | D | D | D | D | D | U | U |
| 8090 Software Factory | D | D | D | U | D | U | U |
| Tembo | P | D | D | D | D | U | D |
| MetaGPT | U | U | P | D | U | U | D |
| ChatDev | U | U | P | D | D | U | P |
| OpenHands | P | P | D | D | D | U | D |
| mini-SWE-agent | P | U | U | U | U | U | D |
| SWE-agent | P | U | U | U | P | U | D |
| LangGraph | U | P | D | D | D | U | U |
| Deep Agents | U | P | D | D | P | U | D |
| LiteLLM | U | U | U | U | U | D | D |
| Senet | S | S | S | S | S | S | S |

## Change handling and accountability

**Graph** means project dependency graphs. **Replan** means revising affected plan elements based on change impact. **Trace** means requirements traceability through implementation. **Check** means automated validation of engineering work, including agent-run tests. **Human** means human governance. **Cost** means cost-aware model selection. **Repeat** means support for reproducible orchestration research, with inspectable policies, inputs and comparative runs. Logs alone are insufficient.

| System | Graph | Replan | Trace | Check | Human | Cost | Repeat |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Augment Cosmos | D | U | U | P | D | U | U |
| Factory | U | P | U | P | D | D | U |
| Warp Factories | P | P | P | D | D | U | P |
| Devin | U | U | U | D | D | U | U |
| 8090 Software Factory | P | P | D | D | D | U | U |
| Tembo | U | U | U | D | D | U | U |
| MetaGPT | U | U | U | U | U | U | U |
| ChatDev | U | U | U | U | D | U | P |
| OpenHands | U | U | U | P | D | U | P |
| mini-SWE-agent | U | U | U | P | D | U | P |
| SWE-agent | U | U | U | D | U | U | P |
| LangGraph | U | U | U | U | D | U | P |
| Deep Agents | U | U | U | U | D | U | U |
| LiteLLM | U | U | U | U | U | D | U |
| Senet | S | S | S | S | S | S | S |

## Direct competitors

**Augment Cosmos** — [Cosmos](https://docs.augmentcode.com/introduction) describes codebase intelligence, triggers and automated PR review (partial validation). The [Context Engine account](https://www.augmentcode.com/tools/vertex-ai-agent-builder-vs-augment-cosmos) describes semantic dependency graphs. [Experts](https://www.augmentcode.com/guides/cosmos-experts) retain shared memory. [Tasklist](https://docs.augmentcode.com/jetbrains/using-augment/tasklist) breaks down work in JetBrains. [Incident Investigator](https://docs.augmentcode.com/cosmos/experts-incident-investigator) hands off to a PR worker after human approval. [Provider configuration](https://docs.augmentcode.com/models/byok) is eligibility-dependent.

**Factory** — [Droid](https://docs.factory.com/droid-cli/quickstart) analyzes a codebase. [Workstreams](https://docs.factory.com/workstreams/overview) divide goals among agents, retain shared findings and support triggered regression monitoring. That monitoring is partial validation evidence. [Steering](https://docs.factory.com/workstreams/steer) covers approval and plan changes after agent reports, without establishing dependency-based invalidation. [Factory Router](https://factory.com/news/factory-router) describes automatic selection with cost and performance considerations. [Custom models](https://docs.factory.com/model-independence/byok) apply to CLI and desktop. Factory marks [Missions](https://docs.factory.com/missions/overview) as deprecated, so the ratings use Workstreams.

**Warp Factories** — [Factory stages](https://docs.warp.dev/factories/how-factories-work/) coordinate configurable workers, track an item through review, allow human checkpoints and compare configurations on shared benchmarks. Stage planning only partially establishes dynamic decomposition, item identity gives partial traceability, and comparisons alone leave independent replay open. The [monorepo guide](https://docs.warp.dev/factories/guides/monorepo-factory/) records project rules in a shared skill and tests affected dependents. This suggests scoped understanding, dependency relationships and impact-sensitive validation. It leaves graph construction and plan revision open. [Worker settings](https://docs.warp.dev/factories/factory-agents/configuration/) cover models and custom endpoints.

**Devin** — [Indexing](https://docs.devin.ai/onboard-devin/index-repo) supports repository queries. [Managed sessions](https://docs.devin.ai/work-with-devin/advanced-capabilities) divide work in parallel and maintain knowledge. [Dynamic Workflows](https://docs.devin.ai/work-with-devin/dynamic-workflows) allow scripted coordination and optional approval. The [introduction](https://docs.devin.ai/) describes running tests.

## Expansion competitors

**8090 Software Factory** — The [introduction](https://docs.8090.ai/) describes generating work orders from requirements. [Product relationships](https://docs.8090.ai/general/how-it-fits-together) connect indexed code, a knowledge base, requirements, work orders, automations and human review. [Work orders](https://docs.8090.ai/modules/work-orders) link prerequisites and PRs. Task dependencies give partial graph evidence. Reviewing affected orders after a blueprint change requires a request, which gives partial replanning evidence. [Test runs](https://docs.8090.ai/modules/tests) support agent execution when requested.

**Tembo** — [Tembo](https://www.tembo.io/) connects repository context and supports human review. Access provides limited evidence of structural understanding. [Bots](https://docs.tembo.io/features/bots/overview) retain memories, split work into sessions, review outputs and offer browser QA. [Automations](https://docs.tembo.io/features/automations) configure triggers, harnesses and models.

**MetaGPT** — The [project README](https://github.com/FoundationAgents/MetaGPT) describes coordinated specialist roles, user stories derived from a request and a configurable model. Stories provide partial evidence of executable task decomposition.

**ChatDev** — [ChatDev 2.0](https://github.com/OpenBMB/ChatDev) documents configurable agents, tasks, YAML workflows, provider setup and human feedback. User-defined tasks leave automatic breakdown unclear. Endpoint setup only partly establishes model choice. Runnable workflow examples are a starting point for reproduction.

## Technical foundations and potential baselines

**OpenHands** — [Agent Canvas](https://github.com/OpenHands/OpenHands) describes issue breakdown, automations and model choice. [Delegation](https://docs.openhands.dev/sdk/guides/agent-delegation) covers subagents and a code-review example, giving limited evidence for repository understanding and validation. [SDK state](https://docs.openhands.dev/sdk/arch/design) supports replay and persistence of conversations, only part of durable project knowledge or research replication. [Confirmation policies](https://docs.openhands.dev/sdk/guides/security) allow human control. The [platform paper](https://proceedings.iclr.cc/paper_files/paper/2025/hash/a4b6ad6b48850c0c331d1259fc66a69c-Abstract-Conference.html) also describes benchmark integration.

**mini-SWE-agent** — The [overview](https://mini-swe-agent.com/latest/) documents model flexibility and a linear action history useful for baseline comparisons. The [CLI](https://mini-swe-agent.com/latest/usage/mini/) offers confirmation and illustrates file inspection and testing instructions. Those instructions give partial evidence for repository analysis and validation.

**SWE-agent** — The [research implementation](https://github.com/SWE-agent/SWE-agent) offers configurable YAML and model choice. Configuration only partly establishes workflow control. The [paper](https://proceedings.neurips.cc/paper_files/paper/2024/hash/5a7c947568c1b1328ccc5230172e1e7c-Abstract-Conference.html) covers navigation, test execution and benchmark evaluation. File navigation is narrower than project intelligence. Research code and reported evaluations support partial reproducibility.

**LangGraph** — The [runtime](https://docs.langchain.com/oss/python/langgraph/overview) supports configurable graphs, long-term memory and human intervention. Generic memory is partial project knowledge. [Orchestrator-worker examples](https://docs.langchain.com/oss/python/langgraph/workflows-agents) show decomposition and delegation. Runnable patterns give partial reproduction evidence. Workflow edges describe execution order.

**Deep Agents** — The [harness](https://docs.langchain.com/oss/python/deepagents/overview) covers planning, delegated tasks, memory and approval. Memory is generic. [Customization](https://docs.langchain.com/oss/python/deepagents/customization) includes model and subagent configuration, providing only partial evidence for workflow control.

**LiteLLM** — [Auto routing](https://docs.litellm.ai/docs/proxy/auto_routing) maps classified requests to configured models or pools, including cost and quality tiers. [Routing strategies](https://docs.litellm.ai/docs/router/learn/strategies) also describe lowest-cost deployment choice. That deployment decision alone would not establish task-level model selection.

## Implications for Senet

**Senet** — The [product decomposition](product-decomposition.md) and [research requirements](../02-requirements/research-requirements.md) describe targets only. Research reproducibility is a goal of C4. Protocols are deferred.

**Inferred.** A useful comparison would distinguish choosing a model for an isolated request from revising a prior assignment when its dependency changes. Warp’s affected-package checks and 8090’s linked work orders show why even that comparison needs a strong baseline. The matrix cannot establish a market lead or scientific novelty. See the [research gaps](research-gap-analysis.md).

[Project Overview](README.md) · [Related work](related-work.md)
