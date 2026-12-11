---
title: "aantoinelee (Instagram) — \"this one free tool gets you 10x more out of Claude Code\": cmux, an open-source macOS terminal with notification rings and a scriptable CLI that lets Claude Code open, arrange, prompt and monitor its own sibling sessions — verified against the repository; macOS only, so not installable on this Windows machine"
source: https://www.instagram.com/reel/DgFeriAt1wq/
captured: 2026-12-11
tags: [ai-agents, instagram, aantoinelee, claude-code, cmux, terminal, orchestration, parallel-sessions, notifications, attention, macos, tool-pitch, verification, skepticism]
kind: reference
---

**Author:** aantoinelee (Instagram; says he won some of the largest hackathons run by Cursor and Google — self-reported, not checked) · posted date and likes not exposed by the embed · received 2026-12-11T02:09:14Z (06:09 Dubai, Friday; WhatsApp, direct from the user). **First capture from this account.** Caption is the hook only (89 characters; 42 comments, unread). The content is a 58-second narrated screen demo: voice-over transcribed with Whisper "medium" (1,407 characters, language probability 1.00); frames not extracted, so the on-screen demo is known from the narration alone. OCR not run. The tool was checked at capture against its repository, README, licence, releases and the package registry. Video preserved at `rdp_media/ig_DgFeriAt1wq/` (outside the vault).

## Summary

**The demo, cleaned from the transcript:**

> If you use Claude Code like this [one terminal], but you keep seeing other people run this, it's way easier than it looks. […] In the next 60 seconds I'll show you the one free tool that's completely changed how I use Claude Code.
>
> A lot of people only ever use Claude Code in a single terminal, but real agentic work comes from running multiple sessions and orchestrating work between them. Normally that means opening a bunch of terminal windows, which are hard to keep track of. Instead, you can use cmux to create multiple terminals and arrange them really easily, so you can see everything that's running on one screen.
>
> Any time Claude finishes working, it puts this ring around the session, so I don't need to constantly watch whether it's done or not.
>
> And the craziest part is that with the cmux skill, Claude can spawn other terminals, arrange the layout for you, and send them commands. For example, Claude opened these four panes, changed into a different folder in each of them, opened Claude Code, sent each session a prompt, and set up a monitor that'll watch the outputs until they all finish.
>
> If you're looking at this and thinking, why would you ever need this many Claude Code sessions — follow me for more AI tips.

**What cmux is, from its own repository** (`manaflow-ai/cmux`, checked 11 December 2026):

| | |
|---|---|
| Self-description | "Open source Ghostty-based macOS terminal with vertical tabs and notifications for AI coding agents." |
| Standing | 29,150 stars, 2,739 forks; created 28 January 2026; last push on the day of capture; latest tagged release v0.65.2.2 (27 October 2026); 15,218 open issues |
| Licence and price | GPL-3.0-or-later for the app; its server components under the Business Source License 1.1. "cmux is free and open source, and always will be." A paid cmux Pro funds early access to cmux AI, an iOS app and cloud machines |
| Platform | **macOS only** — a `.dmg` or a Homebrew cask, Swift and AppKit. No Windows or Linux build in the README |
| Rings | "Panes get a blue ring and tabs light up when coding agents need your attention"; a notification panel lists what is pending |
| Programmability | "CLI and socket API to create workspaces, split panes, send keystrokes, and automate the browser"; the sidebar shows git branch, linked PR, working directory and listening ports |
| Skills | "Reusable workflows you can give any agent running in cmux, for things like CLI control, workspace automation, settings, and browser surfaces" — a separate MIT-licensed collection (42 stars, last push 8 September 2026) |
| Teams | `cmux claude-teams` "runs Claude Code's teammate mode with one command. Teammates spawn as native splits with sidebar metadata and notifications. No tmux required." |
| Resume | Restores layout, working directories and best-effort scrollback; live processes are not kept across a quit unless the optional local tmux or zellij owner is enabled |

**The reel's claims against that:**

| Claim | Finding |
|---|---|
| "Free" | Yes for the app (GPL); a paid tier exists for extras. |
| "Ring when Claude finishes" | In the README: notification rings and a notification panel. |
| "Claude can spawn terminals, arrange them, send commands" | Supported by the documented CLI and socket API and the skills collection. The four-pane fan-out with a monitor is consistent with it; the demo was not reproduced. |
| "10x more out of Claude Code" | The creator's hook. Nothing in the reel or the repository measures it. |
| Works here | No. macOS only. A community Windows port exists (`mkurman/cmux-windows`, 279 stars, MIT, last push 31 March 2026) and looks stale. |

## Why it matters

- **The tool's two real ideas are older than the tool.** The ring is attention routing: a session asks for a person only when it finishes or stalls — the bottleneck named in [[2026-10-24-calvingrunewald-minimize-human-attention]]. The fan-out is an agent that opens its own workers, briefs each one and watches for completion — the shape of [[2026-10-19-flohoeller-agent-tree-component]] and of the background threads in [[2026-10-10-diegohaz-background-agents-not-subagents]]. cmux puts both in one window.
- **Not usable on this machine.** The work here runs on a Windows host, and cmux ships for macOS. The two benefits already have carriers in this setup by another route: sessions wake and report over Telegram and WhatsApp, and fan-out runs as child agents whose results return to the parent. What has no equivalent is the single screen showing every live session side by side — the dashboards cover operations, not coding sessions.
- **A terminal that agents can drive widens what a session may do.** A skill that opens terminals and sends keystrokes gives the agent the same powers as the person at the keyboard. On a machine that also holds bridges, watchers and stored logins, that is a permission to scope, not a convenience to add by default.
- **Scale is not health.** 29,000 stars in ten months beside 15,000 open issues and a release tag six weeks older than the last push says the project is popular and fast-moving; it does not say it is settled.
- **Skepticism gates:** (1) Posted date, likes and views not exposed; 42 comments unread. (2) Frames not extracted — the on-screen demo, the exact skill used and the monitor's output were not seen. (3) The transcript is speech-to-text. (4) The speaker's hackathon record is his own statement. (5) The post ends in a follow request: a growth post, not a review. (6) Nothing was installed or run; every capability above is as documented by its authors. (7) The Windows port was judged from its metadata only.
- **No task:** nothing here can run it.

## Links

- [[2026-10-24-calvingrunewald-minimize-human-attention]] — attention as the scarce input; rings are one answer
- [[2026-10-19-flohoeller-agent-tree-component]] — seeing who started whom in a live agent tree
- [[2026-10-10-diegohaz-background-agents-not-subagents]] — an orchestrator that spawns workers instead of blocking
- [[2026-11-09-stevenwhatevr-numbrone-chief-of-staff-fleet]] — a chief of staff over a fleet of sessions
- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — parallelism only after the inner loop is trustworthy
