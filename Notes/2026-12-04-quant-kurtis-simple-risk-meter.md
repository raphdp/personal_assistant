---
title: "Kurtis The Quant (@Quant_Kurtis) — simple 4-signal market risk meter (VIX + VIX3M rising, breadth weakening, single-stock volatility, credit stress): one point each, score 0–4, 3+ → cash; public Portfolio123 screen vs equal-weight S&P 500 (RSP): max drawdown −8.94% vs −17.81% at the same return"
source: https://x.com/Quant_Kurtis/status/2128579215897538974
captured: 2026-12-04
tags: [trading, twitter, market-timing, risk-meter, regime-switching, vix, vix3m, market-breadth, credit-spread, drawdown, portfolio123, tactical-asset-allocation, backtest-stats, evidence-hierarchy, quant-kurtis]
kind: both
---

**Author:** Kurtis The Quant (@Quant_Kurtis) · posted 2026-12-03 19:56Z · received 2026-12-04T05:17:02Z (WhatsApp via RDP-30, flash intake → RDP-1669). Engagement at capture (fxtwitter): 247 likes · 10 replies · 17,221 views (reposts not exposed). One attached photo — a Portfolio123 screen-summary stats card, read by OCR ([pbs.twimg.com/media/HYo7a6kbwAA-m2S.jpg](https://pbs.twimg.com/media/HYo7a6kbwAA-m2S.jpg?format=jpg&name=large)). No quoted tweet. The syndication API truncated the text at "Market https://t.co/…"; the full 771-character text was recovered via fxtwitter. The trailing t.co resolves to the tweet's own photo, not an article — the only real link is the Portfolio123 screen spelled out in the text. Second capture from this author, after [[2026-09-05-quant-kurtis-unexpected-gross-profit]].

**What the tweet says.** "A number of years ago I made a simple market risk meter. Only 4 basic signals. This is how it works..."

## Summary

**The system — a 0-to-4 risk score, one point per signal:**

1. **Rising volatility** — VIX and 3-month VIX are both above normal levels and climbing.
2. **Breadth weakening** — fewer stocks are in uptrends, or participation is dropping fast.
3. **Market volatility** — individual stocks are swinging much more than usual.
4. **Credit stress** — junk bond yields are rising faster than Treasury yields, so lenders are demanding more to take risk.

**Rule:** each signal adds 1 point. Score 2 or less → stay invested. Score 3 or 4 → move to cash. Binary, equal-weighted, and no threshold is given in the tweet.

**The claim:** he has "developed fancier models", but this basic free system, "made in public" on Portfolio123 (screen 309161 — [portfolio123.com/app/screen/summary/309161](https://www.portfolio123.com/app/screen/summary/309161)), "has worked fairly well at avoiding drawdowns. So far...." — his own ellipsis.

**The evidence — the attached stats card** (titled "Simple Risk Meter Live", block "Risk Statistics (MONTHLY Period)", i.e. computed from monthly returns; read by word-level OCR at 3×; every figure below cross-checked for internal consistency):

| Statistic | Screen (risk meter) | 500 Equal Weight (RSP:USA) benchmark |
|---|---|---|
| Total return | 46.35% | 45.92% |
| Annualised return | 14.02% | 13.91% |
| Max drawdown | −8.94% | −17.81% |
| Sharpe | 1.00 | 0.84 |
| Sortino | 1.25 | 1.06 |
| Std dev | 9.77% | 11.45% |
| Correlation to benchmark | 0.94 | — |
| R-squared | 0.89 | — |
| Beta | 0.80 | — |
| Alpha | 2.13% | — |

The chart is "Return from 100": both series end at 146.35 (screen) and 145.92 (benchmark), with quarterly axis ticks from Apr 2024 to Oct 2026 and sub-panels for % drawdown, % turnover and positions count (their plotted values were not extracted). The held asset when the score is 2 or less is not named in the tweet; the benchmark choice suggests an equal-weight S&P 500 holding — to be confirmed on the screen page.

**Consistency checks (all pass, which also confirms the OCR read and the row order):** (14.02 − 4.25) / 9.77 = 1.00 and (13.91 − 4.25) / 11.45 = 0.84 — both Sharpe ratios reproduce at a ~4.25% risk-free rate; beta × (σ benchmark / σ screen) = 0.80 × 11.45 / 9.77 = 0.94 = the printed correlation; a 46.35% total return at 14.02% annualised implies a 2.90-year window, matching the axis (≈ early 2024 → late 2026).

## Why it matters

- **The simplest regime-switching system in the vault.** Four yes/no readings, summed, with a single action (cash) above a threshold. Next to the neighbours: [[2026-09-13-smartpig-us-stock-crash-monitor]] is a five-factor weighted crash-risk score with no backtest at all; [[2026-11-09-marketmovesmatt-5-signal-market-bottom-checklist]] is the mirror image (a written signal list for when to buy the dip — this one is for when to step aside); [[2026-10-28-sueppel-regimerank-regime-aware-sector-ranking]] uses a learned regime model to rank sectors continuously instead of switching invested/cash.
- **The four inputs are free and daily** — VIX and VIX3M (CBOE), market breadth (% of members above a trend filter), cross-sectional dispersion of single-stock returns, and the high-yield minus Treasury yield spread — so the score itself is a weekend build in Python. What is *not* free is the calibration: "above normal", "climbing", "fast" and "much more than usual" are the whole model, and none of them is defined in the tweet.
- **What the numbers show: a de-risking switch, not a return engine.** Same total return as the benchmark (46.35% vs 45.92%), half the max drawdown (−8.94% vs −17.81%), volatility 15% lower (9.77% vs 11.45%), beta 0.80, correlation 0.94. The entire gain is risk-adjusted (Sharpe 1.00 vs 0.84, Sortino 1.25 vs 1.06); alpha is 2.13% — positive but small. That is the honest shape of a cash-timing overlay: in this sample it gave up no return while carrying less risk.
- **Same genre as the author's earlier capture:** public, simple, "the plain version holds up" — see [[2026-09-05-quant-kurtis-unexpected-gross-profit]].

## Skepticism gates

- **Thresholds are undefined in the tweet, and the screen page is login-walled** ("Access Restricted — Please log in or sign up to view this page" at capture). Without the definitions the system is not reproducible from this note — hence the Inbox task.
- **Short sample with no crisis in it.** About 2.9 years, roughly early 2024 to late 2026. The two signals built for a crash (a VIX spike and credit stress) have not been exercised by a 2008- or 2020-type event inside this window; the author's "So far...." says as much himself.
- **Built on the same history it is judged on.** Portfolio123 screens are reproducible on-platform (a plus — the stats card is platform-computed, not hand-typed), but no out-of-sample split or walk-forward is mentioned. Put the drawdown figure through the vault's usual bar ([[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]]) before leaning on it.
- **Binary scoring with no hysteresis.** A signal hovering at its threshold flips the score between 2 and 3; rebalance frequency, turnover and any cooldown rule are not stated (the card's turnover sub-chart was not extracted). Whipsaw cost is the classic failure mode of cash-timing rules, and exactly what a short, mostly-rising sample hides.
- **Equal weights by construction.** One point each for a VIX level and a credit spread assumes they carry the same information; the "fancier models" he mentions presumably weight them.
- **Evidence tier:** author's own backtest, platform-computed, in-sample, short window — below [[2026-09-09-p123-five-etf-rotation]] (28-year window, full rules disclosed) and well below the pre-specified evaluation in [[2026-11-29-keeeeei0315-ny-tokyo-cross-market-sector-predictability]].

**Action:** read-later task in `Tasks/Inbox.md` — open the Portfolio123 screen (needs a login) for the four signal definitions and thresholds, then decide whether the 0–4 score is worth tracking as a regime overlay.

**Isolation note (CoS convention):** personal second-brain knowledge capture only; nothing routed to the trading company.

## Links
- [[2026-09-05-quant-kurtis-unexpected-gross-profit]] — same author, earlier capture: the same "simple, public, Portfolio123" pattern; its link-opening task is still open in the Inbox.
- [[2026-09-09-p123-five-etf-rotation]] — the other public Portfolio123 system in the vault, same stats-card format (Sharpe / Sortino / StdDev / CorrelBench / R-Squared / Beta / Alpha), 28-year window and full rules — the calibration pair for what a disclosed P123 screen looks like.
- [[2026-09-14-p123-contrarian-sector-etf-flows]] — third Portfolio123 screen in the vault.
- [[2026-11-09-kashin-vix-vix3m-evrp-strategies]] — the systematic VIX/VIX3M relative: signal 1 here is a level-and-direction reading of the same two series kashin uses as a term-structure gate.
- [[2026-11-09-marketmovesmatt-5-signal-market-bottom-checklist]] — the bottom-picking counterpart: a written signal list committed to before the sell-off, applied to buying rather than de-risking.
- [[2026-09-13-smartpig-us-stock-crash-monitor]] — a five-factor crash-risk score with no backtest; this card shows what such a gauge looks like once it carries performance numbers.
- [[2026-10-28-sueppel-regimerank-regime-aware-sector-ranking]] — regime awareness used to rank sectors continuously rather than as an invested/cash switch.
- [[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]] — the validation battery the drawdown claim should face before it is relied on.
- [[2026-11-29-keeeeei0315-ny-tokyo-cross-market-sector-predictability]] — the vault's current reference point for a capture whose validation the usual complaints do not apply to; the contrast this note is measured against.
