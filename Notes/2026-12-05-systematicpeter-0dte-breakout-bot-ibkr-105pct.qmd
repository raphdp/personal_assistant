---
title: "Peter (@SystematicPeter) — 0DTE volatility breakout bot after 2.5 years: Interactive Brokers shows +105.32% total return since inception, 100% automated, limit orders both sides; the first ~18 months sat between +10% and +42% before twelve short rises made the record"
source: https://x.com/SystematicPeter/status/2128875479805620593
captured: 2026-12-05
tags: [trading, twitter, 0dte, options, breakout-systems, intraday, volatility, automated-trading, execution, limit-orders, interactive-brokers, live-track-record, equity-curve, systematicpeter, skepticism]
kind: both
---

**Author:** Peter - Cracking Markets (@SystematicPeter; ≈10.6k followers at the 5 Nov capture; a LinkedIn result at capture names him Petr Podhajsky, "Founder of CrackingMarkets.com") · posted 2026-12-04 15:34Z (19:34 Dubai) · received 2026-12-05T17:23:39Z (21:23 Dubai; WhatsApp, direct from the user — not the RDP-30 relay) · 428 likes · 57,768 views · 21 replies (via fxtwitter; reposts not exposed). **Eighth capture from this account.** Text recovered FULL via fxtwitter (451 characters) — the syndication feed stopped at "how the bot is ", on a t.co that is the tweet's own photo. One photo (2048×1276): an Interactive Brokers "Performance" dashboard screenshot — axis OCR'd, the curve pixel-read at capture, the calibration checked against the printed +105.32% (the trace ends at +106.2%). The 21 replies were not read. Image preserved at `rdp_media/2128875479805620593/` (outside the vault).

## Summary

**The tweet (4 Dec), in full:**

> I've been trading intraday volatility breakouts with 0DTE options for 2.5 years. The strategy is 100% automated.
>
> It took a while to get the details of the execution script right. Switching to limit orders for both entries and exits helped, and I'm happy with how the bot is trading.
>
> The strategy has made money in both directions. The bot buys calls on upside breakouts and puts on downside breakouts, so on each trade I risk only the premium I pay.

**What is new versus the 23 Sep equity-high post** ([[2026-10-01-systematicpeter-breakout-equity-high]], whose photo was never opened): the whole history, from the broker rather than the author's own plot. The screenshot is IBKR's Performance view, "ALL" range, **+105.32% "Total return since inception"**, no benchmark overlaid and no dates on the x-axis. IBKR's Performance figure is a time-weighted return — said by users explaining the app in two forum threads found at capture, not read from an IBKR document — so deposits and withdrawals should not inflate it. The account's start date, size and cash flows are not shown.

**The chart, pixel-read.** Calibration on the five tick labels (+0% to +100%): 72.2 px per 25 points, residuals under 0.15 points. "Position" below is share of chart width, not a date. Reading error ≈±1 point.

| Position | Return since inception |
|---|---|
| start | ≈+1% |
| 0.10 | first spike to ≈+31% |
| 0.11 → 0.21 | back to ≈+11% |
| 0.26 | ≈+35% |
| 0.31 | first peak ≈+42% |
| 0.44 | trough ≈+11% |
| 0.59 | jump to ≈+55% |
| 0.72 | ≈+70% |
| 0.76 | ≈+51% |
| 0.87 | ≈+83% |
| 0.91 | jump to ≈+92% |
| 0.95 | ≈+86% |
| end | ≈+106% (printed: +105.32%) |

- **Slow first two-thirds.** 43% of the chart sits under +25% and 59% under +50%. Halfway along, the account was up ≈+31%; three-quarters along, ≈+52%.
- **Twelve vertical rises make the record.** Climbs of 9 to 33 points, each within two to four pixel columns (one to two trading days, if the chart spans 2.5 years), sum to ≈169 points against a net gain of ≈106 — everything else on the chart nets ≈−63 points. The largest: ≈+33 points at position 0.59, ≈+21 at 0.30, ≈+20 at 0.91, ≈+15 on the last step (0.98), ≈+12 at 0.10 and at 0.47.
- **Losses bleed, gains jump.** The steepest single-column fall is ≈2.4 points; at ≈2.7 px per trading day, a fall confined to one column can be no more than ≈6–7 points, against single rises up to five times that size. It is his own 23 Sep sentence made visible: "plenty of losing trades, stretches of going nowhere, then a few big winners".
- **Three early give-backs, each more than half the profit made so far.** ≈+31% → ≈+11% (positions 0.11–0.21), ≈+35% → ≈+15% (0.26–0.28), and the deepest, ≈+42% → ≈+11% (0.31–0.44): −30 points, or **−21.5% of the account's value at the peak**. The old high was not regained until the 0.59 jump — 28% of the chart's width, ≈8–9 months on the same assumption. The later two are shallower: −19 points (−11.4%) and −16 points (−8.9%).
- **A third of the gain is the last tenth.** ≈32 of the ≈106 points were added after position 0.91.

**The system behind it, from his own site** (found at capture; read through search excerpts — the July article's result tables and figures were not read):

- Breakout levels: the daily open ± a multiple of ATR. One trade per market per day, the first valid breakout; the edge is that "some trading days expand strongly in one direction".
- 0DTE version: when the underlying closes a one-minute bar beyond the level, buy an in-the-money call or put with a limit order at that bar's option price; if it is unfilled within a minute, re-price the limit off the next one-minute close; hold to the end of the day. No stop-loss: "the maximum loss is the premium paid". The first live version bought with market orders at the breakout — "the slippage can be significant".
- He plans a ≈50/50 risk split between this and the ETF / micro-futures variant (2R-delayed trailing stop).
- His page for the ETF/futures implementation quotes: forward-test simulation 26.86% annualised, max drawdown −10.27%, Sharpe 1.39; his live IBKR account for it 40.2% annualised, −12.06%, Sharpe 1.42. Those are the *other* variant — no Sharpe or drawdown is published for the options account; this chart implies ≈−21%.
- The same page shows the options account at **+101.87% as of 26 Nov 2026** — 3.45 points below today's print, eight days earlier.
- That page is also the sales page of a paid "Implementation Program: Intraday Breakout Formula" (pricing and registration; a "qualified-access model" said to "manage market capacity"), and the July article promises the updated IBKR tools "to traders who joined my implementation program".

## Why it matters

- **The strongest evidence tier so far from this account, with limits.** A broker-computed, flow-adjusted return over 2.5 years from a named trader outranks the self-plotted backtests elsewhere in the vault. It is still one screenshot of an account nobody else can audit, published on a page whose job is to sell a program — the same mix as [[2026-12-05-zenomtrader-year-review-sharpe-split-earnings-roadmap]].
- **+105% in 2.5 years is ≈33% a year compounded, and the path is the point.** For roughly the first 18 months (on the 2.5-year assumption) the account went nowhere net and took three drawdowns of 15–21% of its value; about a dozen one-or-two-day rises carry the whole record. That is the breakout payoff in numbers — many small premium losses, a few trend days — and it matches [[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]] (two windows, 83% of the PnL). Compare the smooth 35%-CAGR overnight curve of [[2026-10-15-systematicpeter-mean-reversion-oos-high]].
- **A consistency check that holds, loosely.** If inception was around mid-2024, the +20-point rise at position 0.91 lands in September 2026 — the month of his "What a month" equity-high post — and the final +15-point step in late November, where his site dates the +101.87% print. Two independent posts line up with the chart's shape; neither proves the dates, because the axis shows none.
- **The honest sentence is the second one.** "It took a while to get the details of the execution script right. Switching to limit orders for both entries and exits helped." The edge survived being executed badly at first, and execution was the fixable part. For anyone copying the idea, the limit-order re-pricing rule is the transferable detail; the ATR multiple, strike choice and premium per trade were not in what was read.
- **Skepticism gates:** (1) One un-auditable screenshot: no trade log, account size, trade count, win rate or average premium. (2) "Since inception" is the account's inception, not necessarily the bot's — the start date is not shown, and "2.5 years" is the author's rounding. (3) A time-weighted return says nothing about capacity: "a few hundred dollars per contract" is his own figure for the capital need. (4) The curve was read off a compressed screenshot (±1 point), and every time statement assumes the chart spans exactly 2.5 years. (5) The site figures come from search excerpts; the article's tables and figures are unread — task filed. (6) The record sits on a paid program's sales page. (7) The 21 replies were not read. (8) The decay warning in [[2026-09-16-guirao-breakout-decay-2026]] applies to the breakout class, not provably to this system.
- **Task filed:** read the two breakout write-ups in full for the tables, figures and exact 0DTE rules.

## Links

- [[2026-10-01-systematicpeter-breakout-equity-high]] — the same bot on 23 Sep 2026: "What a month", photo unopened; today's chart is that curve in full
- [[2026-11-05-systematicpeter-intraday-russell-mean-reversion]] — his other intraday system (mean reversion, abandoned): the third member of the family
- [[2026-09-04-systematicpeter-why-publish-research]] — why his rules are public at all
- [[2026-10-15-systematicpeter-mean-reversion-oos-high]] — the smooth 35% CAGR curve, for contrast with this path
- [[2026-10-27-margincall4-l-s-breakout-portfolio-addition]] and [[2026-11-02-margincall4-bos-intraday-l-s-qqq-variants]] — other long/short intraday breakout evidence in the vault (backtests)
- [[2026-10-26-onlybreakouts-market-mapping-time-grid]] — the multiple-testing haircut to apply before rating any intraday breakout cell
- [[2026-10-01-milk-man-options-algo-forward-test]] — another short-options track record, 52 trading days old at capture
- [[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]] — same shape: a few windows carry the whole record
- [[2026-12-05-zenomtrader-year-review-sharpe-split-earnings-roadmap]] — track record and business on the same page
- [[2026-09-16-guirao-breakout-decay-2026]] — breakout edges getting harder since 2026
