---
title: Related Work
---

# Related Work

**Targeted literature map · Iteration 3.8 · Sources checked 26 December 2026.** This selection follows fourteen candidate works across seven domains. It is not a systematic literature review. Inclusion reflects relevance to the [research questions](../02-requirements/research-requirements.md), with no exhaustive search, quality ranking or independent replication.

**Evidence basis for every entry** is the linked **abstract and publication metadata**. No assessment relies on full-text review. Titles, bylines and venues follow the identified publication where available. Dates distinguish publication years from first arXiv submissions. For preprints, subsequent peer-reviewed publication is **Unknown**. Objectives and methods summarize the authors’ accounts. Each *Senet* paragraph and the matrix are **Inferred** judgments about overlap and limits. An unmentioned capability may appear in the full text.

## Qualitative coverage

**F** indicates a focus of the abstract, **R** a related mechanism or setting, and **—** insufficient evidence in the abstract. The labels describe topics only. State includes repository representations, allocation includes model choice, and evolution means successive or interrupted project changes. Agent self-improvement alone does not imply project evolution.

| Work | State | Coordination | Allocation | Change recovery | Evolution | Evaluation |
| --- | --- | --- | --- | --- | --- | --- |
| SWE-agent | R | — | — | — | — | F |
| Agentless | R | — | — | — | — | F |
| OpenHands | — | F | — | — | — | F |
| He, Treude and Lo | — | F | — | — | — | R |
| RepoGraph | F | — | — | — | — | R |
| RepoTrace | F | — | — | R | F | R |
| RouteLLM | — | — | F | — | — | R |
| AOrchestra | R | F | F | — | — | R |
| SWE-Shift | R | — | — | F | F | F |
| Self-Evolving Coding Agents | R | R | — | R | R | R |
| SWE-Milestone | R | — | — | R | F | F |
| FeatureLoop | R | — | — | F | F | F |
| SWE-bench | R | — | — | — | — | F |
| NL2Repo-Bench | R | — | — | — | — | F |

## 1. Agentic software engineering

### SWE-agent

[**SWE-agent: Agent-Computer Interfaces Enable Automated Software Engineering**](https://proceedings.neurips.cc/paper_files/paper/2024/hash/5a7c947568c1b1328ccc5230172e1e7c-Abstract-Conference.html). John Yang, Carlos E. Jimenez, Alexander Wettig, Kilian Lieret, Shunyu Yao, Karthik Narasimhan, Ofir Press. NeurIPS 2024, volume 37. [arXiv:2405.15793](https://arxiv.org/abs/2405.15793), first submitted 6 May 2024.

To study how an agent’s interface affects software repair, the authors provide specialized navigation, editing and execution tools and evaluate issue resolution and program repair.

*Senet.* This is a candidate execution baseline for C4. A better editing interface can explain a gain attributed to orchestration. The comparison does not isolate cross-revision state reuse.

### Agentless

[**Demystifying LLM-based Software Engineering Agents**](https://conf.researchr.org/details/fse-2025/fse-2025-research-papers/85/Demystifying-LLM-based-Software-Engineering-Agents). Chunqiu Steven Xia, Yinlin Deng, Soren Dunn, Lingming Zhang. FSE 2025 research track, June 2025. [arXiv:2407.01489](https://arxiv.org/abs/2407.01489), first submitted 1 July 2024 under the title *Agentless: Demystifying LLM-based Software Engineering Agents*.

The authors ask how much autonomy issue resolution needs. They localize the fault, generate repairs and validate candidate patches in fixed phases, then examine the quality of benchmark issues.

*Senet.* A staged alternative challenges the need for C2 and provides a simple comparator for C4. It leaves open when a new revision should invalidate an earlier phase.

### OpenHands

[**OpenHands: An Open Platform for AI Software Developers as Generalist Agents**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/a4b6ad6b48850c0c331d1259fc66a69c-Abstract-Conference.html). Xingyao Wang, Boxuan Li, Yufan Song, Frank F Xu, Xiangru Tang, Mingchen Zhuge, Jiayi Pan, Yueqi Song, Bowen Li, Jaskirat Singh, Hoang Tran, Fuqiang Li, Ren Ma, Mingzhang Zheng, Bill Qian, Daniel Shao, Niklas Muennighoff, Yizhe Zhang, Binyuan Hui, Junyang Lin, Robert Brennan, Hao Peng, Heng Ji, Graham Neubig. ICLR 2025. [arXiv:2407.16741](https://arxiv.org/abs/2407.16741), first submitted 23 July 2024.

The platform supports software agents through execution environments, agent coordination and shared evaluation tasks. The authors compare agents across software engineering and other tasks.

*Senet.* C2 and C4 overlap with coordination and evaluation support. Platform breadth alone cannot attribute performance to a particular allocation policy. The publication and the current [product comparison](competitor-analysis.md) describe different snapshots.

## 2. Multi-agent orchestration

### Review by He, Treude and Lo

[**LLM-Based Multi-Agent Systems for Software Engineering: Literature Review, Vision, and the Road Ahead**](https://ink.library.smu.edu.sg/sis_research/10487/). Junda He, Christoph Treude and David Lo. ACM Transactions on Software Engineering and Methodology 34(5), July 2025, pp. 1–30. [DOI 10.1145/3712003](https://doi.org/10.1145/3712003). [arXiv:2404.04834](https://arxiv.org/abs/2404.04834), first submitted 7 April 2024.

The authors map collaboration across SDLC activities through a systematic review and two case studies, then identify questions about agent capabilities and cooperation.

*Senet.* The taxonomy helps situate C2 within broader lifecycle coordination. A review agenda cannot establish that a particular combination of mechanisms is novel, especially against later work.

## 3. Repository and project intelligence

### RepoGraph

[**RepoGraph: Enhancing AI Software Engineering with Repository-level Code Graph**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/4a4a3c197deac042461c677219efd36c-Abstract-Conference.html). Siru Ouyang, Wenhao Yu, Kaixin Ma, Zilin Xiao, Zhihan Zhang, Mengzhao Jia, Jiawei Han, Hongming Zhang, Dong Yu. ICLR 2025. [arXiv:2410.14684](https://arxiv.org/abs/2410.14684), first submitted 3 October 2024.

RepoGraph uses a code graph to guide repository navigation. The authors add it to multiple approaches and assess issue resolution and cross-file completion.

*Senet.* C1 shares the use of structure to find relevant code. Navigation gains leave open how graph evidence should expire after changes or affect agent selection.

### RepoTrace

**RepoTrace: Improving Requirement Tracing in Multi-Round Agent Interactions**. Huanyu Liu, Yezheng Cheng, Jinliang You, Tianxiao Huang, Linyu Li, Zheng Fang, Peng Cao, Ge Li. Preprint [arXiv:2610.35333](https://arxiv.org/abs/2610.35333), 26 October 2026.

The authors analyze trajectories for loss of requirement focus. They combine structural and semantic information to associate requirements with code and supply those associations during repeated edits.

*Senet.* This directly overlaps C1 and G7. A stronger question is whether a changed link should reopen tasks under C3. Requirement localization alone cannot resolve that decision.

## 4. Adaptive agent and model selection

### RouteLLM

[**RouteLLM: Learning to Route LLMs from Preference Data**](https://proceedings.iclr.cc/paper_files/paper/2025/hash/5503a7c69d48a2f86fc00b3dc09de686-Abstract-Conference.html). Isaac Ong, Amjad Almahairi, Vincent Wu, Wei-Lin Chiang, Tianhao Wu, Joseph E Gonzalez, M Kadous, Ion Stoica. ICLR 2025. [arXiv:2406.18665](https://arxiv.org/abs/2406.18665), first submitted 26 June 2024. The arXiv record uses *with Preference Data*.

To reduce inference expense while retaining answer quality, the authors learn to choose between two models using preference examples and augmented data.

*Senet.* This supplies a model-only comparison for C2. Routing a request leaves open how to choose the worker, account for downstream dependencies or price a failed repair.

### AOrchestra

[**AOrchestra: Automating Sub-Agent Creation for Agentic Orchestration**](https://proceedings.mlr.press/v306/ruan26e.html). Jianhao Ruan, Zhihao Xu, Yiran Peng, Fashen Ren, Zhaoyang Yu, Xinbing Liang, Jinyu Xiang, Yongru Chen, Bang Liu, Chenglin Wu, Yuyu Luo, Jiayi Zhang. ICML 2026, PMLR 306, pp. 106017–106040. [arXiv:2602.03786](https://arxiv.org/abs/2602.03786), first submitted 3 February 2026.

A central orchestrator creates specialized executors as work unfolds. It combines a task, tools, context and model at each step and examines the performance and cost trade-off.

*Senet.* This is a close C2 comparator. Adaptive delegation and model choice already appear together. The remaining question is what durable revision history and dependency invalidation add beyond per-step context.

## 5. Dynamic planning and replanning

### SWE-Shift

**SWE-Shift: Evaluating Coding Agents in Evolving Workspaces**. Victor Shea-Jay Huang, Rongqing Li, Zhangyue Yin, Kelong Mao, Yaqi Zhao, Xinyuan Wang, Yao Yin, Lirui Luo, Renrui Zhang, Hongsheng Li. Preprint [arXiv:2610.32196](https://arxiv.org/abs/2610.32196), 23 October 2026.

The benchmark examines changes during execution. A saved workspace and history yield paired continuations with and without an intervention. Checks include retaining still-valid work and refreshing evidence.

*Senet.* This directly motivates C3 and C4. Measuring recovery after a disturbance cannot on its own identify whether dependency analysis or a general restart caused recovery. AOrchestra supplies an adjacent dynamic delegation mechanism. A survey of replanning algorithms remains open.

## 6. Continuous software evolution

### Self-Evolving Coding Agents

**Self-Evolving Coding Agents**. Hao Zhou, Haichuan Hu, Tianyu Luo, Ye Shang, Chunrong Fang, Zhenyu Chen, Liang Xiao, Quanjun Zhang. Preprint [arXiv:2608.03392](https://arxiv.org/abs/2608.03392), first submitted 4 August 2026, revised 24 September 2026.

This survey organizes how coding agents adapt by what changes, when updates occur and which feedback drives them. It discusses memory, tools, workflows and the reliability of feedback.

*Senet.* C2 could reuse evidence of earlier failures. Changes to the agent itself would complicate attribution to project state, so G6 must distinguish learning a policy from updating facts.

### SWE-Milestone

[**SWE-Milestone: Evaluating AI Agents on Continuous Software Evolution**](https://proceedings.mlr.press/v306/deng26d.html). Gangda Deng, Zhaoling Chen, Zhongming Yu, Haoyang Fan, Yuhong Liu, Yuxin Yang, Dhruv Parikh, Rajgopal Kannan, Le Cong, Mengdi Wang, Qian Zhang, Viktor Prasanna, Xiangru Tang, Xingyao Wang. ICML 2026, PMLR 306, pp. 23853–23890.

DeepCommit reconstructs dependency graphs of executable milestones from commit histories. The benchmark follows agents through successive goals to study accumulated failures.

*Senet.* This overlaps G2 and C4 and motivates testing preservation across tasks. Reconstructing a milestone graph with historical evidence differs from inferring dependencies using only information available at decision time.

### FeatureLoop

**Benchmarking Coding Agents under Evolving Requirements**. Jia Feng, Alyssa Wu, Cuiyun Gao, Yunlong Wang, Songyuanyi Lu, Zhichao Hu. Preprint [arXiv:2610.35488](https://arxiv.org/abs/2610.35488), first submitted 26 October 2026, revised 29 October 2026. FeatureLoop is the benchmark name in the revised abstract.

The authors separate feedback that changes the request from feedback reporting unmet requirements. Cumulative executable checks follow additions, corrections and regressions in the same workspace.

*Senet.* C3 and C4 need this distinction to interpret repeated work. Cumulative checks reveal lost behavior but cannot by themselves explain why the planner retained a stale assumption.

## 7. Benchmarking and evaluation

### SWE-bench

[**SWE-bench: Can Language Models Resolve Real-World GitHub Issues?**](https://www.swebench.com/). Carlos E. Jimenez, John Yang, Alexander Wettig, Shunyu Yao, Kexin Pei, Ofir Press, Karthik Narasimhan. ICLR 2024. [arXiv:2310.06770](https://arxiv.org/abs/2310.06770), first submitted 10 October 2023.

The authors construct issue-resolution tasks from real repositories and pull requests, assessing whether a model can produce a working change.

*Senet.* This is a possible single-issue reference for C4. Independent issue outcomes do not establish retention of earlier behavior across a sequence. The original paper and later leaderboard variants must be distinguished.

### NL2Repo-Bench

[**NL2Repo-Bench: Towards Long-Horizon Repository Generation Evaluation of Coding Agents**](https://proceedings.mlr.press/v306/ding26j.html). Jingzhe Ding, Shengda Long, Changxin Pu, Ge Zhang, Zhou Huan, Hongwan Gao, Xiang Gao, Chao He, Yue Hou, Fei Hu, Zhaojian Li, Weiran Shi, Zaiyuan Wang, Daoguang Zan, Chenchen Zhang, Xiaoxu Zhang, Chen Qizhi, Xianfu Cheng, Bo Deng, Qingshui Gu, Kai Hua, Juntao Lin, Pai Liu, Mingchen Li, Minghao Li, Xuanguang Pan, Zifan Peng, Yujia Qin, Yong Shan, Zhewen Tan, Haoran Wang, Zihan Wang, Weihao Xie, Yishuo Yuan, Jiayu Zhang, Yunfei Zhao, He Zhu, Liya Zhu, Chenyang Zou, Ming Ding, Jianpeng Jiao, Jiaheng Liu, Minghao Liu, Qian Liu, Chongyang Tao, Jian Yang, Tong Yang, Zhaoxiang Zhang, Xinjie Chen, Wenhao Huang. ICML 2026, PMLR 306, pp. 25035–25054. [arXiv:2512.12730](https://arxiv.org/abs/2512.12730), first submitted 14 December 2025. The proceedings byline differs from the preprint and is used here.

The benchmark asks agents to build installable Python libraries from natural-language requirements in an empty workspace. Tests probe whether generated components work together over a long task.

*Senet.* Long-horizon coherence is relevant to C4 and the future factory vision. Starting without an existing project makes NL2Repo exploratory under the [initial scope](../02-requirements/scope-and-constraints.md).

[Project Overview](README.md) · [Research gap analysis](research-gap-analysis.md)
