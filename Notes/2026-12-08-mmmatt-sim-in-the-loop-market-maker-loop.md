---
title: "mmmatt (@mmmatt) — how he develops his market maker: a 1:1 bot in a simulated mock market, several seeds at once, every decision recorded, each bad outcome traced to a mechanism, candidate fixes re-simmed and only the best promoted (\"i never make that change that makes things worse\"), claimed at $0 and 3–10 hours; a reply to Jasper Bell's card on what Marcos López de Prado said about AI predictions (causal graph before features)"
source: https://x.com/mmmatt/status/2130011010509525057
captured: 2026-12-08
tags: [trading, market-making, simulation, backtesting, agent-based-simulation, regression-testing, champion-challenger, causality, specification-error, collider, lopez-de-prado, research-process, twitter, skepticism]
kind: reference
---

**Author:** mmmatt (@mmmatt; display name "mmmatt"; bio and follower count not read) · posted 2026-12-07 18:46Z (22:46 Dubai) · received 2026-12-08T09:49:12Z (13:49 Dubai; WhatsApp, direct from the user — not the RDP-30 relay) · 134 likes · 8,605 views · 9 replies (via fxtwitter; reposts not exposed). **First capture from this account.** Text complete via fxtwitter (2,189 characters); the syndication feed stopped at "i run ". No photos. It replies to a post by @jasperbellx (2026-12-07 13:25Z; 294 likes · 25,917 views · 14 replies) carrying two summary pages headed "What Marcos Lopez de Prado said about AI predictions in trading"; both pages were viewed with the agent's image reading and transcribed — OCR was not run. The 9 and 14 replies were not read. The quoted images are preserved at `rdp_media/2130011010509525057/quoted/` (outside the vault).

## Summary

**The quoted card** (Jasper Bell's summary, not López de Prado's own words; the original remarks were not located):

1. **An accurate model can still lose money.** "Investing is not a forecasting problem. AI learns to predict Y from X. A trader needs to know what happens to Y when X changes." P(Y | X) ≠ P(Y | do(X)); ice cream and drownings share a cause. "Stop chasing accuracy. Find what actually moves the price."
2. **Two traders, same data, opposite results: it is the specification.** Model A: Y = βX + ε. Model B: Y = βX + γZ + ε. "One extra variable Z breaks the hedge: you buy what you should be selling." "This is not bad luck. It is a specification error, and it can be fixed."
3. **Great backtest, bleeding live: a collider.** A variable Z caused by both X and Y (X → Z ← Y). Adding it: adjusted R² always goes up, p-values always go down, the sign of β can flip. "A better score is not an edge. Ask why a feature should work at all."
4. **Where to start: order is everything.** The usual way: data → features → R² up → live → losses. The causal way: data → causal graph → features without colliders → live → survives. "Graph first, features second. Never the other way around."
5. **Is it hard? No.** The PC algorithm builds the graph: start from a complete undirected graph, remove edges on (conditional) independence, find colliders, orient the rest. "You do not need a PhD. You need a different order of work."
6. **Bottom line.** In sample, the model with Z beats the model without; out of sample, after a shift, the reverse. In his words: "very happy in sample and very unhappy out of sample." "Do not wait for perfect numbers. Build what survives." TL;DR: correlation ≠ causation; R² up ≠ profit up; graph → features → model; less shine in the backtest = more life in live trading.

**The reply (7 Dec), in full:**

> regarding all of this:
>
> i run a 1:1 sim of my mm, in a simulated mock market. simulated mock market is as if not more accurate than backtesting, in terms of proper representation of the live market. has everything a real market does, things that backtesting engines lack
>
> i run the sim in mock market, against different seeds concurrently. sim records every single parameter, calculation, decision- everything the mm does while trading.
>
> so when i analyze the post-sim data. not only do i have like trading performance, but the recorded data is granular enough to know what mechanism(s) in the mm led to that bad trade/bad moment/bad inventory- any unfavorable behavior, the source of it is traceable. i don't have to guess what's wrong with it, or even figure out if there are better parameters, it's all isolated and diagnosed pretty much automatically. takes very little input from me to diagnose.
>
> from there, the mechanism's code that needs to be addressed/fixed/improved- i make the necessary changes/fixes/adjustments. but i don't do it once, i do it a bunch of times. and for every variant of the addressed mechanism, i re-run multiple concurrent sims for each candidate. whichever candidate ends up doing the best gets promoted, candidates that stayed same or made things worse get recorded, and demoted. so i never make that change that makes things worse
>
> end result is pretty much:
> - i see something that is unfavorable or undesirable with mm
> - run sims to figure out what it is
> - isolate said issue and its code.
> - address the code
> - test multiple candidates (variants of the fixed code)
> - better candidates promoted, best candidate implemented into mm, worse candidates tossed away forever
>
> all in all, for $0, i am able to diagnose/fix/improve mm. all it takes is 3-10 hours for all the sims (it's a lot of compute. mock market is extremely sophisticated).
>
> sims work a lot better than backtesting, and will forever merit better results. but only if done correctly, like how i described above.
>
> anywho, that's just how i do it. but i heavily recommend ya'll have a similar process for your algos, instead of backtesting or worse, paying for a backtesting engine (scam)
>
> :)

**The process in plain terms.** It is a champion–challenger loop with full recording. The bot runs unchanged in a stochastic mock market, several random seeds at once. Every parameter, calculation and decision is logged. A bad trade, a bad inventory position or any other unwanted behaviour is traced back to the mechanism in the bot that produced it, "pretty much automatically". He writes several candidate fixes for that mechanism, re-runs the simulations for each, promotes the best, keeps a record of the rest, and never ships a change that scored worse. Claimed cost: nothing but 3–10 hours of simulation time.

**Where it meets the card.** The card's failure is a specification error in the *model of the market*, and its remedy is to get the causal graph right before choosing features. His answer moves the question inside the bot: there, every bad outcome has an address in his own code, so diagnosis does not depend on guessing. But the mock market is itself a model of the market — of the other participants, their fills and their flow. If its structure differs from the real one, the loop reliably promotes whatever does best against the simulator. The card's warning does not disappear; it moves from the strategy to the simulator.

## Why it matters

- **The reusable part is regression testing for trading logic.** Logged decisions plus fixed seeds turn "something went wrong" into a reproducible test, and promote-only-if-better is a champion–challenger rule. For an engine that finds "a new error path every 2–3 days" ([[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]]) that is the missing harness. The seed discipline matters as much as the recording: candidates must be judged on seeds that were not used to find the fix — public simulators already do this (common random numbers, separate tuning and evaluation seeds; for example github.com/aniketsahu28m/market-making-simulator, read as a search excerpt).
- **The contested claim is "sims work a lot better than backtesting".** A replay of real order-book data tests against real fills and queue behaviour, but only one past. A mock market tests many scenarios, but against a model of other people. Each fails in a different place; "as if not more accurate than backtesting" is asserted here, not shown, and calling backtesting engines "scam" is rhetoric.
- **The card is the structural complement to the vault's statistical validation.** [[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]], [[2026-11-13-dmartin-unseen-years-retest]] and [[2026-10-24-dmartin-deflated-sharpe-ratio]] ask whether a result survives new data; the card asks why a feature should work at all before it is tested. The collider point is the cleanest statement of why a better score can mean a worse strategy. It fits the order of work in [[2026-10-01-dmartin-hypothesis-first]] and the research log in [[2026-11-27-systematicpeter-llm-research-workflow-second-brain]].
- **Skepticism gates:** (1) An anonymous handle with no track record, no statistics, no code and no log excerpt; the whole post is a description. (2) The mock market's realism is the load-bearing assumption and is not evidenced. (3) "I never make that change that makes things worse" is true relative to the simulator only. (4) "$0" leaves out his time and compute. (5) The card is a third-party summary of remarks attributed to López de Prado; the PC algorithm it cites is a standard causal-discovery method, not his. (6) The 9 and 14 replies were not read. (7) The two quoted pages were transcribed by image reading; OCR was not run.
- **Reference only — no task.**

## Links

- [[2026-12-04-planemotrading-pure-arb-engine-crash-day-pnl]] — the engine with "a new error path every 2–3 days": the use case for a promotion-gated loop
- [[2026-10-28-margincall4-overfitting-validation-dsr-pbo-walkforward]] — the statistical validation of a strategy that the card's causal step precedes
- [[2026-11-13-dmartin-unseen-years-retest]] — does it survive data it was not built on
- [[2026-10-24-dmartin-deflated-sharpe-ratio]] — how much of a good score is selection
- [[2026-10-01-dmartin-hypothesis-first]] — the same order of work: why the feature should work, before the code
- [[2026-11-27-systematicpeter-llm-research-workflow-second-brain]] — the research log: hypothesis before each run, summary after
- [[2026-11-09-smallwood-agent-research-foundation]] — the infrastructure half of a research process that can be trusted
