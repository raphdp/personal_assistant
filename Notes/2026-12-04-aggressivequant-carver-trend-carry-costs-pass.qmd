---
title: "AggressiveQuant (EGP Capital) — Carver's trend + carry futures system (AFTS strategy 11) cleared their 0.8 standalone Sharpe bar gross (0.81), fell to 0.54 after modelled micro-contract costs, and was passed over because it overlapped their existing trend book (simulated correlation 0.41); after-cost sub-period Sharpe decays 0.72 → 0.62 → 0.31"
source: https://x.com/AggressiveQuant/status/2127736469406310525
captured: 2026-12-04
tags: [trading, twitter, futures, trend-following, carry, carver, advanced-futures-trading-strategies, transaction-costs, backtesting, sharpe, strategy-evaluation, portfolio-fit, aggressivequant, egp-capital]
kind: reference
---

**Author:** @AggressiveQuant (display name "EGP Quantitative"; the chart is credited "EGP Capital research" — EGP Capital, egpcapital.com.au, an Australian systematic fund manager) · posted 2026-12-01 12:08Z · received 2026-12-02T06:11:53Z (WhatsApp via RDP-30, flash intake → RDP-1672; routed to the Librarian two days later, so captured 2026-12-04) · 120 likes · 13,696 views · 5 replies (via fxtwitter; syndication nulls likes/views). Text recovered FULL via fxtwitter — the syndication version cut off on the first t.co. One chart: title, legend and footnote OCR'd, curve values pixel-read at capture (image preserved at `rdp_media/2127736469406310525/`).

## Summary

**What was tested.** "Rob Carver's trend + carry futures system" — strategy 11 in *Advanced Futures Trading Strategies* (Carver, 2023), the combined trend + carry system: **60% trend signals at several speeds, 40% carry** (the yield from rolling each contract), every position sized by volatility and adjusted continuously. Stated rationale: trend pays in big moves and crises, carry in quieter markets, so each should smooth the other. The tweet gives no instrument list beyond "liquid futures" and no parameter detail.

**Result — all simulated** (hypothetical backtest, Norgate data, 2 Jan 2003 – 23 Nov 2026, Real Test platform, per the chart footnote):

| Measure | Value |
|---|---|
| Standalone Sharpe before costs | 0.81 — clears their 0.8 bar by 0.01 |
| Standalone Sharpe after modelled micro-contract commissions, slippage and roll costs | 0.54 — "taking about a third of the simulated return" |
| Sub-period Sharpe, as stated (after costs — see the reading check below) | 0.72 (2003–08) · 0.62 (2009–17) · 0.31 (2018–26) |
| Correlation with their existing futures trend book | 0.41 (simulated) |
| Portfolio test | adding it **lowered** the portfolio's simulated risk-adjusted return → passed |

Closing question: "How much of a published system's edge do you assume survives your own trading costs?"

**Reading check — the sub-period Sharpes are after costs, not gross.** The tweet does not say which. Their year-weighted mean is ≈0.53, matching the stated 0.54 full-period after-cost figure; a 0.81 gross full-period cannot be built from sub-periods that all sit at or below 0.72, because a full-period Sharpe is a volatility-weighted average of its sub-period Sharpes. The chart's slopes agree: against a ≈15.5% calibrated volatility of notional, 2018–26 grosses ≈8 points/yr (≈0.5) and nets ≈4.3/yr (≈0.27, close to the stated 0.31).

**The chart, pixel-read.** Simulated cumulative return on a fixed notional (non-compounded): a before-costs line, an after-costs line, and the "lost to trading costs" wedge between them. Values at the year-label columns, read as the centre of each line against the 0–300 gridlines (±3 points per line):

| | 2004 | 2008 | 2012 | 2016 | 2020 | 2024 | Nov 2026 |
|---|---|---|---|---|---|---|---|
| Before costs | ≈20 | ≈56 | ≈148 | ≈211 | ≈242 | ≈288 | ≈298 |
| After costs | ≈16 | ≈31 | ≈110 | ≈163 | ≈166 | ≈198 | ≈202 |
| Lost to costs | ≈5 | ≈24 | ≈38 | ≈48 | ≈76 | ≈90 | ≈97 |

- Both curves peak around 2024 (≈301 gross / ≈212 net) and end the sample slightly below that (gross −3, net −10 points).
- The wedge is ≈97 points ≈ 32% of the gross cumulative return — in line with the Sharpe ratio (0.54 / 0.81 = 67%).
- Internal consistency check: ≈12.5%/yr gross ÷ 0.81 and ≈8.4%/yr net ÷ 0.54 both imply ≈15.5% annualized volatility on notional, so the pixel-read agrees with the stated Sharpes.
- The cost drag averages ≈4 points of notional per year but is not steady: the wedge widens ≈28 points over 2016–2020 against ≈10–20 points in the other four-year blocks. (Read off a chart, not their cost ledger.)
- Slope by block, gross / net in points per year: 2008–12 ≈23 / ≈20 · 2012–16 ≈16 / ≈13 · 2016–20 ≈8 / ≈1 · 2020–24 ≈11 / ≈8. Net of costs the system made roughly nothing from 2016 to 2020, and only ≈3 points in total from 2024 to Nov 2026.

**Context found at capture.**

- **The strategy is public and re-creatable.** QuantConnect (Derek Melchin, Sept 2023) published a LEAN re-creation of AFTS strategy #11 — "several EMAC trend forecasts and several carry forecasts" — with code: https://www.quantconnect.com/research/16001/combined-carry-and-trend ("Carver doesn't endorse and hasn't reviewed this implementation"). The page reports a 0.749 Sharpe for July 2020 – July 2023 on its universe, against 0.294 for fast trend alone (per its results section as surfaced in search; the section was not re-read in full).
- **Who is judging.** EGP Capital runs The Aggressive Fund (launched 1 Jan 2025) and writes that "with the addition of our futures strategies" the fund's optimal size is about $50m — the 0.8 standalone bar plus a portfolio test is their intake filter for those futures strategies. Its own fund page states the implemented portfolio "has underperformed backtesting" (6.8% p.a. net, Sharpe 0.39x since launch, as stated there): the firm applies to other people's backtests the haircut it has lived with on its own.

## Why it matters

- **Costs take a third — and the decay takes more.** The vault's running thread: [[2026-11-27-glancszpigel-stat-arb-portfolio-optimization-equal-weight-wins]] (gross 0.84 → 0.07 at 2 bps), [[2026-11-28-sueppel-macro-quantamental-fx-carry]] (every headline Sharpe pre-cost), [[2026-10-21-setupalpha-trend-system-robustness-tests]] (cost stress as a standard robustness test). This adds a slow, well-documented futures system to the list: a third of the return goes to costs. But the after-cost Sharpe falling 0.72 → 0.62 → 0.31 across the three eras is the larger loss: the cost drag is roughly a constant ≈0.27 Sharpe units (0.81 − 0.54), while the 2018–26 slice sits ≈0.4 below the 2003–08 slice. Even before costs the last decade grosses only ≈0.5 (≈8 points/yr of notional) — under the bar. A single full-sample backtest Sharpe hides that; ask for the sub-period cut.
- **"After costs" is not one number — it is strategy × account size × contract granularity.** EGP models *micro-contract* commissions and slippage, the right assumption for a fund its size. Carver's own 2015 simulation of his broader system (qoppac.blogspot.com, "Simulating my futures system", £500k account) lost 0.06 Sharpe to costs (0.94 → 0.88) *after* dropping fast rules on expensive instruments. Different system, era and capital — not like-for-like — but the contrast says the "third lost to costs" is a property of EGP's setup as much as of the strategy. Compare [[2026-11-09-zenomtrader-verified-only-costs-sharpe]]: verified-track-record strategies held a median 0.9 Sharpe after "realistic trading costs" on QuantConnect — whose cost model, which contracts and which period decide the answer.
- **The decisive filter was the portfolio test.** The system *passed* the standalone bar; what sank it was 0.41 correlation with a trend book they already run — little marginal diversification, lower portfolio risk-adjusted return. "Passed" here means redundant for *their* book, not "bad strategy". Same principle as [[2026-11-17-systemtheoryhq-portfolio-of-systems]] seen from the other side: a system is worth what it adds to the combination.
- **Carver's numbers replicate; that is not the question.** [[2026-11-05-zenomtrader-verified-author-sharpe-split]]: Carver's and Concretum's published numbers reproduced 9 of 10. Replication fidelity and post-cost, post-decade profitability are separate issues.
- **Skepticism gates:** (1) Every number is "simulated" — EGP's test on Norgate data, not Carver's; instrument universe, forecast speeds, vol target and cost assumptions are not disclosed in the tweet. (2) 0.81 against a 0.8 bar is a coin flip: the standard error of a Sharpe estimated over ≈24 years is roughly ±0.24 (iid approximation), so the "clear" is noise. (3) The chart is fixed-notional and non-compounded — no drawdown, turnover, capacity or per-instrument contribution given. (4) The 0.41 correlation is specific to a book that already carries futures trend and carry. (5) Pixel-read values carry ±3 points per line and assume the axis is percent of notional (the axis label was not legible in OCR). (6) The 5 replies were not readable through the anonymous APIs; the QuantConnect 0.749 figure is single-sourced from its page excerpt.
- **Reference only — no task.** It is a verdict on someone else's system, nothing to run. If the trend-following queue ever cost-stresses its own futures work, the public LEAN re-creation of #11 is the ready-made reference, next to [[2026-10-26-lucasjoly-thesis-ctafutures-trend-research]] (a Carver-framework trend + carry composite at institutional depth) and [[2026-10-24-concretum-clenow-trend-model-etfs]] (Clenow's model versus the SG CTA index net of costs). For reading a lone 0.81 backtest Sharpe: [[2026-10-24-dmartin-deflated-sharpe-ratio]].

## Links

- [[2026-11-27-glancszpigel-stat-arb-portfolio-optimization-equal-weight-wins]] — costs decide the ranking (gross Sharpe is the bait)
- [[2026-11-28-sueppel-macro-quantamental-fx-carry]] — carry lane: every headline Sharpe pre-cost
- [[2026-10-21-setupalpha-trend-system-robustness-tests]] — cost stress as a standard robustness test for trend systems
- [[2026-11-09-zenomtrader-verified-only-costs-sharpe]] — the other side of "with costs": median 0.9 under QuantConnect's cost model
- [[2026-11-05-zenomtrader-verified-author-sharpe-split]] — Carver as a verified-track-record author: published numbers reproduced 9 of 10
- [[2026-11-17-systemtheoryhq-portfolio-of-systems]] — value lives in the combination, not the single system
- [[2026-10-26-lucasjoly-thesis-ctafutures-trend-research]] — Carver-framework futures trend + carry composite (S183)
- [[2026-10-24-concretum-clenow-trend-model-etfs]] — trend benchmark: Clenow's model versus SG CTA net of costs
- [[2026-10-24-dmartin-deflated-sharpe-ratio]] — how much to trust one backtest Sharpe
