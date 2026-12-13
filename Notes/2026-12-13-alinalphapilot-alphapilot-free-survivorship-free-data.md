---
title: "量化Alin quoting AlphaPilotHQ — \"all the data on AlphaPilot is free\": a survivorship-bias-free US stock dataset announced as free (22,882 tickers, daily and hourly, 2016–2026, delisted tickers included) — checked on the platform's data page: the datasets are real and browsable, with ticker-to-CIK history and an is-trading flag; access goes through a signed-in account and an agent setup prompt, and the page does not say whether prices are adjusted or how a delisting's last bar is treated"
source: https://x.com/alin_alphapilot/status/2131920511106187684
captured: 2026-12-13
tags: [trading, twitter, alin-alphapilot, alphapilot, data, survivorship-bias, point-in-time, delisted-stocks, us-equities, backtesting, dataset, agent-setup, permissions, tool-pitch, verification, skepticism]
kind: both
---

**Author:** 量化Alin (@alin_alphapilot; **second capture from this account**, though posted three hours before [[2026-12-13-alinalphapilot-taker-flow-leverage-answer]]) quoting AlphaPilotHQ, the platform's own account · posted 2026-12-13T01:13:53Z (05:13 Dubai, Sunday) · received 2026-12-13T15:43:42Z (19:43 Dubai, Sunday; WhatsApp, direct from the user) · 5 likes · 1,072 views · no replies; the quoted post has 9 likes and 1,339 views and is complete (359 characters) — its "free access in reply" is a self-reply the API does not expose. No images. Checked at capture: the platform's data page (read in part), its front page and its agent-setup page. Nothing was downloaded, installed or signed into.

## Summary

**The quote-tweet, translated:** "Yes, that's right. All the data on AlphaPilot is free!"

**The quoted post, from @AlphaPilotHQ, in full:**

> Hedge funds pay $10,000+/yr for survivorship-bias-free US stock data.
>
> We just backfilled 22,882 US equities (daily + hourly, 2016–2026 — including every delisted ticker) and made it 100% free.
>
> Most retail backtests are fake because dead stocks quietly vanish from Yahoo Finance.
>
> Test your strategy against the real graveyard instead. Free access in reply 👇

**What the platform's data page lists** ("Research, backtest and trade with them on AlphaPilot at no data cost"):

| Dataset | Coverage, by the page | Fields shown |
|---|---|---|
| US stock prices, daily | since 2016 | open, high, low, close, volume, trade count, VWAP |
| US stock prices, hourly | since 2016 | the same; "hourly bars include pre-market, after-hours and overnight trading" |
| US fundamentals | since 2014 | trailing revenue, net income, operating and free cash flow; assets, liabilities, equity, shares |
| US events | since 2012 | earnings surprise, trailing dividends, insider buying and selling over 90 days |
| Company profiles | — | name, an ETF flag, an "is actively trading" flag |
| Reported financials | SEC filings | 30 line items per filing "with later revisions", each with the time it became available |
| Ticker history | — | ticker to CIK, with from and to dates |
| Also | — | US macro and Treasury curves since 2015; crypto perpetual prices hourly and daily since 2020; Hong Kong and China A-share data |

The count of 22,882 is the post's; the page prints no total. The sample rows show the universe for what it is: common stock beside ETFs, warrants and units (AAA is a bond ETF; AAC-UN a unit; ATEK-WT a warrant).

**How access works, by the page:** on the site, through its own AI ("already connected to your account"). In one's own code: "Connect AlphaPilot to an agent such as Claude Code or Codex in Agent setup, and it downloads the files for free." The agent-setup page adds: paste its setup prompt into the agent, "it connects AlphaPilot by itself and walks you through signing in in your browser"; connected apps are managed under Settings. The front page describes the product this sits in: strategies trade from "your own on-chain account, secured by Privy" — "Strategies can trade, but they can't move your money out."

## Why it matters

- **It addresses a gate this vault keeps raising.** Survivorship bias is listed as a caveat on a large share of the strategy notes here — twice today: the "500 largest stocks (bias-free)" of [[2026-12-13-margincall4-bad-breath-spy-replacement]] and the "including delisted coins" pool of the taker-flow backtests. A free point-in-time dataset is what turns that caveat into a test, and two replication tasks already filed are waiting for exactly this input.
- **The design details visible on the page are the right ones.** A ticker-to-CIK table with from and to dates handles reused tickers, a classic silent error. An "actively trading" flag separates the living from the dead. Reported financials carry the time each figure became available, which is what point-in-time fundamental tests need.
- **The two things that matter most are not mentioned.** Whether prices are adjusted for splits and dividends — the price table shows raw-looking figures and the events sit in a separate table. And what the last bar of a delisted stock contains: a stock that merely stops trading is not the same as one that returns −30% on its way out, and without that final return "including every delisted ticker" still overstates what a backtest earned. Neither is stated.
- **The comparison is half right.** Institutional-grade data with delisted tickers is priced in the thousands to tens of thousands a year. It is not the only paid kind — cheaper feeds with delisted names exist — so "free" is a real drop in price, not the first time the thing is available.
- **Free is the doorway to a trading product.** The data draws researchers to a platform that executes strategies from an on-chain account. Getting the files in one's own code means giving an agent a prompt that signs it into that account — the case where the rule from [[2026-12-11-ethanknowsai-five-claude-connectors]] applies: an empty account, and trading permissions off, until the data alone has proved worth the connection.
- **Skepticism gates:** (1) Translated from the Chinese; the quoted post is in English. (2) The 22,882 figure and "every delisted ticker" are the post's claims, not confirmed on the page. (3) Coverage and fields were read from sample tables, not from the files. (4) The upstream vendor, the licence, the download size and any rate limits are not stated. (5) The "free access" self-reply was not read. (6) An hourly close that includes overnight trading is not the exchange close. (7) Nothing was downloaded.
- **Task filed:** pull the daily US set through the agent setup in a sandboxed agent on an empty account, check adjustment and the delisting bar, then re-run one captured strategy on a point-in-time universe.

## Links

- [[2026-12-13-alinalphapilot-taker-flow-leverage-answer]] — the same account three hours later, on the platform's crypto backtests
- [[2026-12-13-margincall4-bad-breath-spy-replacement]] — a "bias-free" universe this dataset could check
- [[2026-09-16-systematicpeter-15pct-exposure-nasdaq-mean-reversion]] — another US-equity backtest that assumes its universe
- [[2026-12-11-ethanknowsai-five-claude-connectors]] — the permission default for a connector that can act
