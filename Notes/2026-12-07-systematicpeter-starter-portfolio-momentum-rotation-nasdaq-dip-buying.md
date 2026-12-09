---
title: "Peter (@SystematicPeter) — a starter portfolio for systematic trading: an \"all weather\" ETF momentum rotation plus Nasdaq dip-buying in one account, 27% a year after fees since 1991 with a 28% max drawdown and Sharpe 1.39; the chart shows each leg sized on the whole account (up to 200% exposure), so the combined curve is about nine-tenths of the product of the two legs"
source: https://x.com/SystematicPeter/status/2129960881782211016
captured: 2026-12-07
tags: [trading, twitter, portfolio, asset-allocation, momentum-rotation, tactical-asset-allocation, nasdaq, mean-reversion, leverage, exposure, backtest, equity-curve, starter-portfolio, systematicpeter]
kind: both
---

**Author:** Peter - Cracking Markets (@SystematicPeter; ≈10.6k followers at the 5 Nov capture) · posted 2026-12-07 15:27Z (19:27 Dubai) · received 2026-12-07T15:59:21Z (19:59 Dubai; WhatsApp, direct from the user — not the RDP-30 relay) · 11 likes · 727 views · 0 replies 32 minutes after posting (via fxtwitter; reposts not exposed). **Ninth capture from this account.** Text recovered FULL via fxtwitter (1,366 characters); the syndication feed stopped at "more than three ", the t.co being the tweet's own photo. One chart (1920×759, "Equity Curve", 1991 to late 2026, log axis): text and layout read by the agent's image reading, levels pixel-read (dollar axis calibrated on the four labels, year axis on the eighteen labels). OCR was not run. Image preserved at `rdp_media/2129960881782211016/` (outside the vault).

## Summary

**The tweet (7 Dec), in full:**

> This could be an interesting portfolio to start with if you're getting into systematic trading. I paired an "all weather" ETF momentum rotation with a strategy that buys dips in the Nasdaq. Both trade infrequently enough to run by hand.
>
> In a backtest spanning more than three decades, the combined portfolio compounded at 27% a year after fees, with a 28% max drawdown and a Sharpe ratio of 1.39. If I were testing something more sophisticated, that's the return I'd want to beat at a comparable drawdown.
>
> On the chart, red is the momentum rotation and green is the long Nasdaq mean reversion strategy. Blue shows both trading in one account. The gray line is the S&P 500 Total Return Index.
>
> Both strategies use the same capital. If the rotation is fully invested when a Nasdaq dip triggers a buy, the mean reversion strategy can use up to another 100% of account equity. At full size, that's $2 in ETF positions for every $1 of equity.
>
> I modeled a $1M account and used proxy funds for the years before the ETFs existed. I could trade the same rules with about $10,000.
>
> If you want rules to backtest, there are plenty of examples of both approaches online. I'd test a simple version of each on its own first. Then I'd run them together with total exposure capped at 100% and again at 200% to see what the extra leverage does to both the return and the drawdown.

**The chart, pixel-read.** $1M at the start of 1991, each line read at the far right where the four are well separated. The combined line reads ≈28% a year against the stated 27% — within the reading error of the end points.

| | Combined (blue) | ETF momentum rotation (red) | Nasdaq dip-buying (green) | S&P 500 total return (grey) |
|---|---|---|---|---|
| End value | ≈$6.7B | ≈$123M | ≈$61M | ≈$43M |
| Multiple | ≈6,800× | ≈126× | ≈62× | ≈44× |
| CAGR over ≈35.8 years | ≈28% | ≈14.5% | ≈12.2% | ≈11.2% |
| Deepest drawdown, as plotted | ≈24% in 2001–2002 (≈27% when the steep runs inside each column are counted; stated: 28%); next ≈13% in 2008 | ≈11% in 2022–2023, ≈10% in 2006 | ≈21% in 2001–2002 | about halved in 2000–2002 and again in 2007–2009 |

Levels along the way, $M (combined / rotation / dip-buying): 1997 ≈3 / 1.9 / 1.7 · 2000 ≈9 / 2.8 / 3.1 · 2003 ≈18 / 3.4 / 5.8 · 2006 ≈48 / 6.0 / 8.5 · 2009 ≈82 / 8.2 / 10.6 · 2012 ≈165 / 12.4 / 14.3 · 2015 ≈461 / 24.8 / 20.2 · 2018 ≈971 / 38.0 / 27.6 · 2021 ≈1,697 / 52.2 / 35.5 · 2024 ≈2,985 / 70.9 / 46.0 · end ≈6,700 / 121 / 62. In 2026 the combined line ran from ≈$5.9B to a peak of ≈$7.2B and closed ≈$6.7B, ≈7% below that peak; the dip-buying leg stayed between ≈$57M and ≈$62M all year.

**What the arithmetic says about the "portfolio".** Each leg alone compounds at 12–15% a year; (1.145 × 1.122) − 1 = 28.5%, against ≈28% for the combined line. Measured column by column since 2005, the combined curve is between 0.89 and 0.94 of (rotation × dip-buying ÷ start), median 0.91. In other words the blue line is both legs compounded on the *same* account equity — each one sized to the whole account, so that up to $2 of positions sit on $1 of equity — less about a tenth of the product. The 27% is what two 12–15% strategies look like when each is given the other's capital to trade.

**Where the drawdown came from.** The deepest one (2001–2002) is the Nasdaq dip-buying leg's ≈21% fall, carried at full size in an account that was also fully invested elsewhere; the rotation leg did not fall then. The two types did diversify in 2008, when the combined line lost ≈13% against an S&P that about halved.

**Open question.** On 11 Nov he posted that the drawdown of his stock-level Nasdaq-100 long mean-reversion model "reached about 40%" in November, against a previous maximum of about 20% (his post, as surfaced by search). The dip-buying leg on this chart shows nothing of the kind in late 2026. Either it is a different system (index-level dip buying rather than a stock universe) or the chart stops before that fall; the tweet does not say.

## Why it matters

- **The 27% is a statement about exposure as much as about edge.** Two unglamorous legs at 12–15% become 27% only because each trades the whole account. The fair questions are the ones he names himself: each leg alone, then the pair capped at 100% and again at 200% — what the extra leverage adds to return and to drawdown. Any comparison of a new idea against "27%" that is run at 1× exposure is comparing against a 2× benchmark.
- **A usable bar for the replication queue.** "If I were testing something more sophisticated, that's the return I'd want to beat at a comparable drawdown." 27% a year, 28% max drawdown, Sharpe 1.39, two simple infrequent systems, run by hand — that is the hurdle a candidate must clear *at the same exposure*.
- **The drawdown shows where the risk sits.** Dip-buying a crashing Nasdaq is a concentrated bet; in 2001–2002 it cost the combined account about a quarter of its equity even with a rotation strategy alongside. That is the same lesson as his 11 Nov post on the stock-level model (a drawdown twice its backtest maximum), and the reason his own next step is to cap total exposure.
- **Consistent with how he publishes.** No rules in the tweet, but he points to the public ones: his Nasdaq dip-buying model has full rules and a free backtester ([[2026-10-15-systematicpeter-mean-reversion-oos-high]]), and the rotation side is the momentum family he runs with volatility targeting ([[2026-11-19-systematicpeter-vol-targeting-ndx-momentum]]). The approach — simple parts, stated assumptions, "test a simple version of each on its own first" — is why this account sits at the top of the vault's disclosure hierarchy ([[2026-09-04-systematicpeter-why-publish-research]]).
- **Skepticism gates:** (1) A 35-year in-sample backtest, author-rendered, with proxy funds standing in for the years before the ETFs existed. (2) No rules in the tweet: universe, rebalance frequency, rotation signal and dip-buy trigger are unspecified. (3) "After fees" — whether margin interest on the second 100% is included is not stated. (4) Sharpe periodicity and reference rate are not stated. (5) Levels are read off a compressed chart (±3% on the log axis; the end values, where the lines are far apart, are the reliable ones), and drawdowns "as plotted" are shallower than daily-close drawdowns — the stated 28% sits between the two readings. (6) The S&P line's drawdowns are read roughly. (7) The tweet was 32 minutes old at capture: 11 likes, no replies. (8) OCR was not run. (9) How this dip-buying leg relates to the stock-level model that drew down 40% in November is not stated.
- **Task filed:** replicate the two-leg portfolio at 100% and 200% exposure caps, each leg alone too.

## Links

- [[2026-09-16-systematicpeter-15pct-exposure-nasdaq-mean-reversion]] — the Nasdaq mean-reversion leg's lineage: rules-level capture, 15% average capital use
- [[2026-10-15-systematicpeter-mean-reversion-oos-high]] — that model at a new out-of-sample high; the public rules and backtester
- [[2026-11-19-systematicpeter-vol-targeting-ndx-momentum]] — the momentum-rotation side of his book, and its sizing dial
- [[2026-09-04-systematicpeter-why-publish-research]] — why the rules are public
- [[2026-11-27-quantifiedstrategies-9-etf-dual-momentum-rotation]] — another ETF momentum rotation in the vault (10.4% CAGR, 15% max drawdown), for the rotation leg's plausible range
- [[2026-09-13-cointradernik-regime-rotation-rr-pro]] — the TAA benchmark family: beat the index with less volatility, at 1× exposure
- [[2026-09-09-p123-five-etf-rotation]] — the vendor-pole rotation capture to replicate on the same window
