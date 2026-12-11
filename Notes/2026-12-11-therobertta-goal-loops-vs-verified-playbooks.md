---
title: "therobertta (Instagram) — \"goal loops burned me\": open-ended goal loops that ran out of tokens at 10%, replaced by a done-when statement plus verification; the model is Lauren Tan's (poteto, Grok Bot at SpaceX AI) playbook-and-verifier workflow — with what the sources say about the numbers"
source: https://www.instagram.com/reel/DgyTZeoi_XP/
captured: 2026-12-11
tags: [ai-agents, instagram, therobertta, poteto, lauren-tan, pstack, goal-loops, done-when, verification, playbooks, parallel-agents, token-burn, shipping, skepticism]
kind: both
---

**Author:** therobertta (Instagram; AI-coding content creator — the clip promotes his write-up of the same exchange) · posted date and likes not exposed by the embed · received 2026-12-11T01:44:51Z (05:44 Dubai, Friday; WhatsApp, direct from the user). **First capture from this account.** Caption complete (525 characters). Voice-over transcribed with Whisper "medium" (1,128 characters, language probability 1.00; three segments, speakers not named in the reel or the caption). Frames not extracted; OCR not run. Checked at capture: the GitHub API (public pull requests authored by poteto), Claude Code's `/goal` documentation, Theo's piece on loops, and three write-ups of pstack (search excerpts and a port's README). Comments not read. Video preserved at `rdp_media/ig_DgyTZeoi_XP/` (outside the vault).

## Summary

**The caption, in full:**

> Goal loops burned me, I'd get maybe 10% of the way through a task and run out of tokens, which is why I've been paying more attention to how Lauren Tan on the Grok Bot team at SpaceX AI works.
>
> She's shipped over 4,000 PRs and all of it rests on verification, because once you can trust an agent's verification step you can run far more agents in parallel, and her 50 plus playbooks take each one to a verified, merged PR.
>
> I'd look at how you verify before adding more agents, that's where the scale comes from.

**The clip, cleaned from the transcript:**

- *The question:* "I was curious if you were still using Goal Loops, because Theo in particular talks about how Goal Loops are like 2 to 3× token-hungry versus just having a done-when statement on the latest Opus 5.5."
- *The answer:* "No, I stopped using Goal Loops because I got burned with it, with Astra in particular. It was just not getting anything done and then hungry with tokens. It would just try to get the Goal Loop done, get to maybe 10% and then I'm out of tokens, and then I'd have to hand it off to Claude Code. So I basically just slimmed down my goal looping and started using poteto-mode."
- *The narration:* "If you're an AI builder and you're wondering how to ship thousands of PRs a month — this is Lauren Tan, senior engineer on the Grok Bot team at SpaceX AI. She has shipped over 4,000 PRs. She bases all of her work on verification. So if you can verify and trust an agent's verification step, then you can more parallelize agentic coding. And what this does is it will traverse her playbooks, of which she has over 50, to be able to get to a verified, merged PR in your codebase."

**The terms, from the sources:**

- **Goal loop** — Claude Code's `/goal`: set a completion condition and the agent keeps working until a model confirms it is met, a model judges it impossible, an error you must fix clears it, or you run `/goal clear`. After each turn a small fast model reads the conversation and decides whether the condition holds. Theo's warning: loops burn tokens — one eight-hour Opus run spent over three million on three review comments.
- **Done-when statement** — writing the completion condition with an explicit verification function. In the longer transcript on the creator's site the speaker adds that he now spawns subagents that run evals alongside the done-when, a pattern he credits to Theo, and that — fillers removed — he has "never really found goal loops that didn't have a strong verifiable oracle" to be the right tool for the job.
- **poteto-mode** — `/poteto-mode`, the router of **pstack**, Lauren Tan's open-source (MIT) pack of agent skills. It reads the task, picks one of 22–23 playbooks and runs the other skills as that playbook's steps require. Named playbooks: babysit (drive a PR or stack to merge-ready), shipping (independently verify a green stack, land it bottom-up), autopilot-full and autopilot-stack (one owner agent per PR, a swarm verifies each code-ready head and every later change to the patch), autonomous-run, session-pickup, pause-safely, multi-phase-plan, worktree-cleanup.
- **The verification standard** — "show me the evidence": reproduce first, failing test, fix, passing test, plus screenshots or video where it matters. `/create-verification-skill` has the agent study the repository and write an app-specific verification skill and a small command-line tool, so verification is repeatable and cheap. The agent that wrote a PR never merges on its own verdict: a separate swarm of verifiers must return a clean result on the exact patch, and CI must pass on the rebased head.
- **Risk routing and audit** — low-risk changes merge automatically; medium-risk go through a CI dry run, then merge; high-risk go to a human. She reviews the commit history afterwards as a sampling audit. Agents work six lanes in parallel: performance, bug fixes, agent-friendly refactors, features behind flags, UI polish, test harness.

**The numbers, checked:**

| Claim | What the sources show |
|---|---|
| "Over 4,000 PRs" | Unconfirmed. Her September talk claims 2,500 PRs in August 2026, and her November talk 3,000 in the month before it, inside a team total of 11,000 ([[2026-12-11-poteto-all-code-is-slop-code-summit-talk]]). GitHub's search API shows **1,362 merged public pull requests** authored by poteto (1,546 in any state). Private repositories are not counted, so 4,000 is not implausible — only unconfirmed. |
| "Grok Bot team at SpaceX AI" | GitHub lists her company as `@xai-org` ("Software Engineer @xai-org & @react compiler core team"); a field guide says Grok Bot at SpaceX AI, React Compiler core team, after Cursor, Meta and Netflix. Consistent. |
| "50 plus playbooks" | Off by the sources: **22–23 playbooks** and roughly **50 skills** (one listing: 35 skills, 22 playbooks, 24 principles). The caption appears to fold the skills into the playbooks. Counts "change almost daily". |
| "Goal loops are 2 to 3× token-hungry" | One practitioner's estimate, attributed to Theo; his published piece gives the anecdote (3 million tokens, three comments), not a ratio. |

## Why it matters

- **The instruction is the caption's last line:** look at how you verify before adding more agents. Parallelism is bounded by trust in the verification step, not by the number of agents. That is the same thesis as [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] (verifiers and skills over frameworks), [[2026-10-19-bibryam-agentic-verification]] (let agents test their own work) and [[2026-10-01-pocock-lock-down-agents]] (constraint as capability) — here from a second practitioner who reports the failure mode in first person.
- **The failure mode is specific and worth designing against.** A loop that "gets to maybe 10% and runs out of tokens" is an agent with a goal and no oracle: nothing tells it that it is off course, so it spends the budget exploring. The remedies named are an explicit done-when with a checkable condition, evals running alongside the work, and loops only where a strong verifiable oracle exists. Contrast [[2026-10-24-calvingrunewald-minimize-human-attention]], which is happy to run `/goal` loops on non-critical projects — the two agree once "non-critical" and "strong oracle" are read as the same permission.
- **The merge gate is the load-bearing part.** Everything else in pstack is speed; the reason the speed is safe is that the writing agent does not grade its own work. Fresh verifiers check the exact patch and re-check after every change to it. This is the shape of the gates the captures in this vault already use — tests before a bridge change, a read-back after a write — applied to every merge.
- **It narrows the open task on the talk.** The Inbox task filed with [[2026-10-01-poteto-2500-prs-talk]] asks what is locked down and what reviews the PR flood. The sources above answer it in outline: the verification skill, the separate verifier swarm, CI on the rebased head, risk routing, the after-the-fact audit. The talk itself is still unwatched.
- **Skepticism gates:** (1) The speakers in the clip are not named; "Astra" is not identified. (2) The counts differ between the reel and the sources, as above. (3) pstack is described from search excerpts and a third-party port's README; the primary repository was not read in full and the pack was not installed. (4) "2,500 PRs a month" is one organisation's number with unknown review depth, as noted on 1 October. (5) The post is a promotion: the creator's write-up covers the same exchange. (6) Posted date, likes and comments were not available or not read. (7) The transcript is speech-to-text ("potato mode" is `/poteto-mode`). (8) Frames were not extracted, so anything shown on screen is not captured.
- **Task filed:** a bounded trial of pstack's verification gate on a small repository.

## Links

- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — her November talk: the documented 3,000 and 11,000 figures, and the trust pyramid
- [[2026-12-11-therobertta-feature-map-create-verification-skill]] — the reel a minute later: what a verifier needs first (a feature map), and the verification skill read from its source
- [[2026-10-01-poteto-2500-prs-talk]] — the primary source: her talk, still unwatched
- [[2026-10-01-pocock-lock-down-agents]] — Pocock's takeaways from that talk
- [[2026-10-19-bibryam-agentic-verification]] — stop reading diffs, let agents test their own work
- [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] — verifiers + skills are the new frameworks
- [[2026-08-29-theo-claude-code-tip]] — Theo, whose loop warnings the clip cites
- [[2026-10-10-diegohaz-background-agents-not-subagents]] — another token-burn failure and its fix
- [[2026-10-24-calvingrunewald-minimize-human-attention]] — `/goal` loops where the project is non-critical
- [[2026-11-09-smallwood-agent-research-foundation]] — foundations before autonomy
