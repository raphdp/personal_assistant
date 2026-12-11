---
title: "Peter (@SystematicPeter) — an SPX put broken-wing butterfly someone backtested at 20% a year after fees, 17% max drawdown, Sharpe 1.32 (short 2× 20-delta puts, long 30-delta and 5-delta puts, 100+ days, 10-day hold, profit at 30% of credit, stop at 1× credit) — \"would you trade this one live?\"; chart pixel-read and payoff geometry computed"
source: https://x.com/SystematicPeter/status/2131048549383299530
captured: 2026-12-11
tags: [trading, twitter, systematicpeter, options, spx, broken-wing-butterfly, short-premium, short-gamma, backtest, drawdown, sharpe, fills, bid-ask, convexity, replication, skepticism]
kind: both
---

**Author:** Peter (@SystematicPeter; Cracking Markets) · posted 2026-12-10T15:29:01Z (19:29 Dubai, Thursday) · received 2026-12-11T05:45:41Z (09:45 Dubai, Friday; WhatsApp, direct from the user) · 167 likes · 9 reposts · 24,170 views · 14 replies (unread). **Tenth capture from this account, the first on options.** Text complete (731 characters, via fxtwitter; the syndication feed cut it at "100 days to"). One photo (1946×962): the equity chart, transcribed by image reading and then pixel-read — the log scale fitted on twelve printed labels (residual within 0.2%), the date axis anchored on the first and last of thirty-five printed date labels, 146 days apart. OCR not run. The payoff geometry was computed with Black-Scholes as an illustration. The backtest's source, data, position size and fill assumptions are named neither in the tweet nor in the image.

## Summary

**The tweet, in full:**

> Quite a few systematic option-selling strategies look appealing. This broken-wing butterfly on SPX is a good example.
>
> In the backtest, it compounded at 20% a year after fees, with a 17% max drawdown and a Sharpe ratio of 1.32.
>
> It uses options with at least 100 days to expiration and holds for 10 days at most.
>
> The trade sells two 20-delta puts and buys one 30-delta put and one 5-delta put, all with the same expiration.
>
> It takes profits intraday at 30% of the opening credit. The stop triggers when the loss equals the full credit.
>
> I can see why traders run setups like this by hand.
>
> But I generally prefer buying options for their convexity and using short options to help pay for the longs. Would you trade this one live?

**What the photo shows.** A chart headed "Funds By Date" on a logarithmic axis, from $100,000 on 1 January 2013 to about $1.30 million at the end of November 2026: 13.0 times in 13.9 years, which is **20.3% a year compounded** — the tweet's 20%.

Calendar-year returns read from the line:

| Year | Return | Year | Return |
|---|---|---|---|
| 2013 | +39% | 2020 | +32% |
| 2014 | +24% | 2021 | +33% |
| 2015 | +20% | 2022 | +8% |
| 2016 | +27% | 2023 | +20% |
| 2017 | +21% | 2024 | +22% |
| 2018 | −6% | 2025 | +14% |
| 2019 | +22% | 2026, to November | +9% |

One losing year in fourteen. The deepest falls on the line:

| Depth | From | To | New high again |
|---|---|---|---|
| −13.2% | 28 Nov 2024 | 6 Apr 2025 | 4 Sep 2025 |
| −13.0% | 23 Sep 2018 | 18 Dec 2018 | 11 Jun 2019 |
| −12.2% | 14 Jan 2018 | 5 Mar 2018 | 18 Jul 2018 |
| −9.8% | 27 Oct 2015 | 21 Jan 2016 | — |
| −9.2% | 6 Feb 2020 | 11 Mar 2020 | — |
| −8.6% | 3 Jan 2022 | 12 Jun 2022 | — |

**Stated against read.** The 20% matches. The **17% maximum drawdown does not appear on the daily line**, whose deepest fall is 13.2%: the difference may be an intraday measure (both exits are intraday) or another basis; the statistics table that would say is not in the image. The Sharpe of 1.32 cannot be read off a line; with 20% a year it implies roughly 15% annual volatility, which the size of the falls is consistent with.

**What the structure is.** A put butterfly with unequal wings: long one 30-delta put, short two 20-delta puts, long one 5-delta put. The tent pays most if the index sits at the short strike at expiry; the wider lower wing leaves a loss if the index falls through it. Computed at an index of 100, with no rates (SPX options are European):

| | Flat 18% | Calm skew 15 / 17 / 24 | Stressed 28 / 31 / 40 |
|---|---|---|---|
| Days | 115 | 115 | 100 |
| Strikes, % below spot | 4.7 / 7.7 / 14.9 | 4.0 / 7.3 / 19.1 | 6.4 / 11.6 / 27.6 |
| Net credit, % of index | 0.12 | 0.26 | 0.43 |
| Most it can make at expiry | 3.1 | 3.6 | 5.6 |
| Most it can lose below the far wing | 4.1 | 8.3 | 10.3 |
| Break-even, % below spot | 10.8 | 10.9 | 17.2 |
| Worst loss as a multiple of the stop | 34 | 32 | 24 |
| Profit target, % of index | 0.04 | 0.08 | 0.13 |

Under the stated management a win banks 0.3 of the credit and a loss costs 1.0, so the break-even win rate is **77%** if every win reaches the target and every loss reaches the stop.

## Why it matters

- **The profile is short premium, and the line shows its signature.** Many small gains, a loss only when volatility jumps: the first quarter and the last of 2018, the COVID weeks, April 2025. It is the same family as the short-dated put spread in [[2026-11-08-milk-man-spx-put-credit-spread-strategy]] and the variance-risk-premium trades in [[2026-11-09-kashin-vix-vix3m-evrp-strategies]], with longer-dated wings.
- **The profit target is small, so fills decide it.** By the illustration, 30% of the credit is about a tenth of a percent of the index per trade. At the index levels of 2013–2015 the credit was some 4–9 points; paying half a 0.30-point spread on four contracts, in and out, costs 1.2 points, or 13–29% of it. At today's index level the same cost is 4–6% of a credit of 20–32 points. "After fees" in a backtest usually means commissions at mid prices; the early, strongest years of this curve are the ones most exposed to that assumption.
- **The stop is not a floor.** A stop at one credit sits at about a thirtieth of the structure's maximum loss. Indices fall by gap, and a gap through the stop fills lower. The 12–13% falls on the line are what that costs at this sizing, which the tweet does not state.
- **The drawdown number is softer than stated.** The line never falls 17%; the deepest read is 13.2%. Either figure is less than one year's average return, which is what makes the record look good: a steady 20% against falls of that size.
- **Peter's own answer is the one the vault already holds.** He prefers long options for convexity and shorts to pay for them — the stance of [[2026-11-16-tradingprotocol-convexity-hl-vault]] and the tail-mispricing reading of [[2026-10-18-milk-man-atr-put-mispricing]]. This trade is the mirror: short gamma, collecting theta far below the spot.
- **What would settle it:** the source and its fill rule, the position size, and a re-run that pays the bid and the ask and slippage at the stop in the four stress windows. [[2026-08-29-milk-spx-strategy-v1-1]] and [[2026-10-21-setupalpha-trend-system-robustness-tests]] list the checks to run before an options backtest goes live.
- **Skepticism gates:** (1) The backtest is not sourced — no platform, data set or methodology is named. (2) Position size and the number of concurrent positions are unstated; "at least 100 days, held at most 10 days" implies overlapping trades. (3) The 14 replies are unread. (4) The statistics box is not in the image, so Sharpe and drawdown are the tweet's figures. (5) The payoff figures are an illustration with assumed skew, not quotes. (6) The line was read to about ±0.5 point. (7) OCR was not run. (8) Nothing was replicated.
- **Task filed:** re-test with conservative fills before answering the tweet's question.

## Links

- [[2026-12-05-systematicpeter-0dte-breakout-bot-ibkr-105pct]] — his earlier options-bot review: a different animal, same question about the record
- [[2026-11-27-systematicpeter-llm-research-workflow-second-brain]] — how he works
- [[2026-11-08-milk-man-spx-put-credit-spread-strategy]] — short premium, one week out
- [[2026-11-09-kashin-vix-vix3m-evrp-strategies]] — harvesting the volatility premium, with sizing
- [[2026-10-18-milk-man-atr-put-mispricing]] — where the edge in short puts is said to sit
- [[2026-11-16-tradingprotocol-convexity-hl-vault]] — the long-gamma side of the same coin
- [[2026-08-29-milk-spx-strategy-v1-1]] — hardening checklist before an SPX options strategy goes live
- [[2026-10-21-setupalpha-trend-system-robustness-tests]] — cost stress as a standard test
