---
title: "Lauren Tan (poteto) — \"All Code Is Slop (Except Mine)\", AI Engineer Code Summit (11 Nov 2026): 3,000 of a team's 11,000 production PRs in a month, about 0.5% reverted; the inverse trust pyramid — codebase first, then deterministic checks, then runtime and formal verification, prose last; the feature map paired with a driver"
source: https://ai.engineer/talks/O_zcc6Xl12g-all-code-is-slop-except-mine
captured: 2026-12-11
tags: [ai-agents, poteto, lauren-tan, grok-bot, pstack, talk, verification, trust-pyramid, lint-rules, feature-map, automerge, revert-rate, shipping, skepticism]
kind: reference
---

**Author:** Lauren Tan (@poteto; Grok Bot team at SpaceXSI, React Compiler core team) · talk given 11 November 2026 at the AI Engineer Code Summit, 17½ minutes on video · captured 2026-12-11 from AI Engineer's "Read the talk" essay on it, read in full; the video and the transcript file were not opened · located while checking [[2026-12-11-cristiancruz-app-map-claude-code-test]], which adapts one idea from it · figures cross-checked against three write-ups and one post (search excerpts) · every number is her own account of her own team. **Her second talk in this vault**, after [[2026-10-01-poteto-2500-prs-talk]].

## Summary

**The numbers she gives.** In the month before the talk she shipped **3,000 pull requests to production**, many while asleep, out of a team total of **11,000**. It took her six months to get comfortable with that pace. The team cuts a stable client release about once a day; about **227 people** contributed at least one pull request in October. As volume rose, the share of pull requests reverted fell and settled at **about 0.5%** — "that figure measures reversions. A bug fixed in a subsequent PR would escape that count." Against launch, she reports faster startup, more responsive typing, faster opening and switching of chats. Her review load went from about three pull requests a day in 2024 to nearer 300. Checking the work takes most of the token budget: an engineer she cites reported 70% of daily tokens on verification six months in.

**The inverse trust pyramid.** Engineering time goes first to what can be decided once, in code:

1. **The codebase** — an API or a refactor can remove a troublesome choice altogether.
2. **Deterministic checks** — lint, types, the compiler, tests: they catch a choice the code still permits.
3. **Runtime and formal verification** — does the behaviour match the request; do important properties hold.
4. **Prose** — rules files, skills, any instruction that needs the model's judgement: the smallest layer.

"A recurring review comment points to two possible edits. Change the API so the mistake is hard to express, or add a check that catches it and tells the author what to fix."

**How the team applies it.**

- **Constraints in the framework (Dune).** `useEffect` is banned in product code and allowed only in selected framework APIs. Renderer and main-process code sit in two explicitly named top-level directories, and a dependency-graph analyzer and lint rules forbid imports between them. The counterexample is Cursor, where agents imported main-thread code into the renderer and users felt the long tasks as stutter.
- **Almost no comments.** Cursor's agents patched a timing clash with timers and left comments justifying each one; the examples multiplied until timers looked conventional, and the garbage collection showed up as lag. Grok Bot bans what she describes as 99% of comments, and puts guidance in lint diagnostics, where the agent meets it at the moment it breaks the rule.
- **A running app and a way to describe it.** Agents drive the real app through the Chrome DevTools Protocol. The **feature map** "lists the application's features from the user's point of view, like a site map" and "gives the person making the request and the agent carrying it out a shared vocabulary". Command-line tools packaged with the skills reuse one driver across runs, which saves tokens and gives the team a driver it can test. Review looks at what a change produced: video, screenshots.
- **Formal and property checks, as experiments.** Model checking with TLA+ for a notification flow across devices; Lean proofs for a virtualization library that could flicker; property-based interface tests with a tool she calls Bombadil, which had already caught a few bugs. She presents these as early results. A `statechart` skill in pstack draws the state machine from the user's point of view so a reviewer can compare it with the recording.
- **Release as a trigger.** Cutting a release starts a project that runs the new build, fuzzes it by interacting as a user would, and opens and automatically merges a fix for each bug it finds. Automerge came last, after the path each fix takes had been made safe.

**The order she gives teams:** when an agent repeats a mistake, start with a lint rule that prevents new occurrences; then clean up the old examples the next agent might copy; then give the agent a way to verify the resulting behaviour. Running more copies of a faulty edit-and-check loop only multiplies the tokens spent on repairs.

## Why it matters

- **It updates the September numbers.** [[2026-10-01-poteto-2500-prs-talk]] recorded 2,500 PRs in a month and an open question about review depth. Three weeks before this talk the figure was 3,000, inside a team total of 11,000, with a revert rate and a contributor count attached — and the reel that quoted "over 4,000" ([[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]]) now has a documented source to sit against.
- **The pyramid ranks this vault's own tools.** It says the same thing as [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] and [[2026-11-18-lukeshiels-landmines-oxlint-rules]], but with an order and a reason: a lesson that can become a check should stop being a sentence. For an assistant that records lessons as skill prose, that is a standing instruction — when a lesson has recurred, move it into a gate that fails a command, not another line to be read.
- **It defines the feature map properly.** User's point of view, shared vocabulary, paired with a driver. That corrects two things captured this morning: the caption that made the map a means to "a verified, merged PR" on its own, and the adaptation that reduced it to a list of file paths.
- **The economics are stated:** most of the tokens go to checking, and writing the checks only became affordable when agents could help maintain them.
- **Skepticism gates:** (1) All figures are self-reported, for one team, after six months of setup whose cost is not given. (2) The revert rate does not count bugs fixed in later PRs. (3) "Shipped to production" at this volume includes agent-written changes merged without deep review — the quality evidence is the revert rate and the performance comparisons, not inspection. (4) The formal methods are early and narrow. (5) Cursor is named as the counterexample, by a competitor's engineer. (6) This note is built from a summary essay; the talk itself is unwatched. (7) The talk is also a showcase for pstack and Cursor's agent products.
- **No task:** reference material. The trial already filed for the verification skill is the practical test.

## Links

- [[2026-12-13-quilloxbt-lauren-tan-trust-curve-workshop]] — her earlier workshop: the trust curve, the kitchen, and the 600 pull requests of guardrails, checked line by line
- [[2026-12-11-cristiancruz-app-map-claude-code-test]] — the reel that adapts the feature map as a file index, and what that leaves out
- [[2026-12-11-therobertta-feature-map-create-verification-skill]] — the skill that implements map and driver
- [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] — the playbooks and the separate verifiers
- [[2026-10-01-poteto-2500-prs-talk]] — the September talk
- [[2026-10-01-pocock-lock-down-agents]] — "lock down your agents", the pyramid's first layer in one line
- [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] — verifiers and skills over frameworks
- [[2026-10-19-bibryam-agentic-verification]] — let agents test their own work
- [[2026-11-18-lukeshiels-landmines-oxlint-rules]] — deterministic checks for agent-written code
- [[2026-09-17-agrawal-agent-simplification-prompts]] — rules where rules suffice
