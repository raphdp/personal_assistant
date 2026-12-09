---
title: "ZenomTrader — answer to \"you don't release good strategies for free\": all 12 free-Discord strategies, equally weighted, each tracked out-of-sample from its release date — +26% in 29 months (about 10% a year), 10% max drawdown, profit factor 1.27, Sharpe 1.10, 20 of 29 months up; the per-strategy table shows profit factor falling after release on 11 of 12 legs"
source: https://x.com/ZenomTrader/status/2130261474664649005
captured: 2026-12-09
tags: [trading, twitter, zenomtrader, free-strategies, out-of-sample, post-publication-decay, portfolio, profit-factor, sharpe, drawdown, discord, replication, skepticism]
kind: both
---

**Author:** ZenomTrader (@ZenomTrader) · posted 2026-12-08 11:21Z (15:21 Dubai) · received 2026-12-09T09:48:03Z (13:48 Dubai; WhatsApp, direct from the user — not the RDP-30 relay) · 145 likes · 12,522 views · 14 replies (via fxtwitter; reposts not exposed). **Seventh capture from this account.** Text complete via fxtwitter (811 characters); the syndication feed stopped at "out-of-sample ", the t.co being the tweet's own photo. Two images: the portfolio chart (2048×1114) and a per-strategy table (1824×1588). The chart's text was read by the agent's image reading, then the curve pixel-read with a linear scale pinned on the flat start (0%) and the printed end (+26%), the date axis calibrated on eight of the ten month labels (residuals within 1.3 days); the table was read by the agent's image reading and its arithmetic recomputed. OCR was not run. The 14 replies were not read. Images preserved at `rdp_media/2130261474664649005/` (outside the vault).

## Summary

**The tweet (8 Dec), in full:**

> People are saying that I don't release good strategies for free.
>
> So I took every single strategy I've ever released in my free Discord, including both the winners and the losers, and aggregated them into an equally weighted portfolio.
>
> What you see below is their out-of-sample performance, with each strategy tracked from its original release date.
>
> 12 publicly available strategies combined into a single portfolio, after trading costs:
>
> - Total return: +26%
> - Maximum drawdown: 10%
> - Profit factor: 1.27
> - Sharpe ratio: 1.10
> - Profitable months: 20 out of 29 (69%)
>
> Nothing was excluded, cherry-picked, or removed based on performance.
>
> All 12 strategies, including their full source code, are publicly available in my free Discord, and anyone can verify their performance from their original release dates.

**The per-strategy table**, headed "Since release, after costs, at your settings:" (profit factor before release → since release):

| Strategy | Trades since | PF before → since |
|---|---|---|
| MACD Mean Reversion, NQ daily | 30 | 1.88 → 2.52 |
| IBS Daily, QQQ, long | 23 | 2.94 → 2.38 |
| Overnight Drift, 1 min bars | 120 | 1.42 → 1.35 |
| Multi Symbol Portfolio, default | 761 | no earlier data → 1.31 |
| Recession Buster, SPY / QQQ | 65 / 60 | 1.58 / 1.49 → 1.25 / 1.07 |
| Monday Turnaround, NQ daily | 14 | 3.06 → 1.11 |
| Daily Bias ORB | 166 | 1.18 → 1.08 |
| Channel Breakout, Length 50, long | 309 | 1.16 → 1.03 |
| Dual EMA, 15 min | 416 | 1.30 → 1.01 |
| VWAP Breakout, 5 min regular hours | 530 | 1.10 → 0.98 |
| Opening Range, 15 min, held overnight | 180 | 1.28 → 0.95 |
| BTC Donchian 4h | 42 | 1.66 → 0.81 |

Recomputed: of the twelve legs with earlier data, **one improved and eleven declined**; the median profit factor fell from 1.46 to 1.08, and the median leg kept 80% of its earlier figure (range 0.36 to 1.34). Three legs are now below 1.00 — losing after costs. Four legs have fewer than 45 trades since release.

**The chart, pixel-read** ("My 12 public strategies as one portfolio, since each was posted, after costs"; the curve runs from about mid-May 2024 to 27 Nov 2026):

| When | Level |
|---|---|
| May 2024 – Dec 2024 | ≈0% to +1% (flat) |
| 6 Feb 2025 | first peak, ≈+9.7% |
| 31 Mar 2025 | ≈+0.3% — the deepest drop, about 9.5 points, essentially back to breakeven |
| 22 Apr 2025 | ≈+8.3% after the rebound; then ≈+3% in late June |
| 1 Oct 2025 | ≈+6.8% |
| 31 Dec 2025 | ≈+9.9% |
| 26 Feb 2026 | ≈+15.6%; ≈+13% in early March |
| 15 Apr 2026 | ≈+20.6%; ≈+17.5% at the end of April |
| 22 Aug 2026 | ≈+26.7% (the high); about −6 points into late September |
| 27 Nov 2026 | ≈+26% (printed: +26%) |

+26% over 29 months is about **10% a year**; on a 10% maximum drawdown that is a return-to-drawdown ratio of 1.0. About 19 of the 26 points were added in the last thirteen months; the first seventeen months produced about +7%.

**Benchmark, fetched at capture:** the S&P 500 went from 5,522 (July 2024 close) to 7,345 (November 2026 close), **+33% before dividends**, on Yahoo Finance's monthly closes. Its own spring 2025 slide was 6,041 (January) to 5,569 (April), −8% close to close.

## Why it matters

- **The table is the most honest artifact in the series.** A publisher showing that eleven of twelve of his free strategies earned less after release than before — three of them now losing — is the post-publication decay of [[2026-09-16-guirao-breakout-decay-2026]] measured by the person with the least incentive to measure it. It is also the number his earlier posts left out: the replication fleet of [[2026-11-04-zenomtrader-substack-alpha-replication]] showed Sharpes of 1.1–1.35 before release.
- **The aggregate is modest and index-like.** About 10% a year with Sharpe 1.10, against an index that made about 13% a year over the same months. What the portfolio offers is the path: a 10% drawdown against a market that fell hard in spring 2025, and 69% of months up. For anyone who already holds equities, that is a diversifier's profile, not an income.
- **Most of the return is one year.** After seventeen months the portfolio was at +7%; the thirteen months to November 2026 added 19 points. Equal weighting with nothing excluded is the right method for the question asked, but the answer depends heavily on the latest stretch.
- **Consistent with his other numbers.** His costs-in fleet median of about 0.9–0.95 ([[2026-11-09-zenomtrader-verified-only-costs-sharpe]]) and his "real market" Sharpe of 1.24 ([[2026-12-05-zenomtrader-year-review-sharpe-split-earnings-roadmap]]) bracket the 1.10 here. The 3.43 prop-firm figure remains the outlier.
- **Skepticism gates:** (1) "Tracked from its original release date" is his own tracking, not a third party's. (2) "At your settings" leaves the settings, the cost model and the capital weighting unstated. (3) Trade counts are small on four legs (14 to 42 trades), so their profit factors are noisy. (4) The early months of the portfolio are one or two strategies; "Multi Symbol Portfolio, default" has no before-release figure. (5) The curve was read off a chart with no price axis, on a linear-scale assumption, to about ±0.5 point. (6) The S&P comparison is price-only and starts at the July 2024 close. (7) The code is said to be in a free Discord; it was not opened. (8) The 14 replies were not read. (9) OCR was not run.
- **Task filed:** pull the twelve strategies from the Discord and recompute the since-release numbers.

## Links

- [[2026-12-05-zenomtrader-year-review-sharpe-split-earnings-roadmap]] — the previous day's self-review: the "real market" Sharpe of 1.24 these 1.10 sit beside
- [[2026-11-09-zenomtrader-verified-only-costs-sharpe]] — his costs-in fleet numbers
- [[2026-11-04-zenomtrader-substack-alpha-replication]] — the pipeline that produced the strategies, with pre-release Sharpes
- [[2026-11-10-zenomtrader-war-room-darwinex-tribe]] — the paid side of the same catalogue
- [[2026-11-17-zenomtrader-war-room-exclusive]] — the scarcity close
- [[2026-11-05-zenomtrader-verified-author-sharpe-split]]
- [[2026-09-16-guirao-breakout-decay-2026]] — edges getting harder after publication: the same decay, from the outside
- [[2026-11-13-dmartin-unseen-years-retest]] — the discipline that tells decay from noise
