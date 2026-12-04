---
title: "Planemo Trading (@PlanemoTrading) — pure-arb perp-DEX engine after 37 days: dashboard reads $256,266 total profit and $52,099 fees paid; one crash day (3 Dec 2026, BTC −10%) added ≈$120K, about the whole of November, and two volatile windows carry 83% of the arb PnL; 'focus on your winners'"
source: https://x.com/PlanemoTrading/status/2128818213454557422
captured: 2026-12-04
tags: [trading, twitter, crypto, quant, perp-futures, arbitrage, statistical-arbitrage, delta-neutral, funding-carry, hyperliquid, vaults, volatility, liquidity-provision, fees, transaction-costs, live-track-record, alpha-decay, skepticism, token-sale, planemotrading]
kind: reference
---

**Author:** Planemo Trading (@PlanemoTrading; display name "Planemo Trading", 6,858 followers; X bio: "quantitative algorithmic trading platform for perpetual futures. alpha live on hyperliquid (hip3), ondo, monaco, perpl, katana, nado, extended, grvt & lighter" — a company account, not an individual; see *Who is judging* below) · posted 2026-12-04 11:46Z (15:46 Dubai) · received 2026-12-04T12:45:10Z (16:45 Dubai; WhatsApp via RDP-30 flash intake → RDP-1679) · 19 likes · 984 views · 0 replies (via fxtwitter; the syndication feed nulls likes and views; reposts not exposed). **First capture from this account in the vault.** Text recovered FULL via fxtwitter (729 characters) — the syndication version stopped at 304 characters, on a t.co that resolves to the tweet's own photo. One chart attached (cumulative PnL, ≈28 Oct – 4 Dec): axis and legend OCR'd, the three curves pixel-read at capture, the calibration checked against the three printed totals (each within ≈$1.5K). The tweet quote-tweets the author's own 15 Nov update (93 likes · 7,890 views · 3 replies), which quotes the 12 Nov intro tweet (193 likes · 19,352 views · 8 replies); both were fetched in full. The 11 replies across the two quoted tweets were not read. Image preserved at `rdp_media/2128818213454557422/` (outside the vault).

## Summary

**The update (4 Dec).** The engine's 24-hour PnL "has now exceeded the entire previous month" thanks to "yesterday's bloodbath / volatility". The takeaway offered: "Focus on your winners." The context given: "Earlier this year we've had multiple months with a $20k+ Claude bill and no real progress (mainly with MM strategies). Now it looks like, at least for the time being, we are on to something." And the caveat: "Alpha decay is real and perp dex economics can change with a single announcement or a new market entrant, but the PNL shape has been the same wherever we have deployed this strategy so far." The tweet also cites, unlinked, "an older (2023?!) thread" by "Jeff", paraphrased as "PNL will tell you if you're on the right track".

**What the three tweets say the system is** (the author's description only — no rule, venue split or holding period is given):

- A "pure arb" engine, "completely delta-neutral", on perpetual-futures DEXs. 12 Nov: "you don't need niche venues: 50% of volume is on hyperliquid."
- The chart legend, in the author's own words (12 Nov): "blue is total profit (green line+funding), green is profit from arbs, red is fees" — the engine earns an arbitrage spread **plus funding payments** on delta-neutral positions, and pays exchange fees on top.
- Operational reality: "new error path found every 2-3 days: every step down is an investment into a more robust engine"; "can wake up to +5% or -5% every day."
- Plans and claims: "will be the basis of upcoming vault (think Q1)"; "still 1000%+ in APY even on $200k capital."
- 15 Nov: "We luckily doubled the underlying equity on November 13 after the system had been running without any new issues for almost 48 hours. Then a very volatile window hit yesterday which led to some severe dislocations. Two of the big jumps in the PNL graph below were even BTC arbs, which given the levels of competition you face there + book depth, are basically never trading. Sometimes one day can outperform the entire rest of the month. Imagine giving up after 2 days of losses or break-even."
- Built with Claude (the $20k+/month bill); MM = market making.

**The chart, pixel-read.** Calibration: y = the four gridlines ($0–$300K), x = the eleven date ticks (≈47 px per day). Cross-check: the line ends read ≈$256K / ≈$216K / ≈$52K against the printed 256,266 / 216,181 / 52,099. Reading error ≈±$2K per line. Times are the dashboard's own clock, which runs **≈5–6 hours ahead of UTC** (the curve ends at the posting minute only under a UTC+5 to +6 offset); "Dec 3" below is calendar Dec 3 on that clock.

| Date (dashboard clock) | Total profit (blue) | Arb profit (green) | Fees paid (red) |
|---|---|---|---|
| 1 Nov | ≈12 | ≈10 | ≈5 |
| 5 Nov | ≈30 | ≈22 | ≈11 |
| 10 Nov, after the first give-back | ≈37 | ≈21 | ≈18 |
| 13 Nov, equity doubled | ≈37 | ≈17 | ≈20 |
| 16 Nov, after the first jump | ≈101 | ≈78 | ≈25 |
| 23 Nov | ≈121 | ≈92 | ≈37 |
| 1 Dec | ≈130 | ≈94 | ≈47 |
| 3 Dec, start of day | ≈134 | ≈96 | ≈49 |
| 4 Dec, start of day | ≈254 | ≈215 | ≈51 |
| Printed at capture | 256.3 | 216.2 | 52.1 |

(kUSD. The panel also prints "Net realized $216,507" — $326 above "Net + unrealized $216,181".)

- **Slow start (≈28 Oct – 13 Nov, ≈15 days).** Arb profit ≈$17K, with a give-back of ≈$7K — 30% of the arb profit at the time — between 5 and 10 Nov (≈$5K, ≈16%, on the total line).
- **First jump (14 Nov ≈16:00 → 15 Nov ≈16:00).** ≈+$62K on the total line, ≈+$61K on the arb line, in five steps. This is the "very volatile window" of the 15 Nov tweet — the day after the equity was doubled.
- **Flat stretch (16 Nov – 2 Dec, 16 days).** Total +$30K, arb +$16K: a line that looks flat at this scale.
- **Second jump (3 Dec, ≈06:00 → ≈21:40).** Five steps of ≈$22–28K each, ≈+$120K on both lines.
- **Two windows carry the arb line.** ≈$61K + ≈$119K = ≈$180K of the ≈$216K at capture — **83%**. The other ≈35 days made ≈$36K.
- **Idle time.** Fees — a proxy for fills — are flat in four windows totalling ≈9 of the 37 days (7–8, 10–12, 20–23 and 27–29 Nov). From 29 Nov to 2 Dec fees rose ≈$2.5K while the arb line moved less than $1.5K: trading at about break-even. This is the author's "new error path found every 2-3 days", and the "2 days of losses or break-even" the author warns against giving up after.
- **Funding is a second income line, not a detail.** Total minus arb ≈$21K of ≈$39K on 14 Nov (54%); ≈$40K of ≈$256K at capture (15.5%).
- **Fees.** $52,099 = 20.3% of the printed total profit. On 14 Nov fees paid ($21K) were larger than the entire arb profit ($18K).

**Reading checks.**

1. *"24hrs PNL exceeded the entire previous month."* Dec 3 added ≈$120K to the total line against a November gain of ≈$118K — "exceeded" by ≈$2K, inside the reading error. On the arb line alone it is clear: ≈$119K vs ≈$84K. (November's total-line gain also contains a one-day jump: 14–15 Nov.)
2. *The four printed figures.* 256,266 − 216,507 = 39,759 — consistent with the legend (total = arb + funding). But 256,266 − 52,099 = 204,167, which is not the 216,507 "net realized" (gap 12,340). The panel never says whether the lines are before or after fees: net of everything is ≈$204K if "total profit" is gross of fees, ≈$256K if fees are already netted.
3. *The capital base is implied, not stated.* "Almost 20% over last 2 weeks" (12 Nov) against ≈$35K of total profit → ≈$175–200K, in line with "even on $200k capital"; doubled on 13 Nov → ≈$400K. On that base the 14–15 Nov step was ≈+15% and Dec 3 ≈+30% — a statement about the size of the dislocation, not a run-rate.

**Context found at capture.**

- **"Yesterday's bloodbath" = 3 Dec 2026.** Bitcoin closed the day at ≈$52.8K, down 10.3%, after a low of $50,855 — its lowest print since August 2024; Ethereum ≈−11%, Solana ≈−13%. Liquidations ≈$2–2.8B in 24 hours (one tally put it at $3.6B), a top-10 liquidation event; Glassnode puts realized losses that day at $4B, the largest single day on record. The trigger was a 2 Dec US National Security Agency advisory, joined by major tech companies, urging a faster move to post-quantum cryptography. The largest single liquidation was a $42.1M BTC-USD long on Hyperliquid — the venue the author says carries half the engine's volume. (The Block, Bitcoin.com News, CryptoSlate, Crypto Briefing, as surfaced in search; snippets read, not the full articles.)
- **"Jeff" — unlinked.** The likely referent is jeff.hl (@chameleon_jeff, Hyperliquid), whose 21 Mar 2023 thread for starting quants opens: "Cast a wide net when exploring, but quickly focus in when you have a lead. The zero to one moment of live pnl should be your first goal." — the same two ideas (focus on what works; live PnL as the test). The paraphrased sentence itself does not appear in the two 2023 jeff.hl threads read (21 and 24 Mar), so this is a match of theme, not a located quote.
- **Who is judging.** Planemo Trading is a company, not a trader sharing a hobby: its site (planemotrading.xyz, "Updated October 2026") describes "the algo layer above the exchange" — 2,800+ trader accounts, eight venues, "$5B+ volume in year one", "$1M annual revenue run rate" from builder and integration fees. The same page is an open **token allocation** ("Origin Round": $150K at a $3M fully diluted valuation, users only; $127K committed when read) and the products are not offered to US persons. The arb engine charted here is proprietary capital, which the 12 Nov tweet says will underpin a vault "think Q1". The PnL thread is therefore also track-record marketing for a raise.

## Why it matters

- **Two days are the track record.** 83% of the arbitrage PnL came from two volatile windows. The engine is a dislocation harvester: it is paid when other people must trade. The mental model is an option-like payoff that is long forced flow, not a steady carry — monthly PnL will be lumpy, and the other 35 days averaged ≈$1K a day. [[2026-11-16-tradingprotocol-convexity-hl-vault]] is the mirror image on the same venues: a long-gamma vault that "yearns for chaos" because it sits on the other side of that flow. [[2026-11-11-fmchain-vault-owner-response]] gives the same economics in one line — "paid for providing liquidity when nobody else wants to".
- **"Pure arb" here is arb + funding − fees, and the mix moved.** For the first two weeks funding was more than half the total profit and fees exceeded the arbitrage profit itself. Through 14 Nov the ledger read: arb +$18K, funding +$21K, fees −$21K — ≈$18K net on ≈$200K in ≈16 days if fees are not already netted, ≈$39K if they are. The chart is the vault's clearest picture of costs as their own line, next to [[2026-12-04-aggressivequant-carver-trend-carry-costs-pass]] (a third of the return) and [[2026-11-09-zenomtrader-verified-only-costs-sharpe]] (which cost model decides the answer).
- **Uptime is part of the edge.** Fees were flat for ≈9 of 37 days: the engine was not trading, or trading at break-even, a quarter of the time — the author's own count is a new error path every 2–3 days. For a product pitched as "the user deposits capital and the algorithm compounds it", that is a risk the headline APY hides.
- **"Focus on your winners" cuts both ways on this chart.** The author's point is about research allocation: months of a $20k+ Claude bill on market-making ideas produced nothing, one engine pays — allocate to what shows PnL. [[2026-10-12-systematicedge-gotobi-jpy-claude-strategy]] is the same Claude-built-strategy question from the other side: the building is cheap now, telling which result is real is the work. The chart also shows what the advice demands of the operator: a −30% give-back on 10 Nov and a fortnight of flat PnL in late November, with "Imagine giving up after 2 days of losses or break-even" as the answer to the author's own future self.
- **The return figures are not transferable.** "1000%+ in APY even on $200k capital" annualizes five weeks in which one day was a top-10 liquidation event, on a capital base that doubled mid-track. Scaling is the open question the author names — "Let's see how far we can scale this" — and [[2026-10-24-evansemet-diminishing-returns-from-risk]] is the market-making answer: wider limits buy almost nothing. The author's own decay caveat ("perp dex economics can change with a single announcement") is the crypto version of [[2026-09-16-guirao-breakout-decay-2026]].
- **What would make this checkable.** The tweets give a dashboard, not evidence: no address, trade log, venue split or third-party verification. The verification path exists — Hyperliquid fills are public, which is how [[2026-11-11-astraeus-hl-vault-reverse-engineering]] rebuilt a rival vault from ≈11,000 fills — and the disclosure standard is [[2026-11-09-milk-man-po10-extreme-full-receipts]] (rule, formula, trade log, reproduction package). On length: 37 live days sits between [[2026-11-27-0xmattegoat-lead-lag-path-signature-poc-to-live]] (~6 days live, a sample whose standard error dwarfs its Sharpe) and a track record; the discipline that settles one is [[2026-11-13-dmartin-unseen-years-retest]].
- **Skepticism gates:** (1) Self-reported dashboard; nothing is independently verified and the engine's rules are undisclosed. (2) Two days make 83% of the arb PnL; remove 3 Dec and the total is ≈$134K, ≈$96K of it arbitrage. (3) The capital base is inferred from two off-hand lines and changed on 13 Nov, so no percentage return can be computed from the chart. (4) It is unknown whether the lines are before or after fees (gap of $12,340 in the printed figures). (5) The curve was read off a compressed JPEG: ±≈$2K per line, and day boundaries depend on the inferred dashboard clock. (6) The crash figures come from news snippets, not the full articles. (7) The company is raising: a token allocation is open and a vault is planned on this engine. (8) The 11 replies on the quoted tweets were not read.
- **Reference only — no task.** It is an operator's PnL update and one piece of research-allocation advice, nothing to run or read further. For the vault's perp-DEX thread it adds the third PnL profile: short-gamma dip absorption ([[2026-11-11-astraeus-hl-vault-reverse-engineering]]), long-gamma crash premia ([[2026-11-16-tradingprotocol-convexity-hl-vault]]), and now delta-neutral dislocation arbitrage.

## Links

- [[2026-11-16-tradingprotocol-convexity-hl-vault]] — same crash-day dependence, from the long-gamma side of the flow
- [[2026-11-11-fmchain-vault-owner-response]] — "paid for providing liquidity when nobody else wants to": the economics in one line
- [[2026-12-04-aggressivequant-carver-trend-carry-costs-pass]] — costs take a third of a published system's return
- [[2026-11-09-zenomtrader-verified-only-costs-sharpe]] — the cost model decides which strategies survive
- [[2026-10-12-systematicedge-gotobi-jpy-claude-strategy]] — a Claude-built strategy that passed a mechanism check
- [[2026-10-24-evansemet-diminishing-returns-from-risk]] — why wider limits buy almost nothing in market making
- [[2026-09-16-guirao-breakout-decay-2026]] — an edge decaying within a regime, documented over 30 years
- [[2026-11-11-astraeus-hl-vault-reverse-engineering]] — what independent verification looks like on a public-fills venue
- [[2026-11-09-milk-man-po10-extreme-full-receipts]] — the disclosure standard: rule, formula, trade log, reproduction package
- [[2026-11-27-0xmattegoat-lead-lag-path-signature-poc-to-live]] — how little a few live days prove
- [[2026-11-13-dmartin-unseen-years-retest]] — the discipline that settles a track record: unseen years
