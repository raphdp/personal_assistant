---
title: "Tenebrus (@Tenebrus87) — his Polymarket whale-watcher bot: polls the watched wallets every 5 seconds and pings Telegram the moment one buys; the update adds more wallets, a filter for near-certain \"bond\" buys at 97c+, and pings when his own big positions move 4c+ in 15 minutes or 8c+ overall — built here the same evening on top of the existing wallet watcher"
source: https://x.com/Tenebrus87/status/2131380715572822154
captured: 2026-12-11
tags: [prediction-markets, polymarket, twitter, tenebrus87, whale-watching, wallet-tracking, copytrading, monitoring, telegram, alerting, implemented]
kind: both
---

**Author:** Tenebrus (@Tenebrus87; 734 followers, following 729; bio "Polymarket: Road to $1M. From side hustle to something real."; a Polymarket referral link as the profile website; individual verification) · posted 2026-12-11T13:28:56Z (17:28 Dubai, Friday) · received 2026-12-11, about 22:05 Dubai (18:05Z; Telegram, direct from the user, with "Implement that") · 10 likes · 663 views · 6 bookmarks · 0 replies. **First capture from this account.** The post quotes his own of 2026-12-04T16:20:32Z (20:20 Dubai, Thursday; 20 likes, 2,068 views, 7 replies, unread). Both texts were read in full from the post data. The update carries one image and the original another; both were viewed, OCR not run. Files kept at `rdp_media/2131380715572822154/` (outside the vault).

## Summary

**The original, in full.** "Something I probably should have done a long time ago: finally set up my own whale-watcher bot. Runs on a $5 VPS on AWS Lightsail, checks the wallets I'm watching every 5 seconds and sends me a Telegram alert as soon as one of them buys. There are probably tools out there that do this already, maybe betmoar even has it, but it was a good exercise to get it running myself. That probably could have saved me a lot of money on the Jensen Huang back as NVIDIA CEO market, as some accounts bought early and I could have sold some shares still. At least it can't hurt to have it."

**The update, in full.** "Update: the AWS Lightsail + Telegram setup is working well. Already got a good entry from one of the alerts 👇 Added more wallets to watch, filtered out near-certain "bond" buys (97c+), and it now also pings me when my own big positions move 4c+ in 15 min or 8c+ overall."

**The update's image** is a Polymarket position panel, not an alert: market "Mohammed bin Salman" ($156,050 volume), Yes 2.9¢ / No 97.2¢, a position of 1,136 No at an average of 63.9¢, value $1,103.68 on a cost of $725.49, return +$378.19 (+52.13%). The three figures agree with each other: the return is value minus cost, the value per share is 97.2¢, the quoted ask. This is "the good entry".

**The original's image** is the bot's own Telegram message: "whale_watch test — If you see this, phone alerts work." followed by an "Open market" link.

**What the bot is.** A copy-trading radar with three parts: a poll of a public per-wallet activity feed (no websocket, no chain index), a price filter on what is worth a ping, and a watch on the trader's own positions for the exit side.

## What was done with it here (2026-12-11)

The desk has run a wallet watcher since August: a ping on every new transaction of four wallets, with annualised-return and fee lines, at a 60-second cadence. The tweet's additions were built on top of it the same evening rather than as a second bot:

- **5-second checks.** One resident process instead of one per minute (a process start costs about a second on this host), and the feed's page is requested uncached — its edge cache lasts 15 seconds, which would have quietly turned a 5-second poll into a 15-second one. The first live fill after the change was pinged **9 seconds** after its timestamp, against up to 60 before.
- **The 97c+ filter**, on the two watched wallets only. A buy at 97 cents is parking money for yield; a *sale* of a 98-cent position is left unfiltered because that is the informative one. The own wallets keep every fill: their pings are the trade record.
- **Own-position move alerts.** Positions worth $1,000 or more ping when the price travels 4 cents within 15 minutes, or 8 cents from the first price the monitor saw. Both directions; each position re-arms after an alert and has a 5-minute cooldown.
- **The "Open market" link** on every ping, as in the author's screenshot.
- **Telegram for everything, WhatsApp for the important updates only** — watched-wallet pings, position-move alerts, and an own-wallet fill of $5,000 or more. The mirror had carried every ping for about ten minutes when the user narrowed it.
- Spec and runbook: `lattice-desk/docs/2026-12-11-wallet-watch-whale-upgrade.md`.

## Why it matters

- **The value is the exit, twice over.** The author's stated loss was not a missed entry but shares he could still have sold had he seen the early buyers; his update adds the other exit, a ping when his own position starts to move. Both are reminders that the watcher's job is timing a decision, not making it.
- **Speed is bounded by the feed, not by the poll.** The 9 seconds measured here are mostly the venue's own indexing delay. Below that, a faster poll buys nothing.
- **A price filter is a bet about intent.** "97c+ means bond" removes yield-parking buys and, with them, a whale averaging into a near-certain outcome. Right for a signal feed; wrong for a record of trades — hence one setting per wallet.
- **"8c overall" needs a baseline.** First-seen never floods at start-up but forgets where the position was entered; entry price is the reverse. The first was chosen; the entry price is printed in the alert for context.
- **Against the house thesis.** [[2026-09-01-polymarket-copytrading-filter-thesis]] argues the edge is in niche accounts with small size and a verified record, not in whales. This bot does not pick wallets; it makes whatever list it is given fast. Who is on the list is still the whole question.
- **Skepticism gates:** (1) The 7 replies to the original are unread. (2) The image shows one winning position and the other a test message; no alert that led to the entry is shown. (3) No claim is made about performance beyond "a good entry", so there is nothing to recompute beyond the position arithmetic, which checks. (4) The list of wallets, the size threshold for "big" and the bot's code are all unstated. (5) The market in the screenshot is named only by its header; its resolution date was not looked up.

## Links

- [[2026-09-01-polymarket-copytrading-filter-thesis]] — whom to copy; this note is only the how-fast
- [[2026-08-29-pelosi-nvda-copy-trade]] — another "watch a known account's fills" setup, in options
- [[2026-11-22-bramspm-domer-prediction-market-principles]] — sizing and process on the same venue
