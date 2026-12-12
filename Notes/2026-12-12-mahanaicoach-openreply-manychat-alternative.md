---
title: "mahanaicoach (Instagram) — \"a completely free alternative to ManyChat\": OpenReply (diwennee/openreply), an MIT-licensed, self-hosted Instagram comment-to-DM tool built on Meta's official private-replies API — checked against its repository; the software is free, running it is not free of work: a Meta app review or a paid sponsor, plus hosting"
source: https://www.instagram.com/reel/Dg2c7bmgfYa/
captured: 2026-12-12
tags: [instagram, mahanaicoach, openreply, manychat, instagram-automation, comment-to-dm, meta-api, open-source, self-hosting, nextjs, tool-pitch, lead-magnet, verification, skepticism]
kind: reference
---

**Author:** mahanaicoach (Instagram; a talking head over the project's GitHub page) · posted date and likes not exposed by the embed · received 2026-12-12T15:46:24Z (19:46 Dubai, Saturday; WhatsApp, direct from the user). **First capture from this account.** The caption is a call to action only: "Comment Reply for the full setup guide", with three hashtags. A 15-second video: voice-over transcribed with Whisper "medium" (268 characters, language probability 0.98); the poster and two settled frames read for the on-screen text. OCR not run. The project was checked at capture against its repository and README. Nothing was installed. Files kept at `rdp_media/ig_Dg2c7bmgfYa/` (outside the vault).

## Summary

**The voice-over, cleaned from the transcript:**

> Finally, someone did it: a completely free alternative to ManyChat. It has most of the features of ManyChat, especially the follow gate and the tracking feature. It basically does everything that ManyChat does, and it's completely free and open source.

**On screen.** A GitHub page headed "openreply — Open-sourced ManyChat for Instagram comment-to-DM automation", licence MIT, 1.1k stars, Next.js 16, under the overlay "Manychat Free Alternative", then its feature list: keyword to DM, optional public reply, tracked links, two link buttons, follow gate, personalization, per-account limits.

**What the project is, from its own repository** (`diwennee/openreply`, checked 12 December 2026):

| | |
|---|---|
| Standing | 3,776 stars, 1,988 forks, 33 open issues; created 17 July 2026; last push 26 November 2026; TypeScript, MIT |
| What it does | Watches the comments on your Instagram posts; when one matches a keyword, it sends that person a private reply with a link, and can post a public reply too. The same keywords can fire on an inbound DM, which is how "reply LINK to this Story" works. |
| Extras | Tracked links with clicks and click-through per campaign; up to two link buttons per DM; a follow gate that checks Instagram's follow flag before handing over the link; a per-account limiter that "stays under Meta's documented cap of 750 private replies per hour, and queues the overflow". |
| How it works | Meta's official Instagram private-replies API: "It does not scrape, it does not automate a browser, and it never asks for an Instagram password. Instagram's policies, permissions, messaging windows, and rate limits still apply." |
| What it costs | The software is free: "no software seat limits or plan caps. Hosting and optional provider costs are separate." Running it takes a deployed copy, a public HTTPS address, PostgreSQL, Redis, a separate always-on worker and email delivery. The Instagram connection is either your own Meta app — created and reviewed — or Zernio, a paid provider that sponsors the project. An Instagram Business or Creator account is required. |
| Scope, in its own words | "Comment-to-DM is one feature, but every tool that offers it wants a recurring subscription for it." |

## Why it matters

- **The pitch and the README disagree on one word.** The video says it "does everything that ManyChat does". The project describes itself as one workflow — comment to DM, with links and a follow gate — not a flow builder, broadcasts or other channels. The README is the narrower and more credible account.
- **"Completely free" is true of the licence, not of the running.** The choice it offers is real: do Meta's app setup and review yourself, or pay the sponsor to skip it. On top of that come a database, a queue, a worker that must stay up, and an account of the right kind. That is the trade the README states plainly and the video skips: a subscription against a weekend of setup and the upkeep after it.
- **The page in the video is out of date in the project's favour.** It shows 1.1k stars; the repository has 3,776. The forking pattern — one fork for every two stars — fits a project people deploy as their own copy.
- **It stays inside the rules by design.** Official API, documented rate cap, no password, no browser automation. That is the difference between a tool that can be suspended with you and one that simply stops when the platform changes.
- **Only relevant to an Instagram comment-to-DM campaign.** Nothing in this setup runs one, so there is nothing to install. Should that start, the question to answer first is the Meta app review: it is the part that costs time, and the part the sponsor sells a way around.
- **The funnel:** the "full setup guide" offered for a comment is the project's own setup document, public on GitHub.
- **Skepticism gates:** (1) The poster is not the author: the account promotes a third-party repository. (2) Posted date, likes and the five comments not exposed or unread. (3) The 750-replies cap is the README's statement, not checked against Meta's documentation. (4) Zernio's price was not looked up. (5) The on-screen text was read behind a head that covers part of the page. (6) Nothing was installed or run. (7) OCR was not run.
- **No task.**

## Links

- [[2026-12-11-ethanknowsai-five-claude-connectors]] — the same comment-for-a-guide format, the day before; there the guide was a recycled list, here it is the project's own documentation
