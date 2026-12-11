---
title: "therobertta (Instagram) — \"an agent can't check its own work if it doesn't know what the thing is supposed to do\": keep a feature map per repo; pstack's create-verification-skill read from its source (interview the repo, launch/doctor/drive/evidence, seed the map with 3-5 features, prove the skill before handing it over)"
source: https://www.instagram.com/reel/DgVcQvHhy7Z/
captured: 2026-12-11
tags: [ai-agents, instagram, therobertta, poteto, pstack, create-verification-skill, feature-map, verification, oracle, acceptance-criteria, parallel-agents, skills, skepticism]
kind: reference
---

**Author:** therobertta (Instagram; AI-coding content creator) · posted date and likes not exposed by the embed · received 2026-12-11T01:45:51Z (05:45 Dubai, Friday; WhatsApp, direct from the user) — one minute after [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]], its companion piece. **Second capture from this account.** Caption complete (514 characters; 22 comments, unread). Voice-over transcribed with Whisper "medium" (863 characters, language probability 1.00). Frames not extracted; OCR not run. Checked against the primary source at capture: `create-verification-skill/SKILL.md` in Cursor's public plugins repository (read in full, 44 lines) and the directory listings of `pstack/skills` (60 entries) and `poteto-mode/playbooks` (22). Video preserved at `rdp_media/ig_DgVcQvHhy7Z/` (outside the vault).

## Summary

**The caption, in full:**

> An agent can't check its own work if it doesn't know what the thing it's building is supposed to do.
>
> That's why I keep a feature map for every repo, a running list of features and capabilities the agent can use to see what a change touches, and pstack's create verification skill builds on that by writing a skill that drives your app the way a real user would.
>
> Once that exists you can hand well specced tickets to lots of agents in parallel and actually trust what comes back.

**The voice-over, cleaned from the transcript:**

> You need to make and maintain a feature map of the features in your project, in your repo. And in that way the agent can have — this is my word — an ontology for what it is making. What feature is this affecting? What capability? And from that foundation, the agent can verify its own work.
>
> [On the skill:] It generates a project-local verification skill that drives your app the way a user does, any language, framework or platform. Use for this is: make a control skill for this repo, or when a project has no scripted way to prove UI, CLI, service behavior.
>
> And once you have a way to verify, you could parallelize lots of agents to verify the same way and ship appropriate tickets with well-specced acceptance criteria.

The middle paragraph is the skill's own description, read aloud almost word for word.

**What `create-verification-skill` does, from its source file.** Its stated purpose: "Every serious project needs a scripted way to drive the real app and prove behavior: launch it, exercise a feature the way a user would, and capture evidence." It generates a project-local skill at `.cursor/skills/verify-<app>/`, "written for the next agent, not for a human". Five steps:

1. **Interview the repo, not the user** — surface (what a user touches), run (how it starts locally), drive (existing harnesses first: Playwright or Cypress specs, PTY helpers, curl-able endpoints), observe (what evidence can be captured), isolate (can two instances run side by side; if not, say so). "A skill written against a broken base teaches wrong steps."
2. **Generate the skill** with six sections: launch, doctor (one read-only check: "is this instance worth driving?"), drive (real selectors and commands, stable handles over coordinates), evidence, cleanup, helpers. Rules worth quoting: "Ready means usable, not just that a process answers. A database health check can pass while its init scripts are still running." "Exercise the real user path, not internal setters or test-only endpoints." "When the safe path is a dry-run or test mode, verify what it actually skips by observing (files, network, git refs) rather than trusting its name." "Never kill by process name; kill what you started." "Cleanup removes instances and scratch state, never the evidence."
3. **Seed the feature map** — a README index plus one file per user-facing feature, "aim for the top 3-5 to start", each answering what the feature is, how to reach it, how to drive it, and what observable end state proves it works. "Never weaken the journey to make it pass. The map is the repo's maintained verification source."
4. **Prove the generated skill before handing it over** — run its own instructions end to end once and confirm the evidence survives the cleanup. "A generated skill that was never executed is a draft, not a deliverable."
5. **Offer the maintenance loop** — point at `/maintain-verification-skill` for keeping the map honest.

**The pack's size at capture:** 60 entries under `pstack/skills` — 36 skills and 24 principles — and 22 playbooks. Four skills concern verification: create and maintain, in a plain and a "formal" variant.

## Why it matters

- **It names the piece the previous reel left out.** [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] said "look at how you verify". This one says what a verifier needs first: a description of what the thing is supposed to do, fine-grained enough to say which capability a change touches. A feature map is an oracle written before the work — the same object whose absence made the goal loop burn tokens in that reel, and the same thesis as [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] and [[2026-10-19-bibryam-agentic-verification]].
- **Six rules in the skill are reusable as they stand**, for the dashboards and for this vault's own procedures: ready means usable; prove side effects, not just the screen; check what a dry-run really skips by looking; never weaken the check to get a pass; cleanup keeps the evidence; an unexecuted procedure is a draft.
- **The claim is narrower than the caption sounds.** The skill seeds three to five features. "The agent can verify its own work" holds for the mapped features and for nothing else — a file says so itself: a proof that drives one entry point "is incomplete when the map lists others". The map is also a second description of the system and drifts from the code, which is why the caption says "make and maintain" and the pack ships a maintenance skill.
- **Parallelism stays conditional.** The last line of the voice-over attaches a condition the caption drops: tickets with well-specced acceptance criteria. Verification makes parallel agents trustworthy; it does not make a vague ticket safe to multiply.
- **Skepticism gates:** (1) Posted date, likes and views not exposed; the 22 comments unread. (2) Frames not extracted — anything shown on screen is not captured. (3) The transcript is speech-to-text; "Potato Stack" is pstack. (4) The skill file was read, not run; its behaviour is as documented by its author. (5) Counts are a snapshot that the pack's own users say changes almost daily. (6) The generated path `.cursor/skills/` is Cursor's; the Claude Code and Grok Build ports may place it elsewhere. (7) The creator is promoting the pack; no purchase or install was made.
- **No new task:** the bounded trial filed with the previous note runs this very skill and covers it.

## Links

- [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] — the reel a minute earlier: why verification before parallelism
- [[2026-10-01-poteto-2500-prs-talk]] — her own account of the workflow
- [[2026-10-01-pocock-lock-down-agents]] — constraint as capability
- [[2026-09-14-rauchg-verifiers-skills-new-frameworks]] — verifiers and skills as the unit of reuse
- [[2026-10-19-bibryam-agentic-verification]] — let agents test their own work
- [[2026-11-13-dmartin-unseen-years-retest]] — telling a real check from a convenient one
