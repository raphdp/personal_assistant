---
title: "Cristian Cruz (Instagram) — \"Claude Code can't see your screens\": a one-page APP-MAP.md (screens, buttons, file paths) adapted from Lauren Tan's feature map; his own six-run test: 0.8 s faster per run (11.8 s to 11.0 s), searches 9 to 4, right file 3 of 3 either way, and the agent updated the map unasked"
source: https://www.instagram.com/reel/DgxjyspgBve/
captured: 2026-12-11
tags: [ai-agents, instagram, cristiancruz, claude-code, feature-map, app-map, repo-navigation, navigation-index, poteto, self-experiment, small-sample, verification, skepticism]
kind: both
---

**Author:** cristiancruz (Instagram) · posted date and likes not exposed by the embed · received 2026-12-11T02:07:11Z (06:07 Dubai, Friday; WhatsApp, direct from the user) — the third of the morning's run, after the two therobertta reels. **First capture from this account.** Caption complete (894 characters; comments unread). Voice-over transcribed with Whisper "medium" (835 characters, language probability 1.00). Frames not extracted; OCR not run. The talk the reel adapts was located and read at capture (AI Engineer's essay on it) and is captured separately as [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]]. The test's arithmetic was recomputed. Video preserved at `rdp_media/ig_DgxjyspgBve/` (outside the vault).

## Summary

**The caption, in full** (six hashtags omitted):

> Claude Code can't see your screens. Ask it to change "the button on the left" on a Settings card and it has to search your repo to find the owning file.
>
> I adapted Lauren Tan's feature map from her AI Engineer Code Summit talk (her 3,000 PRs were part of a team total of 11,000 shipped to production in one month) into a one-page APP-MAP.md listing each screen, button and file path.
>
> My December 3 test on a 15-file app (Claude Code v2.1.332, Opus 5.5, 6 runs):
>
> 1. Without the map: 3 searches before the first file each run, right file 3 of 3 times, 11.8 s average.
> 2. With the map: read APP-MAP.md, ran 1 or 2 searches (1, 2 and 1), right file 3 of 3 times, 11.0 s average.
> 3. In all 3 map runs, Claude updated APP-MAP.md on its own, though CLAUDE.md only told it to read it.
>
> Save this before your next UI session.

**The voice-over** follows the caption and ends more cautiously than it: "Both got it right in about the same time and even updated the map on its own."

**The numbers, recomputed from his own:**

| Measure | Without the map | With the map | Difference |
|---|---|---|---|
| Runs | 3 | 3 | — |
| Searches before the first file, per run | 3, 3, 3 | 1, 2, 1 | 9 to 4: five fewer, 56% |
| Right file | 3 of 3 | 3 of 3 | none |
| Average time | 11.8 s | 11.0 s | 0.8 s, 6.8% |
| Map updated without being asked | — | 3 of 3 | — |

**What the adaptation keeps and drops.** In Lauren Tan's talk the feature map "lists the application's features from the user's point of view, like a site map", gives requester and agent "a shared vocabulary", and comes with command-line tools that let the agent exercise the feature in the running app and capture proof. The APP-MAP.md here lists screens, buttons and the file that owns each: a navigation index. It answers "which file", not "did the change work". The figure it borrows is right: her 3,000 PRs were part of a team total of 11,000 in one month.

## Why it matters

- **A small test, reported honestly, and close to a null result.** On a 15-file app the map saves 0.8 seconds out of 11.8 and five of nine searches; accuracy was already perfect without it. Three runs per arm and no per-run times are given, so the 0.8 s is within what noise could produce. The voice-over says as much; the caption's closing line, "save this before your next UI session", goes further than the evidence.
- **The gain should grow with the repository, which is the case he did not test.** Three searches cost about three seconds on 15 files. On a front-end of several hundred files the same search is slower and more error-prone — plausible, unmeasured here.
- **The unasked update cuts both ways.** An agent that refreshes the map keeps it from drifting, the weakness noted on [[2026-12-11-therobertta-feature-map-create-verification-skill]]. It is also an unrequested write: in a pull-request flow it rides the diff, and a wrong edit to the map misdirects every later run. Decide whether the map is read-only for agents and say so in the file that points to it.
- **A map is context, and context goes stale.** The same caution the vault holds for instruction files — [[2026-10-01-mikeysee-claude-md-what-i-need]], [[2026-10-18-copyconstruct-claude-md-curated-corpus]] — applies to an index of screens: it is prose, the smallest and most expensive layer of the pyramid in [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]].
- **Skepticism gates:** (1) Self-reported: no map file, transcripts or run logs were linked in the caption; comments unread. (2) One app, one kind of request, one model and version, three runs per arm, no spread. (3) "Right file" is his own judgement. (4) Posted date, likes and views not exposed. (5) Frames not extracted, so anything shown on screen is not captured. (6) The transcript is speech-to-text ("Cloud Code", "Laurentan"). (7) The test was not reproduced.
- **Task filed:** the same measured test on a real front-end here, plus the half the reel leaves out — a way to drive the screen and capture proof.

## Links

- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — the talk the reel adapts, captured the same morning
- [[2026-12-11-therobertta-feature-map-create-verification-skill]] — the feature map with its driver: the version that verifies
- [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] — the first of the morning's reels
- [[2026-10-01-poteto-2500-prs-talk]] — her earlier talk (September): 2,500 PRs in a month
- [[2026-10-01-pocock-lock-down-agents]] — constraint as capability
- [[2026-11-10-lassejlv-untangle-codebase-skill]] — making a codebase legible to agents by refactor rather than by index
- [[2026-11-18-lukeshiels-landmines-oxlint-rules]] — deterministic checks over prose for agent-written code
- [[2026-10-01-mikeysee-claude-md-what-i-need]] — what belongs in the instruction file
