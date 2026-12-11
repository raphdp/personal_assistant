---
title: "ethan.knowsai (Instagram) — \"don't use Claude before adding these five connectors\": Perplexity, Firecrawl, Playwright, PostHog and Composio — a recycled lead-magnet list, each entry checked against its source for what it costs and what it reaches; every one already has a counterpart in this setup"
source: https://instagram.com/p/Dgzw0YpIbLX/
captured: 2026-12-11
tags: [ai-agents, instagram, ethanknowsai, claude, connectors, mcp, perplexity, firecrawl, playwright, posthog, composio, permissions, lead-magnet, tool-pitch, verification, skepticism]
kind: reference
---

**Author:** Ethan (ethan.knowsai; the closing card reads "ethanbrooks.co · follow to get it") · posted date and likes not exposed by the embed · received 2026-12-11T14:15:49Z (18:15 Dubai, Friday; WhatsApp, direct from the user). **First capture from this account.** The caption is a call to action only: "Follow me and comment 'CONNECT' and I'll send you the full setup guide", plus four hashtags. The content is a 41-second narrated video: voice-over transcribed with Whisper "medium" (729 characters, language probability 1.00); 45 frames extracted, of which the poster and one settled frame per item were read, to name the connector the voice leaves unsaid and to read the on-screen cards. OCR not run. Checked at capture: each product's repository or documentation (GitHub API for four, Perplexity's MCP documentation, the note on PostHog's archived repository), Claude's connector documentation, and the guides that carry the same list. Nothing was installed. Files kept at `rdp_media/ig_Dgzw0YpIbLX/` (outside the vault).

## Summary

**The voice-over, cleaned from the transcript:**

> Don't use Claude before adding these five connectors.
>
> One, Perplexity, which gives Claude a live research engine, so you get real-time data on any topic with sources.
>
> Two, Firecrawl, and now Claude can scrape almost any website, pull your brand assets, and research your competitors.
>
> Three [unnamed], gives Claude its own browser, so it can open pages, click buttons, fill out forms, and even test the thing it just built.
>
> Four, PostHog, so Claude can see what people are doing on your website, how many sign up, and what errors they hit.
>
> Five, Composio, one connector that reaches hundreds of apps, from Gmail to Slack.
>
> If you want all five with a full guide, just follow me and comment "connect", and I'll send it over.

**On screen.** "Add these 5 connectors" over an airship with a "connectors n/5" counter. Perplexity's card: "live web search — fresh results from the live web — updated minutes ago, not last year". Firecrawl's: "brand assets" and colour swatches. The third dock is a browser filling in a sign-up form at `localhost:3000`. PostHog's: "your website — sign-ups today: 128". For the fifth, balloons carrying app icons.

**The five, checked.**

| # | Connector | What it is | What it takes | What it reaches |
|---|---|---|---|---|
| 1 | Perplexity search | Perplexity's hosted search for MCP clients, at `api.perplexity.ai/mcp` | A Perplexity account or API key; "tool calls are billed at standard API pricing" — metered | Web search with sources; read-only |
| 2 | Firecrawl | The official Firecrawl MCP server (8,039 stars, MIT) | A Firecrawl API key; credit-metered | Scrapes and interacts with websites; read-only on your side |
| 3 | Playwright — not named aloud; the third icon is Playwright's masks | Microsoft's Playwright MCP server (40,902 stars, Apache-2.0) | Local, with Node.js: `claude mcp add playwright npx @playwright/mcp@latest` | A browser on your machine, including whatever that browser is logged into |
| 4 | PostHog | PostHog's hosted MCP endpoint, `mcp.posthog.com/mcp` | A PostHog personal API key; free to connect | Your product analytics, errors and flags. One guide counts 1,080 tools, 365 of which write |
| 5 | Composio ("Composia" in the transcript) | Composio's platform (31,549 stars, MIT), "1000+ toolkits" by its own description | A Composio account; the guides give `connect.composio.dev/mcp` | Hundreds of apps you then authorise — mail, chat, documents — read and write |

Claude's own documentation: connectors are MCP servers that work across Claude, the desktop app, Claude Code and the API; the directory lists verified and community servers; a custom one can be added by address, within plan limits (one guide notes a single custom connector on the Free plan).

**The list is not his.** The same five, in the same order, as "the 5 most powerful Claude connectors", appear in guides from at least three other publishers dated October to December 2026 (thinkmacro, a shared document by another author, and Pierre Sabbagh's page), each ending in a download or a follow. At least one of them adds what the video leaves out: before the first real prompt, set write and delete tools to "blocked" or "needs approval".

## Why it matters

- **Right as a catalogue, silent on cost, permission and need.** Two of the five are metered APIs. Two hand the agent something broad: a browser that may hold your logins, and a connector that reaches your mail. The video's framing — "don't use Claude before adding" — is a hook; the order of the list is the order of the recycled guide.
- **Every entry has a counterpart here already.** Perplexity is the search tool plus the grounded-citations skill. Firecrawl is page extraction plus the real-browser tool, with the Scrapling trial of [[2026-12-09-biswash-ai-scrapling-reel]] as the blocked-page lane. Playwright is the browser tool. Composio is the hosted connectors and the Google Workspace command line. PostHog has no counterpart, and no use without a product-analytics project to point it at. Nothing to install.
- **The one rule worth keeping is the permission default.** Any connector that reaches mail or a browser starts with write and delete blocked or held for approval — the same scoping instinct as the programmable terminal in [[2026-12-11-aantoinelee-cmux-terminal-multi-claude-sessions]], and the small blast radius of [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]].
- **A detail list posts never carry.** PostHog's standalone MCP repository shows as archived; it was archived on 19 January 2026 because the code moved into PostHog's main repository, and the hosted server is the product. Archived here means moved, not dead.
- **Skepticism gates:** (1) Posted date, likes and comments not exposed or unread. (2) The third connector is identified by its logo, not by a name in the audio. (3) Composio's address is quoted from the guides, not from Composio's documentation. (4) The PostHog tool count comes from a third-party guide. (5) Plan limits and prices change. (6) Nothing was installed or tried. (7) OCR was not run.
- **No task.**

## Links

- [[2026-12-09-biswash-ai-scrapling-reel]] — the scraping lane already on file, with its login-wall caution
- [[2026-12-11-aantoinelee-cmux-terminal-multi-claude-sessions]] — a tool agents can drive is a permission to scope
- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — constraints before convenience
