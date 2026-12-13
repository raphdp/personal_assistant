---
title: "量化Alin (@alin_alphapilot) — answering the doubters of an AI-written \"make a wish\" strategy: the 102% a year was 3.4× leverage on a taker-flow factor that makes 26.6% at 1×; the unlevered tests, with public links, give 26.6–31.7% a year at Sharpe 1.62–1.82 and 13–15% drawdown over 2022–2026 — the two public backtest pages match the tweet; its leverage, funding and fee figures do not reconcile"
source: https://x.com/alin_alphapilot/status/2131968369960382763
captured: 2026-12-13
tags: [trading, twitter, alin-alphapilot, alphapilot, crypto-perps, taker-flow, order-flow, market-neutral, leverage, overfitting, look-ahead, survivorship-bias, funding, fees, ai-written-strategy, objective-design, verification, skepticism]
kind: both
---

**Author:** 量化Alin (@alin_alphapilot; an account of AlphaPilot, the platform that hosts the backtests — the post says so itself: "we want to be the biggest quant trading entrance") · posted 2026-12-13T04:24:04Z (08:24 Dubai, Sunday) · received 2026-12-13T15:33:16Z (19:33 Dubai, Sunday; WhatsApp, direct from the user) · 101 likes · 9 reposts · 12,994 views · 8 replies (unread). **First capture from this account.** Text complete (1,878 characters, in Chinese; translated here). No images. It links three public backtest pages: two were read at capture, the third served only its title. Every figure below marked "page" was read off those pages; the arithmetic was recomputed. Nothing was re-run.

## Summary

**The setting.** The author's previous post — asking an AI for a strategy by "making a wish" — went viral, and the replies said: overfitted, look-ahead, "who can stomach a −44% drawdown", and "if it really makes 100% a year, why publish it?" His answer, in four parts:

1. **"102% a year is not a holy grail; it is leverage."** The prompt asked only for "100% a year, Sharpe above 1.5", with no drawdown limit. The AI found an order-flow factor — the share of aggressive buying, "taker flow" — that makes 26.6% a year at 1× with Sharpe 1.62, then, he says, put 3.4× leverage on it to reach the target, at the cost of a −44.7% drawdown. "Live trading should never run it that way."
2. **The parameter sweep.** From January 2022 to November 2026, on a dynamic pool of the top half of perpetual contracts "including delisted coins, against survivorship bias", unlevered, after fees on both sides and historical funding: Sharpe by averaging window — 3 days 1.33, 7 days 1.74, 10 days 1.76, 14 days 1.73, 21 days 1.67, 30 days 1.74 (and 1.72 to 1.96 when rebalanced every three days). A volume-weighted variant gives 1.77 to 1.88. "If only 14 days worked, that would be overfitting."
3. **Three stress tests.** (a) Back to 1× and a rebalance every three days: 31.7% a year, Sharpe 1.82, drawdown 13.2%, every year positive — 2022 +27.2%, 2023 +15.6%, 2024 +23.5%, 2025 +43.5%, 2026 +48.6% — against −92.5% for the equal-weight pool over the same period, with "five years of fees at only −13.2%". (b) Only the most liquid fifth of coins: 35.4% a year, Sharpe 1.45 — "not made of illiquid junk". (c) Funding: over five years the long-short book's net funding was "not a loss but +99.4%, about 8–9% a year of positive carry"; the rest is price.
4. **"Why publish it?"** The factor is no secret and has limited capacity; to draw people to AlphaPilot, "the economic return is much higher than running strategies"; and a personal hope that people stop trading on emotion. He offers 1,000 USDT to anyone who finds look-ahead in the strategy and promises to open-source the engine next week.

**The three linked backtests — the tweet against the pages:**

| Page | Name | Rebalance | Pool | Annual | Sharpe | Max drawdown | Cumulative | Trades |
|---|---|---|---|---|---|---|---|---|
| `1tahvivtnm` | Taker Flow Low-Turnover Neutral | every 3 days | top 50% | 31.69% (tweet 31.7) | 1.82 | 13.15% (13.2) | +286.90% | 86,002 |
| `b3mdzfvt66` | Taker Flow Neutral Unlevered | daily | top 50% | 26.63% (26.6) | 1.62 | 15.34% (15.3) | +219.11% | 195,032 |
| `2cc7yxmsii` | Taker Flow Top Liquid Unlevered | — | most liquid fifth | 35.4% (tweet only) | 1.45 (tweet only) | 24.2% (tweet only) | — | — |

Both readable pages cover 2022-01-01 to 2026-11-30 on daily bars, long-short, "rank-weighted at unlevered exposure", and describe the signal the same way: long coins with strong recent aggressive buying, short those with aggressive selling.

**Checked against the page's own monthly table** (3-day version): 2022 +27.3%, 2023 +15.3%, 2024 +23.6%, 2025 +43.6%, 2026 to November +48.7% — which compounds to 31.7% a year, as stated. Sixteen negative months in fifty-nine; the worst −10.4% (February 2023). The daily version: +16.4%, +20.1%, +22.1%, +38.9%, +34.0%, compounding to 26.5%; its worst month is −14.1% (May 2022).

**Three figures that do not reconcile:**

| Claim | Recomputed |
|---|---|
| 3.4× leverage turns 26.6% into 102% | 26.6 × 3.4 is 90%; compounded it is 123%. 102% needs 3.83× on the simple basis. The drawdown does scale as claimed: 1 − (1 − 0.153)^3.4 = 43%, against the stated 44.7%. The levered run is not linked. |
| Funding "+99.4% over five years, about 8–9% a year" | 99.4% in five years is 14.8% a year compounded, or 19.9% simple. |
| "Five years of fees at only −13.2%" | That is 2.6% a year, on 86,002 trades. The page prints no fee rate, and 13.2% is also the drawdown figure. The equal-weight pool's −92.5% appears as a line on the page's chart, not as a number in its text. |

## Why it matters

- **An objective without a risk limit is met with leverage.** The AI was asked for a return and a Sharpe floor; it delivered by borrowing. That is the same lesson as the morning's reels on agents — a ticket gets what its acceptance criteria ask for, nothing else ([[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]]). The fix is in the spec: a drawdown bound, or a return *per unit of risk*.
- **This is what a proper answer to doubters looks like — and where it stops.** Public links, a parameter sweep, a liquidity cut, a return decomposition, a bounty for look-ahead, a promise of source. The sweep is not linked, the levered run is not linked, the source is promised, and the three figures above do not add up. The author, the engine, the data and the platform are one party. Compare the validation battery in [[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]] and the multiple-testing rule in [[2026-10-26-lucasjoly-thesis-ctafutures-trend-research]].
- **Slowing down paid.** Daily to every three days: return up from 26.6 to 31.7%, Sharpe from 1.62 to 1.82, drawdown from 15.3 to 13.2%, trades cut by more than half. The daily book was paying in turnover what it gained in timeliness — the costs pass of [[2026-12-04-aggressivequant-carver-trend-carry-costs-pass]] in one table.
- **"Not illiquid junk" is half true.** The most liquid fifth made more (35.4%) with a lower Sharpe (1.45) and a deeper fall (24.2%). The small coins added no return; they dampened risk.
- **The bar is low and the conflict is stated.** An equal-weight altcoin pool at −92.5% is not the alternative a market-neutral book is judged against; cash plus funding is. And the author's second reason for publishing is the business: draw traders to the platform.
- **What to check once the code is out:** how delisted coins enter and leave the pool; the sign and timing of funding; that the taker-buy ratio on a bar is not used to trade at that bar's close; the fee rate behind 86,002 small trades; and whether shorts in the tail coins could have been borrowed.
- **Skepticism gates:** (1) Translated from the Chinese; figures in the translation are as printed. (2) The 8 replies are unread. (3) The third backtest's page served only its title, so its figures are the tweet's. (4) The −44.7% levered drawdown is known from the earlier post's screenshots, which were not seen. (5) The parameter sweep and the volume-weighted variant are unlinked. (6) Nothing was re-run; the engine is unpublished.
- **Task filed:** re-run the linked backtest when the engine is open-sourced and reconcile the three figures.

## Links

- [[2026-11-27-sopersone-grokbot-strategy-library-6-backtested-bots]] — the other AI-written, backtested strategy library on file
- [[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]] — a validation battery, by contrast
- [[2026-10-24-dmartin-deflated-sharpe-ratio]] — the deflated Sharpe
- [[2026-10-26-lucasjoly-thesis-ctafutures-trend-research]] — multiple-testing hygiene
- [[2026-12-04-aggressivequant-carver-trend-carry-costs-pass]] — trading speed against cost
- [[2026-12-11-therobertta-goal-loops-vs-verified-playbooks]] — an agent meets the criteria it is given
- [[2026-11-05-zenomtrader-verified-author-sharpe-split]] — whose backtests hold up
