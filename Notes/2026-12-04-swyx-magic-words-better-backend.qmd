---
title: "swyx — magic words for better backend: a 23-term vocabulary list, quote-tweeting poteto's 'learn new words — you can only ask for what you can imagine'"
source: https://x.com/swyx/status/2128495811449491895
captured: 2026-12-04
tags: [backend, software-engineering, vocabulary, patterns, twitter, swyx, poteto, distributed-systems, ai-agents, naming, reference]
kind: reference
---

**Author:** swyx (Shawn Wang — AI Engineer, Latent Space) · posted 2026-12-03 14:25Z (18:25 Dubai) · received 2026-12-04T05:03:46Z (09:03 Dubai; WhatsApp via RDP-30 flash intake, child issue RDP-1668 — captured on the continuation run after the intake wake died right after fetching the tweet). First capture from this account in the vault. Stats at capture (fxtwitter, ~22 hours after posting): 1,844 likes, 92,402 views, 187 replies; reposts not exposed. No media, no links. It quote-tweets lauren (@poteto), posted 2026-12-02 20:28Z (12,473 likes, 831,512 views, 420 replies at capture) — the account whose 2,500-PRs talk the vault holds as [[2026-10-01-poteto-2500-prs-talk]]. The syndication API cut the list after 14 items (it ended on "PII/secret redaction •"); all 23 were recovered via fxtwitter (482 characters, complete). The 187 replies were not read at capture.

## Summary

**The quoted premise (poteto):** "learn new words. you can only ask for what you can imagine" — followed by twelve words mixing game feel (coyote time, hitstop, impact frame), interface design (perceived latency, optimistic UI, graceful degradation, progressive disclosure, information scent) and distributed systems (liveness, deadlock freedom, linearizability, vacuously true).

**swyx's backend version, verbatim — "magic words for better backend":**

- effect-ts
- audit log
- local-first
- cloudflare
- feature flag
- gemini neon
- observability
- context layer
- event-sourced
- authn vs authz
- durable objects
- chaos engineering
- anomaly detection
- PII/secret redaction
- versioning schemas
- batching db queries
- NSA CNSA Suite 2.0
- explicit state machine
- composable primitives
- workflow orchestration
- preemptive pluralization
- control plane vs data plane
- I/O bound vs compute bound

That is the whole tweet: a list, no commentary, no ranking, no links.

**What each word names** — these one-liners are the Librarian's glosses, not swyx's text. Three were checked against a source at capture (noted in the row); the rest are from general knowledge of the named technique or product.

| Word | What it names |
|---|---|
| effect-ts | Effect (effect.website): a TypeScript library for side-effectful programs — a typed `Effect` value you compose, errors carried in the type, and retry, timeout, interruption and light concurrency (fibers) built in. |
| audit log | An append-only record of who changed what and when — the artefact you need after an incident or a disputed action. |
| local-first | An architecture where the device holds the primary copy of the data and the app works offline; sync and merge run in the background (Ink & Switch's 2019 essay is the reference; checked at capture). |
| cloudflare | A platform, not a pattern — used here as backend shorthand: Workers (stateless edge compute), Durable Objects, R2 / D1 / KV storage, Queues. |
| feature flag | A runtime toggle around a code path: ship dark, switch on without a deploy, kill a bad release in seconds. |
| gemini neon | A product, not a pattern: Google's Gemini 4 Neon — described by its OpenRouter listing as a fast, mid-priced model in the Gemini 4 family for coding and agentic work (checked at capture). |
| observability | Being able to ask new questions of a running system without shipping new code: logs, metrics, traces, profiling. |
| context layer | Ambiguous as written. Either the layer that decides what a model sees per request (retrieval, memory, tools, compaction — "context engineering"), or plain request-context middleware (tenant, auth, trace id, deadline). The tweet does not say which. |
| event-sourced | Storing the immutable sequence of events as the source of truth, with current state derived from it. Buys audit, replay and time travel; costs eventual consistency and event-schema evolution. |
| authn vs authz | Authentication (who are you) versus authorization (what may you do). Conflating the two is the classic access-control bug. |
| durable objects | Cloudflare Durable Objects: small stateful compute units, single-threaded per object and co-located with their storage, reached by a stable id — for coordination (locks, rate limits, rooms) where Workers are stateless. |
| chaos engineering | Controlled failure injection (kill a process, add latency, drop a zone) to test a stated hypothesis about how a system behaves under failure — not random breakage. |
| anomaly detection | Alerting on deviation from a learned baseline instead of fixed thresholds; catches what nobody thought to write a threshold for, at the price of tuning against alert fatigue. |
| PII/secret redaction | Scrubbing personal data and credentials from logs, traces and error reports before they reach a vendor or a long-term store. |
| versioning schemas | Treating API, event and data schemas as versioned contracts: additive-by-default change, explicit versions, compatibility rules, a migration path for consumers. |
| batching db queries | Collapsing N round trips (the N+1 pattern) into one batched query — usually the largest single latency win in ORM-heavy code. |
| NSA CNSA Suite 2.0 | The US National Security Agency's Commercial National Security Algorithm Suite 2.0: its approved algorithm set for national-security systems, including the post-quantum standards ML-KEM, ML-DSA and SLH-DSA, on a phased timeline — software and firmware signing exclusively on CNSA 2.0 by 2030, exclusive use across the board by 2033, ahead of a 2035 quantum-resistance goal (checked at capture against the NSA advisory and FAQ). |
| explicit state machine | Modelling a workflow as named states and allowed transitions, in code or data, instead of scattered booleans and `if status ==` branches — invalid transitions stop being expressible. |
| composable primitives | Building from small orthogonal pieces that combine (pipes, hooks, middleware, Effect) rather than from monolithic features. |
| workflow orchestration | Durable execution of long, multi-step processes that survive crashes and restarts: retries, compensation, human steps (Temporal, Step Functions, Cloudflare Workflows). |
| preemptive pluralization | Making the data model and the API plural from day one (`owner_ids`, `payments: []`) even with a single value today, because one-to-many is among the costliest late migrations. |
| control plane vs data plane | The slow path that decides how work is routed and configured versus the fast path that carries it; separating them lets each scale and fail independently. |
| I/O bound vs compute bound | Whether a request mostly waits (network, disk, database) or mostly computes — the fact that decides which concurrency model helps. |

## Why it matters

- **The claim is poteto's; swyx's list is its backend instance.** A name is a handle: you cannot search for a pattern, choose between it and an alternative, or tell an agent to apply it unless you have the word. The vault already argues the same thing from the agent side — [[2026-11-09-infinterenders-semantic-model-prompt]] ("the vocabulary is the value") and [[2026-10-10-diegohaz-background-agents-not-subagents]] (naming the mechanism in the instruction is what flipped behaviour) — and [[2026-09-14-manning-designing-ai-agents-book]] treats shared vocabulary as a project in its own right.
- **Three of the words already have a toehold here.** "Explicit state machine" meets two notes about the implicit kind: [[2026-11-06-trevin-state-machine-audit-prompt]] (find the state machines hiding in an app) and [[2026-10-13-dearlordylord-specs-as-state-machine]] (specs as a reducer you can step through). "Observability" meets [[2026-09-26-voxyz-dashboard-subagent]] (an observability surface for long agent tasks). "Local-first" meets [[2026-09-28-hackyguru-whoop-local-fork]] — and the vault itself is a local-first artefact: local files are the source of truth, GitHub only the sync and backup.
- **Usable as an inventory list for a personal agent estate.** Each word turns into a question of the form "where is ours?" — the audit log, the redaction step on relay logs, the feature flag, the anomaly detection on heartbeats. One illustration from this very capture: the capture pipeline runs an implicit state machine (a receipt comment posted just before the close reopens the done issue), which is exactly the situation the "explicit state machine" row describes.
- **Skepticism gates:** (1) a list, not an argument — no ranking, no how-to, no sources, 23 items picked by feel; (2) two entries are products rather than concepts (cloudflare, gemini neon), which dates the list and shows its vantage (a Cloudflare stack, late 2026); (3) "magic words" is rhetoric — knowing the name is the cheap part, and each of these carries real cost when adopted without the matching need (event sourcing and chaos engineering above all); (4) "context layer" is undefined as written; (5) the 187 replies were not read, so corrections and additions in the thread are not in this note.
- **Filed as:** reference only, no Inbox task — nothing to buy, watch or read later, and the gloss lives in this note.

## Links

- [[2026-10-01-poteto-2500-prs-talk]] — the quoted account (lauren, @poteto), earlier capture: how she shipped 2,500 PRs in a month.
- [[2026-10-01-pocock-lock-down-agents]] — Pocock's takeaways from that poteto talk.
- [[2026-11-09-infinterenders-semantic-model-prompt]] — "the vocabulary is the value": the same premise as a prompt technique.
- [[2026-10-10-diegohaz-background-agents-not-subagents]] — naming the mechanism in an instruction is what changes agent behaviour.
- [[2026-09-14-manning-designing-ai-agents-book]] — mapping independently rediscovered agent patterns into a shared vocabulary.
- [[2026-11-06-trevin-state-machine-audit-prompt]] — the implicit state machines the "explicit state machine" row wants surfaced.
- [[2026-10-13-dearlordylord-specs-as-state-machine]] — specs as a state machine / reducer.
- [[2026-09-26-voxyz-dashboard-subagent]] — "observability" in an agent setting.
- [[2026-09-28-hackyguru-whoop-local-fork]] — "local-first" in an already-captured context.
