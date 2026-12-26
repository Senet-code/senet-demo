---
title: Related Work
---

# Related Work

**Iteration 3.8 · Checked 26 December 2026.** This targeted literature map covers 27 works in ten overlapping domains. A systematic review, independent replication and full-text assessment remain outstanding.

## Two research perspectives

- **LLM-Based Agents for Software Engineering** asks how agents develop and evolve software. Senet would use repository evidence to divide work, allocate agents and models, and recover when a change invalidates a plan. D1–D8 cover these tasks and their evaluation.
- **Software Engineering for LLM-Based Agents** asks how to engineer, test, secure, monitor and maintain the agentic system itself. D9 and D10 include changes to models, prompts, tools and permissions that can affect the reliability of Senet’s decisions.

The two perspectives meet when a previously successful task fails again. The repository may have changed, the agent configuration may have changed, or both may have changed. The [research questions](../02-requirements/research-requirements.md) require evidence that can distinguish these explanations.

## Evidence and identity

**Confirmed** refers to records and author reports. Each entry labels publication status and assessment basis. A journal or proceedings version and its preprint count once. The methods and findings below are those described in the cited abstracts. **Inferred** interpretations appear in the matrix and *Senet* paragraphs. They concern the [proposed contributions](research-gap-analysis.md).

- **Duplicate removed.** Both candidate lists include NL2Repo-Bench, arXiv:2512.12730 and ICML record `ding26j`. NL2Repo-Pro is a separate benchmark. Title variants of Agentless, FeatureLoop and RouteLLM each remain one work.
- **Unknown publication identity.** We could not establish a publication titled *Cost-Aware Contractive Routing for LLMs*. The NeurIPS and arXiv records in D4 agree on *Cost-Aware Contrastive Routing for LLMs*. We include this verified near match provisionally. No evidence is attributed to a separate “Contractive” paper.
- **Outstanding for all entries.** Compare final texts and appendices for controls, data access, metrics, failure cases and reproducibility before drawing conclusions about novelty or choosing baselines. Verify later publication for all six entries marked **Preprint**. For CodeS, the Liu survey and the MCP article, check the final ACM texts against the author versions. Journal metadata for these entries relies on the linked indexes.

## Qualitative coverage matrix

**F** means a focus of the cited work. **R** marks related evidence or a relevant setting. **—** means coverage was not established at the assessed depth. Each work has one entry under its primary domain, even when several columns are marked F. A related topic may be a useful comparison even when the authors did not evaluate it directly.

- [D1](#d1) — Agentic software engineering
- [D2](#d2) — Multi-agent collaboration and orchestration
- [D3](#d3) — Repository and project intelligence
- [D4](#d4) — Adaptive agent and model selection
- [D5](#d5) — Dynamic planning and replanning
- [D6](#d6) — Continuous software evolution
- [D7](#d7) — Benchmarking and evaluation
- [D8](#d8) — Repository generation and hierarchical sketching
- [D9](#d9) — Agent lifecycle, tool integration, MCP and security
- [D10](#d10) — Artifact validity, verification and quality assurance

| Work | D1 | D2 | D3 | D4 | D5 | D6 | D7 | D8 | D9 | D10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Liu et al. | F | R | — | — | — | — | — | — | R | — |
| Wang et al. | F | — | R | — | — | — | — | — | — | — |
| SWE-agent | F | — | R | — | — | — | R | — | R | R |
| Agentless | F | — | R | — | — | — | R | — | — | R |
| OpenHands | F | F | — | — | — | — | R | — | R | — |
| He et al. | F | F | — | — | — | — | — | — | R | — |
| De Oliveira et al. | R | F | — | — | — | — | R | — | F | — |
| Agent Forest | — | F | — | R | — | — | R | — | — | — |
| MapCoder | F | F | — | — | R | — | R | — | — | R |
| RepoGraph | R | — | F | — | — | — | R | — | — | — |
| RepoTrace | R | — | F | — | — | F | — | — | — | R |
| RouteLLM | — | — | — | F | — | — | R | — | — | — |
| AOrchestra | R | F | — | F | R | — | R | — | — | — |
| BEST-Route | — | — | — | F | — | — | R | — | — | — |
| Contrastive routing | — | — | — | F | — | — | R | — | — | — |
| PairCoder | R | F | — | — | F | — | — | — | — | R |
| SWE-Shift | — | — | R | — | F | R | F | — | — | R |
| Self-Evolving Coding Agents | R | R | — | — | — | F | — | — | R | R |
| SWE-Milestone | — | — | R | — | — | F | F | — | — | R |
| FeatureLoop | — | — | — | — | R | F | F | — | — | R |
| SWE-bench | R | — | R | — | — | — | F | — | — | R |
| CodeS | — | — | R | — | — | — | R | F | — | — |
| NL2Repo-Bench | — | — | — | — | — | — | F | F | — | R |
| NL2Repo-Pro | — | — | R | — | — | — | F | F | — | F |
| Ge et al. | — | — | — | — | — | R | — | — | F | R |
| Hou et al. | — | — | — | — | — | — | — | — | F | R |
| Kim | R | R | — | R | — | — | R | — | — | F |

## D1

**Agentic software engineering**

### Survey of agents for software engineering

[**Large Language Model-Based Agents for Software Engineering: A Survey**](https://doi.org/10.1145/3796507). Junwei Liu, Kaixin Wang, Yixuan Chen, Xin Peng, Zhenpeng Chen, Lingming Zhang, Yiling Lou. ACM Transactions on Software Engineering and Methodology, [published online 16 December 2026](https://www.scilit.com/publications/aca6cbdced07a2d5d726301b9885669e). [arXiv:2409.02977](https://arxiv.org/abs/2409.02977).

**Peer-reviewed** · arXiv abstract and journal metadata

Liu and colleagues classify studies by both engineering activity and agent characteristics. They identify tool use and interaction with people and other agents as relevant dimensions.

*Senet.* This separates the task being solved from the choice of worker in G3. A classification of agent features cannot show whether project history improves that choice.

### Agents in software engineering

[**Agents in software engineering: survey, landscape, and vision**](https://link.springer.com/article/10.1007/s10515-025-00544-2). Yanlin Wang, Wanjun Zhong, Yanxian Huang, Ensheng Shi, Min Yang, Jiachi Chen, Hui Li, Yuchi Ma, Qianxiang Wang, Zibin Zheng. Automated Software Engineering 32, article 70 (2025). [DOI 10.1007/s10515-025-00544-2](https://doi.org/10.1007/s10515-025-00544-2) · [arXiv:2409.09030](https://arxiv.org/abs/2409.09030).

**Peer-reviewed** · abstract and publication metadata

Wang and colleagues compare uses of agents across software engineering tasks and organize their common functions into perception, memory and action.

*Senet.* C1 overlaps with memory and C2 with choosing actions. The framework leaves the lifetime of a dependency fact and the conditions for reopening a task unspecified at abstract level.

### SWE-agent

[**SWE-agent: Agent-Computer Interfaces Enable Automated Software Engineering**](https://proceedings.neurips.cc/paper_files/paper/2024/hash/5a7c947568c1b1328ccc5230172e1e7c-Abstract-Conference.html). John Yang, Carlos E. Jimenez, Alexander Wettig, Kilian Lieret, Shunyu Yao, Karthik Narasimhan, Ofir Press. NeurIPS 2024, volume 37. [arXiv:2405.15793](https://arxiv.org/abs/2405.15793), first submitted 6 May 2024.

**Peer-reviewed** · abstract and publication metadata

To study how an agent’s interface affects software repair, the authors provide specialized navigation, editing and execution tools and evaluate issue resolution and program repair. The authors report gains over non-interactive models.

*Senet.* This is a candidate execution baseline for C4. A better editing interface can explain a gain attributed to orchestration. The comparison does not isolate cross-revision state reuse.

### Agentless

[**Demystifying LLM-based Software Engineering Agents**](https://conf.researchr.org/details/fse-2025/fse-2025-research-papers/85/Demystifying-LLM-based-Software-Engineering-Agents). Chunqiu Steven Xia, Yinlin Deng, Soren Dunn, Lingming Zhang. FSE 2025 research track, June 2025. [arXiv:2407.01489](https://arxiv.org/abs/2407.01489), first submitted 1 July 2024 under the title *Agentless: Demystifying LLM-based Software Engineering Agents*.

**Peer-reviewed** · abstract and publication metadata

The authors ask how much autonomy issue resolution needs. They localize the fault, generate repairs and validate candidate patches in fixed phases, then examine the quality of benchmark issues. They identify issues that reveal the patch or lack useful detail.

*Senet.* A staged alternative challenges the need for C2 and provides a simple comparator for C4. It leaves open when a new revision should invalidate an earlier phase.

### OpenHands

[**OpenHands: An Open Platform for AI Software Developers as Generalist Agents**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/a4b6ad6b48850c0c331d1259fc66a69c-Abstract-Conference.html). Xingyao Wang, Boxuan Li, Yufan Song, Frank F Xu, Xiangru Tang, Mingchen Zhuge, Jiayi Pan, Yueqi Song, Bowen Li, Jaskirat Singh, Hoang Tran, Fuqiang Li, Ren Ma, Mingzhang Zheng, Bill Qian, Daniel Shao, Niklas Muennighoff, Yizhe Zhang, Binyuan Hui, Junyang Lin, Robert Brennan, Hao Peng, Heng Ji, Graham Neubig. ICLR 2025. [arXiv:2407.16741](https://arxiv.org/abs/2407.16741), first submitted 23 July 2024.

**Peer-reviewed** · proceedings and arXiv abstracts

The authors build an execution environment with shared benchmarks and describe evaluations spanning coding and web tasks. The arXiv account also describes coordination among agents. The reported evaluation sets differ between versions.

*Senet.* C2 and C4 overlap with coordination and evaluation support. Platform breadth alone cannot attribute performance to a particular allocation policy. The publication and the current [product comparison](competitor-analysis.md) describe different snapshots.

## D2

**Multi-agent collaboration and orchestration**

### Review by He, Treude and Lo

[**LLM-Based Multi-Agent Systems for Software Engineering: Literature Review, Vision, and the Road Ahead**](https://ink.library.smu.edu.sg/sis_research/10487/). Junda He, Christoph Treude and David Lo. ACM Transactions on Software Engineering and Methodology 34(5), July 2025, [article 124](https://dblp.org/rec/journals/tosem/HeTL25.html). [DOI 10.1145/3712003](https://doi.org/10.1145/3712003). [arXiv:2404.04834](https://arxiv.org/abs/2404.04834), first submitted 7 April 2024.

**Peer-reviewed** · abstract and publication metadata

The authors map collaboration across SDLC activities through a systematic review and two case studies, then identify questions about agent capabilities and cooperation.

*Senet.* The taxonomy helps situate C2 within broader lifecycle coordination. A review agenda cannot establish that a particular combination of mechanisms is novel, especially against later work.

### Framework experience report

[**Developing LLM-based multi-agent systems in software engineering: a mixed-method experience report**](https://link.springer.com/article/10.1007/s10664-026-10955-8). Mariama Celi Serafim De Oliveira, Motunrayo Osatohanmen Ibiyo, Marco Gianrusso, Claudio Di Sipio, Davide Di Ruscio, Phuong T. Nguyen. Empirical Software Engineering, published online 3 November 2026, assigned to volume 32, article 72 (2027). [DOI 10.1007/s10664-026-10955-8](https://doi.org/10.1007/s10664-026-10955-8).

**Peer-reviewed** · journal and preprint abstracts

The authors compare development features and evaluate frameworks on a common recommendation task. They report similar recommendation quality but differences in token use and execution time.

*Senet.* This connects D2 coordination to the cost of building and running the system in D9. C4 should distinguish framework overhead from the allocation policy. The [earlier manuscript, arXiv:2608.11965](https://arxiv.org/html/2608.11965v1) describes README summarization. The assessment here follows the journal abstract, and differences in the tasks need full-text review.

### More Agents Is All You Need

[**More Agents Is All You Need**](https://mlanthology.org/tmlr/2024/li2024tmlr-more/). Junyou Li, Qin Zhang, Yangbin Yu, Qiang Fu, Deheng Ye. Transactions on Machine Learning Research, 2024. [arXiv:2402.05120](https://arxiv.org/abs/2402.05120).

**Peer-reviewed** · arXiv abstract and journal metadata

Agent Forest samples multiple answers and votes on them. The authors report performance gains as the population grows, with gains varying by task difficulty.

*Senet.* This provides a population-scaling comparison for G3. Voting across samples leaves open how to resize a team performing interdependent edits or account for conflicting changes.

### MapCoder

[**MapCoder: Multi-Agent Code Generation for Competitive Problem Solving**](https://aclanthology.org/2024.acl-long.269/). Md. Ashraful Islam, Mohammed Eunus Ali, Md Rizwan Parvez. ACL 2024, long papers. [DOI 10.18653/v1/2024.acl-long.269](https://doi.org/10.18653/v1/2024.acl-long.269).

**Peer-reviewed** · abstract and publication metadata

Specialists recall examples, plan, generate code and debug. The authors compare models and ablate components on programming benchmarks, reporting gains across languages and difficulty levels.

*Senet.* This gives C2 a staged role-based comparison. Competitive tasks provide little evidence about preserving a change across repository revisions.

## D3

**Repository and project intelligence**

### RepoGraph

[**RepoGraph: Enhancing AI Software Engineering with Repository-level Code Graph**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/4a4a3c197deac042461c677219efd36c-Abstract-Conference.html). Siru Ouyang, Wenhao Yu, Kaixin Ma, Zilin Xiao, Zhihan Zhang, Mengzhao Jia, Jiawei Han, Hongming Zhang, Dong Yu. ICLR 2025. [arXiv:2410.14684](https://arxiv.org/abs/2410.14684), first submitted 3 October 2024.

**Peer-reviewed** · abstract and publication metadata

RepoGraph uses a code graph to guide repository navigation. The authors add it to multiple approaches and assess issue resolution and cross-file completion. They report improvements across the systems tested on SWE-bench.

*Senet.* C1 shares the use of structure to find relevant code. Navigation gains leave open how graph evidence should expire after changes or affect agent selection.

### RepoTrace

**RepoTrace: Improving Requirement Tracing in Multi-Round Agent Interactions**. Huanyu Liu, Yezheng Cheng, Jinliang You, Tianxiao Huang, Linyu Li, Zheng Fang, Peng Cao, Ge Li. [arXiv:2610.35333](https://arxiv.org/abs/2610.35333), 26 October 2026.

**Preprint** · abstract and publication metadata

The authors analyze trajectories for loss of requirement focus. They combine structural and semantic information to associate requirements with code and supply those associations during repeated edits. They report better per-round outcomes and fewer regressions.

*Senet.* This directly overlaps C1 and G7. A stronger question is whether a changed link should reopen tasks under C3. Requirement localization alone cannot resolve that decision.

## D4

**Adaptive agent and model selection**

### RouteLLM

[**RouteLLM: Learning to Route LLMs from Preference Data**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/5503a7c69d48a2f86fc00b3dc09de686-Abstract-Conference.html). Isaac Ong, Amjad Almahairi, Vincent Wu, Wei-Lin Chiang, Tianhao Wu, Joseph E Gonzalez, M Kadous, Ion Stoica. ICLR 2025. [arXiv:2406.18665](https://arxiv.org/abs/2406.18665), first submitted 26 June 2024. The arXiv record uses *with Preference Data*.

**Peer-reviewed** · abstract and publication metadata

To reduce inference expense while retaining answer quality, the authors learn to choose between two models using preference examples and augmented data. They report lower costs while retaining quality, including when the available models change.

*Senet.* This supplies a model-only comparison for C2. Routing a request leaves open how to choose the worker, account for downstream dependencies or price a failed repair.

### AOrchestra

[**AOrchestra: Automating Sub-Agent Creation for Agentic Orchestration**](https://proceedings.mlr.press/v306/ruan26e.html). Jianhao Ruan, Zhihao Xu, Yiran Peng, Fashen Ren, Zhaoyang Yu, Xinbing Liang, Jinyu Xiang, Yongru Chen, Bang Liu, Chenglin Wu, Yuyu Luo, Jiayi Zhang. ICML 2026, PMLR 306, pp. 106017–106040. [arXiv:2602.03786](https://arxiv.org/abs/2602.03786), first submitted 3 February 2026.

**Peer-reviewed** · abstract and publication metadata

A central orchestrator creates specialized executors as work unfolds. It combines a task, tools, context and model at each step and examines the performance and cost trade-off. The authors report a gain over their strongest baseline across the evaluated tasks.

*Senet.* This is a close C2 comparator. Adaptive delegation and model choice already appear together. The remaining question is what durable revision history and dependency invalidation add beyond per-step context.

### BEST-Route

[**BEST-Route: Adaptive LLM Routing with Test-Time Optimal Compute**](https://proceedings.mlr.press/v267/ding25d.html). Dujian Ding, Ankur Mallick, Shaokun Zhang, Chi Wang, Daniel Madrigal, Mirian Del Carmen Hipolito Garcia, Menglin Xia, Laks V. S. Lakshmanan, Qingyun Wu, Victor Rühle. ICML 2025, PMLR 267, pp. 13870–13884. [arXiv:2506.22716](https://arxiv.org/abs/2506.22716).

**Peer-reviewed** · abstract and publication metadata

The router chooses both a model and the number of responses to sample based on difficulty and a quality threshold. The authors report cost savings with limited performance loss on their datasets.

*Senet.* G5 already has a joint model and compute comparator. Sampling several responses to one query leaves unresolved whether spending more effort on an upstream edit reduces later repair work.

### Cost-aware contrastive routing

[**Cost-Aware Contrastive Routing for LLMs**](https://proceedings.neurips.cc/paper_files/paper/2025/hash/e46eb6403af68506331f941282d838aa-Abstract-Conference.html). Reza Shirkavand, Shangqian Gao, Peiran Yu, Heng Huang. NeurIPS 2025, volume 38. [DOI 10.52202/085713-5202](https://doi.org/10.52202/085713-5202) · [arXiv:2508.12491](https://arxiv.org/abs/2508.12491).

**Peer-reviewed** · abstract and publication metadata

The authors learn a shared representation of prompts and models, then use nearest neighbors to select an accurate, lower-cost model. They report improved cost and accuracy trade-offs and transfer to previously unseen models.

*Senet.* This is a model-only comparator for G3 and G5. A changing pool of models differs from a changing repository. The match to the requested word “Contractive” remains unverified.

## D5

**Dynamic planning and replanning**

### PairCoder

[**A Pair Programming Framework for Code Generation via Multi-Plan Exploration and Feedback-Driven Refinement**](https://conf.researchr.org/details/ase-2024/ase-2024-research/106/A-Pair-Programming-Framework-for-Code-Generation-via-Multi-Plan-Exploration-and-Feedb). Huan Zhang, Wei Cheng, Yuhan Wu, Wei Hu. ASE 2024, research track. [arXiv:2409.05001](https://arxiv.org/abs/2409.05001).

**Peer-reviewed** · abstract and publication metadata

A navigator proposes and selects plans while a driver implements and tests them. Execution feedback guides the next attempt. The authors report higher code-generation accuracy than direct prompting.

*Senet.* This anticipates multi-plan exploration and G6 feedback. Switching plans after a failing test does not show which work remains valid after a dependency changes under C3.

### SWE-Shift

**SWE-Shift: Evaluating Coding Agents in Evolving Workspaces**. Victor Shea-Jay Huang, Rongqing Li, Zhangyue Yin, Kelong Mao, Yaqi Zhao, Xinyuan Wang, Yao Yin, Lirui Luo, Renrui Zhang, Hongsheng Li. [arXiv:2610.32196](https://arxiv.org/abs/2610.32196), 23 October 2026.

**Preprint** · abstract and publication metadata

The benchmark examines changes during execution. A saved workspace and history yield paired continuations with and without an intervention. Checks include retaining still-valid work and refreshing evidence. The authors report poorer performance under intervention for all systems they tested.

*Senet.* This directly motivates C3 and C4. Measuring recovery after a disturbance cannot on its own identify whether dependency analysis or a general restart caused recovery. PairCoder provides an adjacent example of revising plans during execution.

## D6

**Continuous software evolution**

### Self-Evolving Coding Agents

**Self-Evolving Coding Agents**. Hao Zhou, Haichuan Hu, Tianyu Luo, Ye Shang, Chunrong Fang, Zhenyu Chen, Liang Xiao, Quanjun Zhang. [arXiv:2608.03392](https://arxiv.org/abs/2608.03392), first submitted 4 August 2026, revised 24 September 2026.

**Preprint** · abstract and publication metadata

This survey organizes how coding agents adapt by what changes, when updates occur and which feedback drives them. It discusses memory, tools, workflows and the reliability of feedback.

*Senet.* C2 could reuse evidence of earlier failures. Changes to the agent itself would complicate attribution to project state, so G6 must distinguish learning a policy from updating facts.

### SWE-Milestone

[**SWE-Milestone: Evaluating AI Agents on Continuous Software Evolution**](https://proceedings.mlr.press/v306/deng26d.html). Gangda Deng, Zhaoling Chen, Zhongming Yu, Haoyang Fan, Yuhong Liu, Yuxin Yang, Dhruv Parikh, Rajgopal Kannan, Le Cong, Mengdi Wang, Qian Zhang, Viktor Prasanna, Xiangru Tang, Xingyao Wang. ICML 2026, PMLR 306, pp. 23853–23890. [arXiv:2603.13428](https://arxiv.org/abs/2603.13428).

**Peer-reviewed** · abstract and publication metadata

DeepCommit reconstructs dependency graphs of executable milestones from commit histories. The benchmark follows agents through successive goals to study accumulated failures. The authors report worse performance on continuous sequences than on isolated tasks.

*Senet.* This overlaps G2 and C4 and motivates testing preservation across tasks. Reconstructing a milestone graph with historical evidence differs from inferring dependencies using only information available at decision time.

### FeatureLoop

**Benchmarking Coding Agents under Evolving Requirements**. Jia Feng, Alyssa Wu, Cuiyun Gao, Yunlong Wang, Songyuanyi Lu, Zhichao Hu. [arXiv:2610.35488](https://arxiv.org/abs/2610.35488), first submitted 26 October 2026, revised 29 October 2026. FeatureLoop is the benchmark name in the revised abstract.

**Preprint** · abstract and publication metadata

The authors separate feedback that changes the request from feedback reporting unmet requirements. Cumulative executable checks follow additions, corrections and regressions in the same workspace. The authors identify failed repairs and regressions across rounds.

*Senet.* C3 and C4 need this distinction to interpret repeated work. Cumulative checks reveal lost behavior but cannot by themselves explain why the planner retained a stale assumption.

## D7

**Benchmarking and evaluation**

### SWE-bench

[**SWE-bench: Can Language Models Resolve Real-World GitHub Issues?**](https://www.swebench.com/). Carlos E. Jimenez, John Yang, Alexander Wettig, Shunyu Yao, Kexin Pei, Ofir Press, Karthik Narasimhan. ICLR 2024. [arXiv:2310.06770](https://arxiv.org/abs/2310.06770), first submitted 10 October 2023.

**Peer-reviewed** · arXiv abstract and conference metadata

The authors construct issue-resolution tasks from real repositories and pull requests, assessing whether a model can produce a working change. The initial evaluation found that models resolved only a small subset of issues.

*Senet.* This is a possible single-issue reference for C4. Independent issue outcomes do not establish retention of earlier behavior across a sequence. The original paper and later leaderboard variants must be distinguished.

## D8

**Repository generation and hierarchical sketching**

### CodeS

[**CodeS: Natural Language to Code Repository via Multi-Layer Sketch**](https://doi.org/10.1145/3768577). Daoguang Zan, Ailun Yu, Wei Liu, Dong Chen, Bo Shen, Yafen Yao, Wei Li, Xiaolin Chen, Yongshun Gong, Bei Guan, Zhiguang Yang, Yongji Wang, Li-Zhen Cui, Qianxiang Wang. ACM Transactions on Software Engineering and Methodology 35(7), article 174 (2026). [DBLP record](https://dblp.dagstuhl.de/rec/journals/tosem/ZanYLCSYLCGGYWCW26.html). [arXiv:2403.16443](https://arxiv.org/abs/2403.16443).

**Peer-reviewed** · arXiv abstract and journal metadata

The authors generate a directory layout, sketch each file and fill in function bodies. They assess the resulting repositories through a benchmark and user feedback and report benefits for repository generation.

*Senet.* Hierarchical sketching already has a precedent. G1 and G2 ask how a sketch inferred from an existing repository could remain accurate across edits. The publication byline above differs from the preprint used for the method summary.

### NL2Repo-Bench

[**NL2Repo-Bench: Towards Long-Horizon Repository Generation Evaluation of Coding Agents**](https://proceedings.mlr.press/v306/ding26j.html). Jingzhe Ding, Shengda Long, Changxin Pu, Ge Zhang, Zhou Huan, Hongwan Gao, Xiang Gao, Chao He, Yue Hou, Fei Hu, Zhaojian Li, Weiran Shi, Zaiyuan Wang, Daoguang Zan, Chenchen Zhang, Xiaoxu Zhang, Chen Qizhi, Xianfu Cheng, Bo Deng, Qingshui Gu, Kai Hua, Juntao Lin, Pai Liu, Mingchen Li, Minghao Li, Xuanguang Pan, Zifan Peng, Yujia Qin, Yong Shan, Zhewen Tan, Haoran Wang, Zihan Wang, Weihao Xie, Yishuo Yuan, Jiayu Zhang, Yunfei Zhao, He Zhu, Liya Zhu, Chenyang Zou, Ming Ding, Jianpeng Jiao, Jiaheng Liu, Minghao Liu, Qian Liu, Chongyang Tao, Jian Yang, Tong Yang, Zhaoxiang Zhang, Xinjie Chen, Wenhao Huang. ICML 2026, PMLR 306, pp. 25035–25054. [arXiv:2512.12730](https://arxiv.org/abs/2512.12730), first submitted 14 December 2025. The proceedings byline differs from the preprint and is used here.

**Peer-reviewed** · abstract and publication metadata

The benchmark asks agents to build installable Python libraries from natural-language requirements in an empty workspace. Tests probe whether generated components work together over a long task. The authors identify early termination and inconsistent cross-file dependencies as failure modes.

*Senet.* Long-horizon coherence is relevant to C4 and the future factory vision. Starting without an existing project makes NL2Repo exploratory under the [initial scope](../02-requirements/scope-and-constraints.md).

### NL2Repo-Pro

**NL2Repo-Pro: Benchmarking Multilingual Production-Scale Library Development Feature by Feature**. Heli Qi, Minghao Liu, Jiarui Liu, Jingzhe Ding, Qingcheng Zeng, Kefan Yu, Weijia Zhang, Yunze Xiao, Yuchen Wu, Bing Zhao, Jen-Tse Huang, Stephen Huang, Zhijing Jin, Eli Cheung, Mona Diab, Weihao Xuan. [arXiv:2611.38050](https://arxiv.org/abs/2611.38050), first submitted 25 November 2026, revised 21 December 2026.

**Preprint** · abstract and publication metadata

Agents build libraries from specifications arranged in feature dependency layers across multiple languages. A feature is accepted only when all tests directly exercising it pass. The authors show that high aggregate test success can conceal incomplete features.

*Senet.* This connects D8 generation to D10 validity and G7 traceability. Feature acceptance could inform future C4 comparisons. Generating a new library does not test the preservation of an existing one.

## D9

**Agent lifecycle, tool integration, MCP and security**

### Engineering the agents

**Software Engineering for LLM-Based Agents: A Lifecycle-Oriented Survey**. Yifei Ge, Yalin Feng, Weisong Sun, Junjie Shi, Zhenpeng Chen, Chunrong Fang, Zhihong Zhao, Zhenyu Chen, Yang Liu, Zhi Jin. [arXiv:2611.23260](https://arxiv.org/abs/2611.23260), 3 October 2026.

**Preprint** · abstract and publication metadata

Ge and colleagues organize agent engineering research from requirements and design through integration, assurance and maintenance. They identify changes in prompts, models and interfaces as possible sources of behavior changes.

*Senet.* This frames G8 and C4 from the system maintainer’s perspective. It motivates separating changes to the agent from changes to the target repository. The survey does not measure C2’s effect.

### MCP governance

[**Model Context Protocol (MCP): Landscape, Security Threats, and Future Research Directions**](https://conf.researchr.org/details/fse-2026/fse-2026-journal-first/37/Model-Context-Protocol-MCP-Landscape-Security-Threats-and-Future-Research-Direct). Xinyi Hou, Yanjie Zhao, Shenao Wang, Haoyu Wang. ACM Transactions on Software Engineering and Methodology 35(10), article 302 (2026). [DOI 10.1145/3796519](https://doi.org/10.1145/3796519) · [DBLP record](https://dblp1.uni-trier.de/rec/journals/tosem/HouZWW26.html) · [arXiv:2503.23278](https://arxiv.org/abs/2503.23278).

**Peer-reviewed** · author abstract and journal metadata

Hou and colleagues organize security and privacy risks across the server lifecycle, examine cases and propose safeguards for different stages. They identify trust boundaries as a recurring issue for integrating tools.

*Senet.* G8 overlaps with tool governance. C2 must respect existing permissions even when it changes assignments. The taxonomy does not validate a Senet security design or establish a need to adopt MCP.

## D10

**Artifact validity, verification and quality assurance**

### Artifact validity

[**Artifact validity under varying agent configurations in LLM-assisted software development: A comparative analysis**](https://www.sciencedirect.com/science/article/abs/pii/S095058492600011X). [Dae-Kyoo Kim](https://dblp1.uni-trier.de/pid/k/DaeKyooKim.html). Information and Software Technology 192, 108022 (April 2026). [DOI 10.1016/j.infsof.2026.108022](https://doi.org/10.1016/j.infsof.2026.108022).

**Peer-reviewed** · abstract and publication metadata

Kim holds the underlying model constant and compares task specialists, phase specialists and generalists. Structural and semantic checks cover artifacts from requirements through testing. No configuration consistently leads across the studied tasks and domains.

*Senet.* This directly overlaps G3 and C4. A change in artifact validity may reflect role design. The study leaves open whether project history improves allocation and whether evidence remains valid across revisions.

[Project Overview](README.md) · [Research gap analysis](research-gap-analysis.md)
