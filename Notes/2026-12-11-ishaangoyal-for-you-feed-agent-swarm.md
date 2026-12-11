---
title: "Ishaan Goyal (@IshaanGoyal05) — \"doomscrolling works\": a personalized \"For You\" feed for each agent in a swarm, scored by the Jev classifier, measured against broadcasting on three benchmarks (27 runs, up to 132 agents) — thread recovered in full and the results video read frame by frame: feed against broadcast only, two to three runs per setup, and one benchmark where the feed used 73% more tokens"
source: https://x.com/IshaanGoyal05/status/2130821580427243916
captured: 2026-12-11
tags: [ai-agents, twitter, ishaangoyal, multi-agent, swarm, for-you-feed, recommendation-feed, routing, attention, context-window, prompt-cache, jev, typesafe-ai, benchmark, small-sample, verification, skepticism]
kind: reference
---

**Author:** Ishaan (@IshaanGoyal05; 1,046 followers; computer science student at the University of Illinois, class of 2027, working on ML systems, compilers and, by his own site, "agent sandboxes and trajectory evals"; the "we" of the thread is not named, and the classifier, Jev, is TypeSafe AI's) · posted 2026-12-10T00:27:08Z (04:27 Dubai, Thursday) · received 2026-12-11T06:04:39Z (10:04 Dubai, Friday; WhatsApp, direct from the user) · 7,031 likes · 290 reposts · 478,967 views · 208 replies (unread). **First capture from this account.** The tweet is the hook of a five-post thread. The hook and posts two to four were recovered through fxtwitter and cross-checked against Thread Reader; post five comes from Thread Reader and two search excerpts. Each post carries a produced explainer video. The results video (21 seconds) was downloaded and read frame by frame — 23 frames, the first frames of each slide discarded because their numbers count up from zero; the other four videos were not watched. OCR not run. Every ratio below was recomputed from the figures printed in the video. Files kept at `rdp_media/2130821580427243916/` (outside the vault).

## Summary

**The thread, in outline.**

1. *The hook.* "Once you have more than 100 agents sharing a board, blasting messages to everyone bloats their context, kills cache performance, and gets tuned out. Make it pull-only instead, and they miss the bigger picture. Our fix: give every agent its own personalized 'For You' feed, scored asynchronously by a fast classifier."
2. *Three arms, one setup.* "Pull-only (standard, arm A): agents stay buried in their own files. Broadcast push (from @huggingface, arm B): floods every agent as swarms grow. Recommendation feed (ours, arm C): routes each post only to agents it actually helps. We tested all three across 27 swarm runs (up to 132 agents, 8-model ensemble, private DMs off) on 3 real benchmarks."
3. *How the feed works.* Four mechanisms: every post added or edited is scored by Jev for relevance to each agent's current task and files; relevant updates wait in a personal inbox while replies and mentions are flagged urgent; newly spawned workers catch up on the earlier posts that matter to their job; routine updates are batched into nudges between tasks, and an agent is interrupted mid-thought only for something urgent.
4. *Results, feed against broadcast.* CPython audit: same perfect score, 27% faster, 33% fewer tokens, 91% fewer notifications, 5.4× higher engagement. Lua: two record scores (97.3%, 96.9%), +5.5 points on average, 2.4× faster response. Git: higher pass rate (90.7% against 89.2%), 16% faster, 11% fewer tokens.
5. *The claim that it tuned itself.* From 15 to 100 agents the filter "naturally got stricter", dropping about 15% of posts at first and over 60% later; nearly nine in ten nudged agents checked their feed at once, and "almost every pull gave them something useful to act on".

**What the results video shows** ("Feed vs. broadcasting every post · means of 2–3 runs per setup, except best score"):

| Benchmark (agents) | Measure | Feed | Broadcast | As stated |
|---|---|---|---|---|
| CPython docs audit (75–132) | Posts acted on | 20.4% | 3.8% | 5.4× |
| | Prompt cache hits | 97.4% | 87.1% | +10.2 points |
| | Notification tokens | 7.5k | 84.0k | 91% fewer |
| | Total tokens | 46.0M | 68.3M | 33% fewer |
| | Runtime | 787 s | 1,077 s | 27% faster |
| | Score | perfect | perfect | same |
| Lua interpreter in C++ (10–22) | Best score | 97.3% | 91.5% | +5.8 points |
| | Average score | 95.3% | 89.8% | +5.5 points |
| | Time to act on a post | 84 s | 204 s | 2.4× faster |
| | Total tokens | 24.8M | 14.3M | 73% more — in the slide's footnote only |
| Git library in Python (31–47) | Tests passed, adjusted | 90.7% | 89.2% | +1.5 points |
| | Posts acted on | 43.3% | 39.6% | +3.7 points |
| | Runtime | 66 min | 80 min | 16% faster |
| | Total tokens | 67.4M | 75.8M | 11% fewer |

**Recomputed.** Every stated ratio reproduces from the printed values within rounding (5.37; 91.1%; 32.7%; 26.9%; 5.8; 5.5; 2.43; 1.5; 3.7; 11.1%), with two exceptions. The Lua token line is the one the thread leaves out: the feed spent 73% more there. The Git runtime reads 17.5% from the rounded minutes; 16% fits unrounded ones.

## Why it matters

- **The comparison is against the arm nobody recommends.** Three arms were run — 27 runs is three benchmarks by three arms by three repeats — and the results are reported for the feed against broadcast. Pull-only, "the standard", has no column in the thread or in the results video. The gain over current practice, which is the number a buyer needs, is the one not shown.
- **Two or three runs per setup, no spread.** On the largest swarm both arms scored perfectly, so every gain there is cost: tokens, notifications, time. The quality gains sit on the smallest swarm (10–22 agents, +5.5 points) and on a +1.5-point "adjusted" pass rate.
- **The feed is not simply cheaper.** Where it led agents to act on more posts, on Lua, it used 73% more tokens than broadcasting — stated in the video, absent from the post that 479,000 people saw.
- **The mechanism is credible and is about cache, not cleverness.** Fewer irrelevant interruptions keep the prompt prefix stable: cache hits rose ten points on the largest swarm, and tokens and time followed. That is the context-window discipline of [[2026-10-24-calvingrunewald-minimize-human-attention]] applied between agents instead of between a person and agents.
- **The filter's misses are not counted.** Dropping more than 60% of posts at 100 agents is presented as self-tuning. What happened to posts that mattered and were dropped is not measured anywhere in the thread — the recall side of a relevance filter is where it fails.
- **A fourth role for Jev.** The vault already holds it as a memory substrate ([[2026-09-17-anthdm-jev-agent-memory]]), a compaction scorer ([[2026-09-19-altryne-jev-instant-compaction]]), a slop detector ([[2026-09-20-rbilgil-jev-realtime-slop-detector]]) and a linter ([[2026-09-26-pocock-jev-fuzzy-linter]]). Here it is a router. An independent write-up of Jev filtering web pages for agents (4,610 runs, read as a search excerpt) found 11–15% fewer web tokens with accuracy within noise — a smaller saving in a different job.
- **For this setup: nothing to adopt yet.** Routing by relevance — flashes for pings, children for asks — is already the rule here, and it is affordable because fan-outs are a handful of agents. The problem in the thread begins where a board has dozens of agents on it. The design that would matter then is in post three: an inbox per agent, urgent flags, batched nudges, catch-up for new workers.
- **Skepticism gates:** (1) The 208 replies are unread. (2) Four of the five videos were not watched; post five's figures (the 15% to 60% drop rate, nine in ten) come from text only. (3) No code, data or per-run results are linked in the thread. (4) The team behind "we" is unnamed; the tie to TypeSafe AI is the tag. (5) Means of two to three runs, no variance. (6) "Posts acted on" and "engagement" are the authors' own metrics. (7) The benchmark is "ProgramBench Lua" in the thread and "Lua interpreter in C++" in the video. (8) Nothing was reproduced.
- **No task:** the scale at which this bites is not reached here.

## Links

- [[2026-10-24-calvingrunewald-minimize-human-attention]] — attention as the scarce input, here between agents
- [[2026-09-17-anthdm-jev-agent-memory]] — Jev as the memory substrate
- [[2026-09-19-altryne-jev-instant-compaction]] — Jev scoring context for compaction
- [[2026-09-20-rbilgil-jev-realtime-slop-detector]] — Jev as a classifier of content
- [[2026-09-26-pocock-jev-fuzzy-linter]] — Jev in a post-edit check
- [[2026-10-10-diegohaz-background-agents-not-subagents]] — another way to keep an orchestrator's context clean
- [[2026-10-19-flohoeller-agent-tree-component]] — seeing who started whom in a live agent tree
- [[2026-11-09-stevenwhatevr-numbrone-chief-of-staff-fleet]] — a chief of staff over a fleet
