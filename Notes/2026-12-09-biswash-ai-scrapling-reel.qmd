---
title: "biswash.ai (Instagram) — the Scrapling pitch: \"700x faster\", a stealth browser that gets past Cloudflare, self-healing selectors, an MCP server for Claude Code — every checkable number matches the project's own README (108,597 stars; 1.99 ms against 1,562 ms is the parser benchmark, where lxml is nearly as fast)"
source: https://www.instagram.com/reel/DgtoCPSibXh/
captured: 2026-12-09
tags: [tools, web-scraping, instagram, reel, scrapling, mcp, agent-skill, cloudflare, stealth, benchmark, claude-code, hermes, tooling, verification]
kind: both
---

**Author:** biswash.ai (Instagram account; an AI-tools creator running a comment funnel — "Comment \"SCRAPE\" and I'll send you the link") · posted date and likes not exposed by the embed · received 2026-12-09T06:46:43Z (10:46 Dubai; WhatsApp, direct from the user — not the RDP-30 relay) · 27 comments shown, not read. **First capture from this account.** Reel downloaded (6.55 MB, MP4 boxes verified), voice-over transcribed in-bridge (faster-whisper, model "medium", 873 characters, language probability 1.00) and the caption read in full (904 characters). Frames were not extracted: the reel is spoken, and the caption and the voice-over carry the same content. Every figure in the pitch was checked at capture against GitHub's API, PyPI and the project's README (fetched raw). Media preserved at `rdp_media/ig_DgtoCPSibXh/` (outside the vault).

## Summary

**The pitch, as captioned (abridged, verbatim):**

> This scraper is 700x faster than the one you're using right now 🕷️
>
> It's called Scrapling, and it fixes the 3 things that kill every scraper:
>
> ⚡ Speed: in its own benchmark it reads 5,000 page elements in 1.99 ms. BeautifulSoup takes 1,562 ms.
>
> 🥷 Blocking: it runs through a real stealth browser, so Cloudflare's bot check lets it straight through.
>
> 🩹 Broken selectors: when a site changes its layout, it remembers what your element looked like and finds it again on the new page.
>
> Plug it into Claude Code as an MCP server and Claude can fetch, read and pull data from almost any site for you.
>
> Open source, 108k+ stars on GitHub, and completely free.

**The voice-over (transcript, lightly cleaned):** most scrapers "will get blocked the first time they run"; with this one "you go straight into the browser and literally the site cannot tell that it's a scraper"; "the best part is it heals itself … because it's actually looking at the browser and scraping it straight from the browser view"; "you plug it straight into Claude Code and you get access to everything that the internet has"; "comment the word Scrape and I'll send you the link directly."

**What Scrapling is, from the source.** A Python (3.10+) web-scraping framework by D4Vinci, BSD-3-Clause, created October 2024; version 0.5.3 on PyPI, 57 releases; **108,597 stars, 11,435 forks**, last push 8 Dec 2026. Plain HTTP fetchers (`Fetcher`, `FetchingSession`) and browser ones (`StealthyFetcher`, `StealthySession` on Playwright's Chromium or Chrome), which the README describes as "advanced stealth capabilities … and fingerprint spoofing" that "can easily bypass all types of Cloudflare's Turnstile/Interstitial with automation". Parsing offers CSS, XPath, text and regex search, "adaptive element tracking", similar-element matching and Markdown output. It ships an MCP server, an Agent Skill, a CLI and an interactive shell.

**The benchmark, in context.** The README's table is "Text Extraction Speed Test (5000 nested elements)", averages of 100+ runs: Scrapling 1.99 ms · Parsel/Scrapy 2.06 ms · raw lxml 2.56 ms · PyQuery 23.98 ms · Selectolax 197 ms · MechanicalSoup 1,545 ms · BeautifulSoup with lxml 1,562.1 ms (~785×) · BeautifulSoup with html5lib 3,413 ms. The 700–785× is against BeautifulSoup's API; Scrapy's selector and plain lxml are within a third of Scrapling. It measures the parser on a page already in memory — in a real scrape the network and, for the stealth fetcher, a browser, dominate the time. "700x faster than the one you're using" is a claim about parsing.

**Install path for agents (README).** It gives a prompt to paste into "Claude Code, Codex, Hermes, Openclaw, or any agent with shell access": install `scrapling[ai]`, run `scrapling install` for browser support, unpack the official Agent Skill into the agent's skills directory, register `scrapling-mcp`, and verify with its `list_sessions` tool. Hermes is named explicitly.

## Why it matters

- **Unusually accurate for a comment-funnel reel.** Stars, benchmark numbers, the stealth and self-healing features and the MCP server all match the project's own material, and the caption says "in its own benchmark". The pitch is still the project's own story: an arms-race claim ("the site cannot tell") is true only until the other side moves.
- **A candidate lane for blocked pages.** The agents here already work around walls with a real browser (system Chrome plus the bridge's puppeteer). `StealthyFetcher` promises the same with less plumbing, plus a maintained agent integration. The limit is known from this machine's own history: Cloudflare bans are per IP, and scripted or headless hits on a login wall (the Garmin SSO case) blocked the user's real login too. Stealth browsing belongs on public pages, never on anything the user logs into.
- **A tool-adoption test, not a shopping item.** [[2026-10-25-mardehaym-seven-steps-agentic-org]] warns that most people stop at collecting tools. The task filed here is one trial with a pass/fail: two or three pages that a plain fetch cannot read, against the lane already in place.
- **The verification pattern is the reusable part.** [[2026-09-14-shanyanggm-10-free-github-projects]] checked every repo in a list before filing it; here the GitHub API, PyPI and the README settled four claims in under a minute. For tool pitches, that is cheap enough to always do.
- **Skepticism gates:** (1) All performance figures are the project's own benchmark, on its own test. (2) "Undetectable" is time-bound. (3) Stealth scraping can breach a site's terms and can cost the IP. (4) A browser fetcher is slow and heavy next to a plain HTTP request; it is a fallback, not a default. (5) The poster is a content account, not the maintainer; the funnel is "comment for the link". (6) Posted date and likes are not exposed; the 27 comments were not read. (7) The voice-over is a speech-to-text transcript. (8) Frames were not extracted.
- **Task filed:** evaluate Scrapling as the blocked-page lane, and decide on registering its MCP server and Agent Skill in Hermes.

## Links

- [[2026-09-14-shanyanggm-10-free-github-projects]] — the precedent for verifying every repo in a tool pitch before filing it
- [[2026-10-25-mardehaym-seven-steps-agentic-org]] — tool adoption rather than tool shopping: the reason this capture ends in one trial, not an install
- [[2026-08-29-theo-claude-code-tip]] — another Claude Code tooling capture
