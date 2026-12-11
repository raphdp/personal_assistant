---
title: "danny (@opendanny) — \"What is monte and why does it matter?\": Monte, the Monad Foundation's open-source Rust and Python framework for recording market data, researching microstructure signals, queue-accurate simulation and live market making (Apache-2.0, open-sourced 9 December by Keone Hon) — checked against the repository and documentation"
source: https://x.com/opendanny/status/2130853272466469055
captured: 2026-12-11
tags: [trading, twitter, opendanny, monte, monad, keone-hon, market-making, microstructure, simulation, queue-position, order-book, execution, open-source, rust, research-to-production, tool-pitch, skepticism]
kind: both
---

**Author:** danny (@opendanny; 9,516 followers; bio "@monad everywhere | @pipeline_xyz | prev @HubSpot" — an account aligned with the Monad ecosystem, not the project) · posted 2026-12-10T02:33:04Z (06:33 Dubai, Thursday) · received 2026-12-11T02:29:13Z (06:29 Dubai, Friday; WhatsApp, direct from the user) · 166 likes · 8 reposts · 15,974 views · 8 replies (unread). **First capture from this account.** Text complete (996 characters, via fxtwitter); no media. It quotes Keone Hon's announcement (9 December, 05:14 Dubai; 1,734 likes, 182 reposts, 222,787 views, 112 replies, unread) whose text is also complete (1,094 characters); its "Github link in the next message" is a self-reply the API does not expose, so the repository was taken from the project's own site. Checked at capture: the repository (GitHub API and README), monte.trade (overview and venue table; internals not read), and Keone Hon's biography (Monad's about page and his LinkedIn, through search excerpts). Nothing was installed or run.

## Summary

**The tweet, in full:**

> What is monte and why does it matter?
>
> Obviously, the elite trading firms (Jane Street, Citadel, Jump) have enormous advantages over individual traders
>
> You cannot out trade s tier engineers with better tech and more data.
>
> Their software allows them to trade at a speed and scale that nobody else can compete with.
>
> Keone knows this world well. Prior to founding Monad, he led a HFT team at Jump for ~10 years.
>
> But now, with public blockchain, things are changing
>
> Open markets = global access to assets (while AI makes it way easier to build software).
>
> More people are trading than ever before, but they still do not have access to the tech used by the world's best traders.
>
> Monte unlocks this.
>
> It's an open-source framework for building, testing and running automated trading strategies.
>
> AI + monte = one person can build trading systems that previously required a team of engineers.
>
> This means more traders can now compete.
>
> More traders = better markets = more traders.
>
> Open source

**The announcement it quotes, from Keone Hon (@keoneHD), in full:**

> We're open-sourcing monte, a framework for building algorithmic trading strategies!
>
> In 2026, anyone should be able to run their own trading system
>
> We are at an inflection point where several powerful forces are converging: permissionless open markets allow anyone to trade the best assets in the world, and AI is making it easier than ever to turn ideas into rigorous implementations
>
> What's been missing is the framework for organizing that work. Monte ships with market data parsers, order entry logic, and the infrastructure for defining new signals and building trading strategies around them
>
> We hope this offering makes it a bit easier for aspiring quants and engineers to experiment with systematic trading, and to build something of real value to the ecosystem. Liquidity is a scarce commodity, and the best minds can use their creativity to grow the ecosystem. Quant trading has been a passion of mine for 15+ years, and every year gets more exciting
>
> Check it out and please share any feedback, so we can make it better every day: http://monte.trade
>
> Github link in the next message

**What Monte is, from its repository** (`monad-xyz/monte`, checked 11 December 2026):

| | |
|---|---|
| Self-description | "An open-source Rust and Python framework for recording market data, researching microstructure signals, running queue-accurate simulations, and operating live algorithmic market-making strategies across centralized exchanges and on-chain order books." |
| Standing | 388 stars, 98 forks, 25 open issues; repository created 3 June 2026, public since the 9 December announcement, last push 10 December; no tagged release |
| Licence | Apache-2.0 |
| Own warning | "This software is experimental and provided for research and educational purposes. It has not been audited and may contain bugs, security vulnerabilities, or errors that could result in loss of funds." |
| One code path | "Signal sampling, strategy simulation, shadow live, and live execution all run the same Rust packet loop, `MarketDataEngine`, `SignalGraph`, and `StrategyEngine`." Python builds the configurations, runs the research and fitting, and analyses results after the fact. |
| Simulator | "Order-by-order queue tracking for L3 venues, empirically measured level-venue queue models (`book_lead_ns`) for L2 venues, configurable feed/order latencies, and `exclude_own_orders` microprice markouts." |
| Venues | 24 in the documentation's table: 17 crypto (order entry on 10 — Binance, Bybit, OKX, Coinbase, Kraken, Hyperliquid, Lighter, and the Monad venues Kuru, HelloTrade and Crystal; Uniswap v3 and v4 for data only) and 7 United States equity feeds for data only, through Databento. |
| Round it | Recorders writing 15-minute Avro segments per instrument, live streaming over NATS, a segment catalogue in Postgres, a data dashboard, LiveViewer (order-book ladders and operator controls), post-trade analysis. |
| For agents | "Deterministic & AI-agent friendly: behavior is pinned by replay fixtures", plus an `AGENTS.md` and two agent skills: adding a market-data source, building a fair-value model. |
| First run | Clone, then `python3 examples/local_quickstart.py`: "no cloud server, Postgres database, API keys, or third-party Python packages"; the first run compiles the Rust binaries in one to two minutes. Rust 1.95 or later, Python 3.10 or later. |
| Performance | No strategy results anywhere in the README or the overview page: no Sharpe, return or profit figure. It is a chassis, not a strategy. |

**The tweet's claims against that:**

| Claim | Finding |
|---|---|
| "Led an HFT team at Jump for ~10 years" | Rounded up. Monad's biography and his LinkedIn give eight years at Jump Trading (January 2013 to January 2021) as quant and trading team lead, then ten months at Jump Crypto; he co-founded Monad in 2022. An older biography says "most of the past ten years". |
| "Open-source framework for building, testing and running automated trading strategies" | Accurate, with the emphasis the README keeps: market making and microstructure, on crypto venues. |
| "AI + monte = one person can build trading systems that previously required a team" | A claim, not a measurement. What can be checked: the repository ships agent rules, two agent skills, and replay fixtures that pin behaviour. |
| "More traders = better markets = more traders" | An argument for the ecosystem that publishes it: three of the ten order-entry venues are on Monad, and the project belongs to the Monad Foundation. |

## Why it matters

- **It is the part of a trading system this vault's strategies never show.** The captured strategies are rules evaluated on bars ([[2026-09-01-milk-man-backtest-notional-normalization|normalising the edge]] is the usual concern). Monte is the chassis underneath: record the book, compute a fair value from several venues, simulate fills with queue position, then run that same code live. The simulator exists because a bar backtest cannot tell you whether your order would have been filled.
- **Its answer to the simulation problem is a measured one.** [[2026-12-08-mmmatt-sim-in-the-loop-market-maker-loop]] warned that the mock market carries the specification risk. Monte's queue models for level-based venues are "empirically measured", and order-by-order venues are tracked order by order. That narrows the gap; it does not close it, since the venue model is still a model.
- **Scope is narrower than "any trading system".** Nothing here speeds up a daily rotation strategy, prediction markets are not a venue (the Polymarket order-book archive of [[2026-09-01-pendulum-flow-polymarket-orderbook-archive]] is the kind of input Monte records, not something it trades), and equity data comes through a paid provider with no order entry. It fits a queue-sensitive, short-horizon idea on a crypto venue — the territory of the engine in [[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]].
- **Research-to-production parity is the design claim worth remembering**, whoever's stack is used: the code that backtests and the code that trades are the same object, with a shadow mode between them.
- **It is two days old in public.** A few hundred stars, no tagged release, and a disclaimer that names loss of funds. The documentation describes shadow mode and pre-trade checks; the quickstart is local and needs no keys, which is the right size for a first look.
- **Skepticism gates:** (1) The explainer comes from an account that identifies with Monad; the author is not the project. (2) The announcement's 112 replies and the tweet's 8 are unread. (3) The documentation was read in part — overview, venue table, quickstart excerpt; the internals were not. (4) Nothing was installed or run; every capability is as documented by its authors. (5) Windows support is not stated in the README. (6) No performance figures are published with the framework, so nothing here is evidence that a strategy built on it earns. (7) Stars and forks are two days old.
- **Task filed:** the local quickstart in a scratch directory, with no keys, judged on one queue-sensitive idea.

## Links

- [[2026-12-08-mmmatt-sim-in-the-loop-market-maker-loop]] — the simulator carries the specification risk: the problem Monte's queue models answer
- [[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]] — an execution engine's day, the kind of system Monte is a chassis for
- [[2026-09-01-pendulum-flow-polymarket-orderbook-archive]] — recording an order book by hand: the first layer of the same stack
- [[2026-09-01-milk-man-backtest-notional-normalization]] — what a bar backtest can and cannot tell you
- [[2026-11-27-systematicpeter-llm-research-workflow-second-brain]] — the research side of a systematic workflow
- [[2026-12-11-poteto-all-code-is-slop-code-summit-talk]] — behaviour pinned by fixtures and deterministic checks: the discipline Monte ships with
