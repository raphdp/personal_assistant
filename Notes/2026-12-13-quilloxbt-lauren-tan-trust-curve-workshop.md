---
title: "quillo (@quilloxbt) — a chapter list for Lauren Tan's workshop on the trust curve: from checking every line to agents that merge overnight (\"you can't spawn 100 agents when you don't trust the output of one\"; 20 PRs landed by morning, after 600 PRs of guardrails; the useEffect ban; Grok Bot as iMessage for agents) — checked line by line against a transcript of the workshop"
source: https://x.com/quilloxbt/status/2130676376080351380
captured: 2026-12-13
tags: [ai-agents, twitter, quilloxbt, poteto, lauren-tan, grok-bot, trust-curve, verification-skills, guardrails, auto-merge, agent-orchestration, workshop, talk, useeffect, dune, verification, skepticism]
kind: reference
---

**Author:** quillo (@quilloxbt) · posted 2026-12-09T14:50:08Z (18:50 Dubai, Wednesday) · received 2026-12-13T16:40:58Z (20:40 Dubai, Sunday; WhatsApp, direct from the user) · 11 likes · 1 repost · 923 views · no replies. **First capture from this account.** Text complete (1,187 characters). The attached video is the whole talk: 53 minutes 8 seconds, 192 MB. It was **not transcribed** — speech-to-text on 53 minutes was not practicable on this machine within the session. Instead the post was checked against a machine transcript of a 60-minute upload of the same workshop (10,794 words, kept at `rdp_media/2130676376080351380/src/workshop_transcript.txt`, outside the vault): every quotation below was found there. It quotes an unrelated post about a fourteen-day test of Grok Bot (not read). Nothing else was verified.

## Summary

**The tweet, in full:**

> Holy f*ck, SpaceXAI engineer Lauren Tan gave a 54-minute talk on how she went from checking every line her agents wrote to 1,000 PRs shipped last month
>
> "You can't run 100 agents if you don't trust the output of a single one
>
> I woke up today, 20 PRs had already landed on main, and they were good":
>
> 0% → 3:23 - The trust curve, and why spawning more agents is useless until you trust one
>
> 15% → 8:31 - No verification skill means you're the verifier, and the bottleneck of every task
>
> 40% → 22:05 - Stop cooking the food yourself, run the kitchen: line cooks, a sous chef, stations you design
>
> 60% → 32:47 - 20 PRs merged by her agents overnight, after 600 PRs spent building the guardrails
>
> 100% → 51:52 - Grok Bot as iMessage for agents, one per account, plus one that recaps what she did last night
>
> One Agent You Babysit → Verification Skills → Guardrails In CI → PRs That Merge Overnight → You, Running The Kitchen
>
> The detail nobody mentions: she banned useEffect across the whole Grok Bot codebase, because agents keep getting it wrong
>
> Most people still read every line their AI writes, she reviews the 20 PRs it already merged
>
> Worth more than any $3,500 agent engineering bootcamp

The percentages are the axis of her chart — how much of the output she trusts — and the timestamps point into the talk.

**What the talk is.** A workshop with questions from a host named Colin, given on the 12th of a month ("we're only on the 12th, I'm already at like almost 800 PRs landed"). Re-uploads appeared on YouTube from 10 October 2026 under titles such as "How She Shipped 1,000 PRs in a Month Using AI Agents". It predates the talk of 11 November that this vault already holds as [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]], and it is the fuller, plainer telling of the same method.

**Each line of the tweet, against the transcript:**

| The tweet says | The transcript says |
|---|---|
| "You can't run 100 agents if you don't trust the output of a single one" | "You can't go to 100 agents, like spawn 100 agents, when you don't even trust the output of one agent." |
| "20 PRs had already landed on main, and they were good" | "I woke up today and there were like 20 PRs landed and I just reviewed them on main, like they were already landed. And they were good." |
| 1,000 PRs last month | "Last month, I shipped 1,000 PRs, which is ridiculous. And then this month, we're only on the 12th, I'm already at like almost 800 PRs landed." |
| The trust curve | "Over the past 5 months, I feel like I've really been able to ascend this trust curve and now I'm at the point where I actually have my agents auto-merging PRs for me." |
| "No verification skill means you're the verifier, and the bottleneck" | "Where you don't have a verification skill, you are the verifier. You're the bottleneck." |
| Run the kitchen | "You're not cooking all the food yourself anymore. You have a team of cooks — you have line cooks, you have a sous chef, all these different stations. It's your job to design the environment." |
| 600 PRs spent building the guardrails | "That's because I invested a lot of time over 600 PRs — I calculated yesterday — when I refactored all of Grokbot to this new architecture." |
| Grok Bot as iMessage for agents, one per account, one that recaps | "It looks like iMessage… each agent is like a person and now you have a team of agents — one agent per account that you manage… or if you're a PM, you can have an agent that summarizes all the work that Lauren did last night." |
| The useEffect ban | "One of the biggest foot guns in React is useEffect. So in Dune and in Grokbot, we've banned useEffect." Dune, she says, is "like Next.js for Electron apps". |

Every line holds. "The detail nobody mentions" is in the talk just after the fortieth minute; what the tweet adds is the emphasis.

## Why it matters

- **A dependable summary of a talk worth having in full.** The post is a table of contents, and each entry is accurate to the source. The vault's note on her November talk carries the conclusions; this one records where she explained the sequence: first the skill that lets an agent run and test the product, then the constraints and CI that make a codebase safe for a naive agent, and only then parallel agents and overnight merges.
- **The order is the argument.** Verification skill, then guardrails, then auto-merge: the tweet's arrow line is hers. It is the same order as the pyramid in the November talk — codebase and deterministic checks before trust — and the same warning as [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]]: parallelism is bounded by trust in one agent's output.
- **The price is stated.** Six hundred pull requests of guardrail work preceded the morning with twenty merged. That is the cost the "20 PRs overnight" headline leaves out, and she gives it herself.
- **Her monthly counts, in her own words, now number four.** 1,000 at this workshop; 2,500 in a post of 21 September for "last month"; 3,000 at the November talk, inside a team total of 11,000; "over 4,000" in a reel. Whether these count her own pull requests or her agents', opened or merged, is never said; the workshop and the September post cannot both describe the same month unless they count different things.
- **The last chapter is the one with a product in it.** Agents as contacts in a messaging app, one per account — is the interface of Grok Bot, which she builds. The November talk's plain statement returns: review looks at what a change produced, not at the code.
- **Skepticism gates:** (1) The tweet's video was not transcribed; the transcript used is of a sibling upload and reads at points like machine text (employer names vary in it, so none is quoted here). (2) Timestamps in the tweet were not checked against the video. (3) The workshop's date is inferred from "the 12th" and the upload dates. (4) The quoted post about a fourteen-day Grok Bot test was not read. (5) No replies to read; 923 views at capture.
- **No task:** the trial already filed with the verification-skill note covers the practice.

## Links

- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — her later talk: the same method, condensed
- [[2026-12-11-therobertta-feature-map-create-verification-skill]] — the skill she describes, read from its source
- [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] — verification before parallelism
- [[2026-10-01-poteto-2500-prs-talk]] — the September talk and its figure
