# Presentation Scripts — Group 17
**Paper:** Large Language Model-Based Agents for Software Engineering: A Survey
**Deck:** `17-Large Language Model-Based Agents for Software Engineering.pptx` (17 slides)
**Target time:** ~15 minutes (slides 1–15), slides 16–17 for wrap-up / Q&A

---

## Quick memory card (one cue per slide)

| # | Slide | Time | One-line cue |
|---|-------|------|--------------|
| 1 | Title | 0:00–0:30 | Who, what, how long |
| 2 | What & How | 0:30–1:30 | 124 papers · 2 lenses · 8 task areas |
| 3 | Introduction | 1:30–2:30 | Static LLM → agent (perceive + act + iterate) |
| 4 | Background | 2:30–3:30 | 4 components + multi-agent + human-agent |
| 5 | Methodology | 3:30–4:40 | 57 searches → 10,362 hits → 67 → +41 → +16 = 124 |
| 6 | SE overview | 4:40–5:30 | 6 individual + 2 end-to-end |
| 7 | SE I | 5:30–6:50 | RE (role-play / SpecGen) + code gen (plan-generate-refine) |
| 8 | SE II | 6:50–8:05 | Static checking + testing (correct + sufficient) |
| 9 | SE III | 8:05–9:15 | Debugging (localize → repair) + IT ops (alert → RCA) |
| 10 | SE IV | 9:15–10:25 | Complete program + GitHub issue → patch |
| 11 | Agent I | 10:25–11:30 | Planning 4 axes + memory 4 axes |
| 12 | Agent II | 11:30–12:30 | Perception · tools · foundation LLM |
| 13 | Multi/human | 12:30–13:20 | 59.7% multi-agent + 4 human phases |
| 14 | Opportunities | 13:20–14:20 | Metrics/benchmarks first + future directions |
| 15 | Discussion | 14:20–15:10 | Agents > LLM; caveats; maturity vs open areas |
| 16 | Key terms | 15:10–15:30 | Optional reference; don't read aloud |
| 17 | Thank you | Q&A | Invite questions |

---

## Slide 1 — Title

**English script**
Good morning everyone. Today our group will present a survey titled "Large Language Model-Based Agents for Software Engineering." It is a comprehensive review of 124 papers by Liu and colleagues from Fudan University, NTU and UIUC. In the next fifteen minutes, I will explain why agents matter for software engineering, how the survey organizes the field, and what the open challenges are.

**中文提示**：开场 30 秒：自我介绍 + 论文标题 + 124 篇综述 + 今天讲什么。

---

## Slide 2 — What & How: Reading This Survey

**English script**
This slide gives you the map of the talk. The survey collects 124 papers — that is the number of papers it surveyed, not the number of references — and it reads them through two perspectives. First, the SE perspective: how agents are applied to software engineering tasks. Second, the agent perspective: how agents themselves are designed. Along the SE life cycle the paper covers eight task areas: six individual tasks, and two end-to-end activities. The left box explains what the paper is: it is a survey, not a new algorithm, and it only includes agents that iteratively perceive and act on the environment. The right box is the roadmap of the paper's eight sections.

**中文提示**：强调两个“8”不是一回事：8 SE task areas（第 4 节的 8 类任务）vs 8 sections（论文 8 个章节）。124 = 被综述的论文数。

---

## Slide 3 — Why LLM-Based Agents for Software Engineering?

**English script**
Why do we need LLM-based agents? Large language models are already used in software engineering for code generation, testing, debugging and program improvement. But a standalone LLM is static: it takes text in and produces text out. It cannot perceive a changing environment, and it cannot act on it, so hallucination and non-determinism make one-shot outputs fragile. An AI agent is an autonomous entity that perceives and acts on its environment to reach a goal. An LLM-based agent puts the LLM at the center as the controller and adds tools and external resources. This gives wider versatility, multi-agent collaboration and human-in-the-loop interaction. The right panel lists this survey's contributions: comprehensive coverage of 124 papers, a dual taxonomy, open problems, and practical value.

**中文提示**：核心对比：独立 LLM（静态、一次性） vs LLM-based agent（感知+行动+迭代）。

---

## Slide 4 — The Basic Framework of LLM-Based Agents

**English script**
Before going into the tasks, here is the basic framework. An LLM-based agent has four core components. Planning decomposes a complex task into sub-tasks and schedules them; the plan can be initial or adjusted from feedback. Memory records thoughts, actions and observations, and decides how to represent and retrieve them. Perception receives multi-modal input from the environment — text, images and audio. Action executes concrete steps, especially by controlling external tools. You can think of planning and memory as the brain, and perception and action as the senses and hands. On top of a single agent, there are two advanced forms: multi-agent systems, where agents take distinct roles and cooperate or compete; and human-agent coordination, where people give instructions and feedback and work together with agents.

**中文提示**：四大组件：Planning、Memory、Perception、Action（大脑 + 感官手脚）；进阶：多智能体、人机协同。

---

## Slide 5 — How the 124 Papers Were Collected

**English script**
Now, how did the authors collect the 124 papers? It was a three-step process. First, a keyword search on DBLP. They ran 57 searches — the combination of three agent synonyms and nineteen SE keywords — and got 10,362 hits. After manual screening, that gave 67 relevant papers. Second, snowballing: backward and forward citation chasing added 41 papers, bringing the total to 108. Third, author feedback: they contacted 321 authors and received 36 valid responses, which added 16 more papers, for a final total of 124. The scope covers all SE tasks along the life cycle, not just coding, and the key requirement is that the agent must iteratively interact with the environment. Single-pass LLM workflows and non-LLM agents were excluded. About 75 percent of the papers are peer-reviewed.

**中文提示**：数字顺序已按流程：57 → 10,362 → 321 → 124；记忆点 67 + 41 + 16 = 124。

---

## Slide 6 — Mapping Agents Across the Software Life Cycle

**English script**
Now we enter the SE perspective. The survey maps agents across the software life cycle into two groups. On the left are six individual tasks: requirements engineering, code generation, static code checking, testing, debugging, and IT operations. On the right are two end-to-end activities: end-to-end development, which goes from requirements through design and code to quality assurance, and end-to-end maintenance, which goes from understanding an issue to localizing, patching and verifying. The key observation is at the bottom: most agents target individual tasks, especially code generation and quality assurance, while a smaller but growing number tackle the end-to-end process. From the next slide on, I will cover these eight task areas in four pairs.

**中文提示**：先给全景图，预告后面 4 页成对讲 8 个任务领域。

---

## Slide 7 — SE Tasks I: Requirements Engineering & Code Generation

**English script**
The first pair is requirements engineering and code generation. In requirements engineering, there are two strategies. One is multi-agent role-play: agents simulate a real requirements team — users, stakeholders, requirements engineers, modelers, checkers and documenters — as in Elicitron and MARE. The other is a tool-enhanced single agent: SpecGen pairs an LLM with the OpenJML verifier and iteratively refines formal specifications. Its reported improvements are about 16 percent over pure LLM generation, 47 percent over Houdini, and 54 percent over Daikon. In code generation, the core shift is from one-shot generation to a plan-generate-refine loop. Plans can be natural language, pseudocode, intermediate code or a code skeleton; chain-of-thought is the common prompt strategy; and refinement uses model, tool, human or hybrid feedback. The challenges at the bottom are vague requirements and the cost and unreliability of feedback.

**中文提示**：RE 两条路线（多智能体角色扮演 vs 单智能体+工具）；Code Gen 核心口诀 plan → generate → refine。

---

## Slide 8 — SE Tasks II: Static Code Checking & Testing

**English script**
The second pair is static code checking and testing. Static code checking examines code without running it. Agents plug in analyzers such as CodeQL and UBITect, take roles like detector, validator and ranker, and use co-inspection — for example, GPTLens lets a developer agent and a tester agent debate to reach consensus. This adds tool invocation, cross-checking and a validation stage, so it reduces false positives. Testing requires tests that are both correct and sufficient. For unit tests, agents aim to reduce compilation and runtime errors, raise coverage and improve fault detection. For system and GUI tests, they combine screenshots with the view hierarchy, as in XUAT-Copilot, AXNav and VisionDroid. The challenges are project-level context and shallow integration with existing analysis and testing tools.

**中文提示**：静态检查 = 不运行代码；测试 = correct + sufficient（单元测试三方向 + 系统测试截图+视图层级）。

---

## Slide 9 — SE Tasks III: Debugging & IT Operations

**English script**
The third pair is debugging and IT operations. Debugging has two phases: fault localization finds the buggy statements or methods, and program repair generates a patch. Unified debugging connects the two in both directions. Agents are useful because they can inspect the repository, run tests and read error output, so their reasoning is grounded in tool feedback. The challenges are heavy reliance on failing tests, tool overhead and inconsistency, and high cost — AutoSD is about five times slower than a standalone LLM — and generated patches are only plausible, so humans still need to verify semantics. IT operations routes an alert to a controller, which dispatches expert agents to analyze the root cause using logs, metrics and documentation. They coordinate through three voting strategies. The challenges are heterogeneous multi-dimensional data and efficient planning over long exploration.

**中文提示**：Debugging = 定位 + 修复（AutoSD 慢 5 倍；补丁需人工验证）；IT Ops = 告警→专家智能体根因分析（三种投票）。

---

## Slide 10 — SE Tasks IV: End-to-End Development & Maintenance

**English script**
The fourth pair is end-to-end development and maintenance. Development agents generate a complete program from requirements. They adapt classic process models — Waterfall is the most popular, and Agile methods include TDD and Scrum. Interestingly, Scrum performs best and most stably, followed by TDD. Development agents mirror a real team with roles such as manager, architect, developer and tester, collaborating vertically and horizontally, as in ChatDev and MetaGPT. Maintenance agents resolve real GitHub issues through issue localization, patch generation and patch verification, with optional steps such as reproduction and ranking. Systems like SWE-agent, AutoCodeRover and Agentless are evaluated on SWE-bench Lite by resolve rate. The challenges are mostly linear workflows and narrow domains in development, and unstructured issues, hard reproduction and weak verification in maintenance.

**中文提示**：E2E Dev = 虚拟团队 + 流程模型（Scrum 最好）；E2E Maint = GitHub issue → 定位→补丁→验证，SWE-bench Lite。

---

## Slide 11 — Inside the Agent: Planning and Memory

**English script**
Now we switch to the agent perspective, starting with planning and memory. Planning has four design axes. First, the number of planners: a single planner is cheaper but more prone to hallucination; multiple planners correct each other but cost more. Second, the number of turns: single-turn planning versus multi-turn ReAct-style planning that reacts to environmental feedback. Third, the number of paths: single-path versus multi-path with trial and error. Fourth, the representation: natural language, semi-structured JSON, or graphs. The challenges are hallucinated steps, limited reliability on complex tasks, and no fine-grained evaluation of planning itself. Memory is classified by duration — short-term working memory versus long-term experience — by content, ownership, and format. Its purpose is to keep coherence across long, iterative SE workflows.

**中文提示**：Planning 四问：几个 planner / 几轮 / 几条路径 / 什么表示；Memory：时长、内容、归属、格式。

---

## Slide 12 — Perception, Action and the Foundation Model

**English script**
This slide covers perception, action and the foundation model. For perception, textual input is dominant in software engineering: natural language plus source code. Visual input is used in GUI testing, where UML and UI screenshots are combined with the view hierarchy. For action, agents use tools: web and knowledge-base search with RAG, static analysis such as ASTs, control-flow graphs and call graphs, and execution tools such as file and GUI operations, tests, fault localization and version control. Finally, the foundation LLM is not tied to one specific model; agents rely on abstract capabilities such as instruction-following, planning, tool use, a long context and multi-step reasoning. In practice, GPT-series models dominate, and end-to-end maintenance agents depend on state-of-the-art closed models.

**中文提示**：Perception = 文本为主 + 视觉用于 GUI；Action = 工具；Foundation LLM = 不绑定模型，但 GPT 系列主导。

---

## Slide 13 — Multi-Agent Systems and Human-Agent Collaboration

**English script**
Almost 60 percent of the surveyed agents are multi-agent systems, because dividing roles addresses the complexity of multi-phase SE tasks. Roles go beyond managers, requirements analysts, architects, developers and testers. Collaboration structures can be layered, circular, star-like, tree-like or mesh, and information flow is either unidirectional transfer or bidirectional chat. Real-world systems include MultiDevin, Amazon Bedrock, CrewAI, Swarm and AgentScope. For human-agent collaboration, humans participate in four phases: planning, requirements, development and evaluation. However, today's designs are still agent-centric — human involvement is fixed at predefined stages — and human-driven workflows and multi-person team scenarios remain underexplored.

**中文提示**：59.7% 是多智能体；5 种协作结构；2 种信息流；人机协作 4 阶段，仍以 agent 为中心。

---

## Slide 14 — Where the Field Should Go Next

**English script**
The authors propose several research opportunities. First, evaluation needs to mature: we need fine-grained metrics that look inside the workflow — error rates, debugging iterations, per-phase progress — not just final success. We also need to measure trustworthiness, such as robustness, security and fairness, and cost — only 46.7 percent of papers report time, tokens or money. Benchmarks are also small and easy: most SWE-bench tasks can be solved in under an hour. Future directions include human-agent collaboration across the whole life cycle, richer perception modalities, more SE tasks like design and verification, and LLMs trained on software data beyond code. The authors' stated priority is to build standardized, high-quality benchmarks and metrics first.

**中文提示**：评测要细粒度（过程指标、可信性、成本 46.7%）；方向：人机协作、多模态、更多任务、软件数据训练；最高优先级 = 基准与指标。

---

## Slide 15 — Agents vs Standalone LLMs — and What Remains

**English script**
What is the overall conclusion? Compared with standalone LLMs, agents are more effective: they achieve higher pass@1 on HumanEval, LiveCodeBench and CodeAgentBench. They are also more practical, because they can handle environment-dependent tasks that plain LLMs cannot. The mechanism is planning, feedback and environment interaction, which reduce hallucination and non-determinism. But agents are not a silver bullet — the capability of the base model still matters. Regarding validity threats, manual screening may miss some work, and several findings rely on preprints rather than peer-reviewed papers, so we should interpret them with care. In summary, the field is mature in code generation, testing, debugging and maintenance, while requirements, design, verification, human collaboration and evaluation remain open.

**中文提示**：效果更好 + 更实用；机理 = 规划/反馈/环境交互；但基础模型仍关键；有效性威胁（预印本）；成熟 vs 开放领域。

---

## Slide 16 — Key Terms and Acronyms (Reference)

**English script** *(only if you pass through the slide)*
This reference slide collects the key terms and acronyms used in the paper. It mixes software engineering vocabulary — such as requirements engineering, TDD and quality assurance — with agent-design vocabulary — planning, memory, perception and action. We can refer back to it during questions.

**中文提示**：不用逐条念；一句话带过，说明这是术语参考页，Q&A 时可查。

---

## Slide 17 — Thank You — Questions?

**English script**
Thank you for your attention. We are happy to take your questions — about the survey, the taxonomy, or the research directions.

**中文提示**：结尾邀请提问；准备好 Q&A。

---

## Quick Q&A prep (likely questions)

**Q: What does the number 124 mean?**
A: It is the number of papers collected and analyzed by this survey — not the total number of references. The collection went from 67 papers after keyword search, plus 41 from snowballing, plus 16 from author feedback, to 124.

**Q: Why call it "dual perspective"?**
A: The survey analyzes LLM-based agents twice: from the SE perspective, how agents are applied to software engineering tasks; and from the agent perspective, how agents are designed — planning, memory, perception, action, foundation models, and collaboration.

**Q: What are the "8 task areas"?**
A: Six individual tasks — requirements engineering, code generation, static code checking, testing, debugging, IT operations — plus two end-to-end activities: software development and software maintenance.

**Q: Are LLM-based agents always better than standalone LLMs?**
A: In the surveyed evidence, yes for many tasks: agents achieve higher pass@1 and handle environment-dependent tasks. But the base model still matters, and multi-agent designs add cost and complexity.

**Q: What is the biggest open problem according to the authors?**
A: Evaluation. They give the highest priority to standardized, high-quality benchmarks and fine-grained metrics; currently only about 47% of papers report cost, and many benchmarks are small or easy.
