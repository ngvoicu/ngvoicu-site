---
title: "Consulting: coding-agent setup and workshop — Gabriel Voicu"
description: "Two fixed-price offers for teams that pay for coding agents: a setup with Provimux for €1,000 + VAT, and a half-day workshop on agent costs for €1,500 + VAT."
canonical: https://ngvoicu.dev/consulting/
author: Gabriel Voicu
---

# Consulting

## Fixed-price offers

### Coding-agent setup

Price: €1,000 + VAT, fixed price

For a team that pays for coding agents and wants the bill under control.

[Email me about a setup](mailto:office@ngvoicu.dev?subject=Coding-agent%20setup) Email only: [office@ngvoicu.dev](mailto:office@ngvoicu.dev?subject=Coding-agent%20setup)

**Who it’s for.** A team that uses Claude Code, Codex, Pi or similar, on API keys or subscriptions.

**What I do.** Remotely, with your admin:

- **Provimux:** I install and configure [Provimux](https://provimux.providers.dev), the open-source gateway, for your API keys, with a key per person, fallbacks and cost per person.
- **Pi:** I set up [pi-cache-keeper](https://pi-cache-keeper.providers.dev) and [pi-provimux](https://github.com/ngvoicu/pi-provimux) where your team uses Pi.
- **Claude Code and Codex:** I set the cache and compaction settings, for example the 1-hour cache and compaction before long breaks.
- **Handover:** I write a short note of what was set and why.

**Your keys stay on your machines.** You enter them yourselves, and I never take them away.

**How long.** Done within 5 working days of the start.

**Afterwards.** You see the effect in your own provider dashboard. One check-in call after two weeks is included.

### Workshop

Price: €1,500 + VAT, half a day

“Running coding agents without bill shock”, for an engineering team.

[Email me about the workshop](mailto:office@ngvoicu.dev?subject=Workshop%3A%20Running%20coding%20agents%20without%20bill%20shock) Email only: [office@ngvoicu.dev](mailto:office@ngvoicu.dev?subject=Workshop%3A%20Running%20coding%20agents%20without%20bill%20shock)

**What it covers.**

- How prompt caches work, and how long they really last per provider and plan, measured on [providers.dev](https://providers.dev).
- What idle breaks and compaction cost.
- Choosing models per task.
- Subscriptions versus API keys.
- Gateway setup.

**Where.** Remote, or in person in Romania.

![Gabriel at a whiteboard, running a workshop for a small team of developers](https://ngvoicu.dev/images/consulting/workshop-800.webp)

Provimux has support plans of its own: [Provimux support](https://provimux.providers.dev/support/).

## What they rest on

### One real session, measured by us

642k tokens on Opus 5.5 in Pi, at Anthropic’s list prices, without and with pi-cache-keeper.

#### The next message after an idle hour

- Plain Pi: $3.21. Its default 5-minute cache. Computed from the measured tokens, not run.
- If you ask for the 1-hour cache: $5.14. Measured.
- With pi-cache-keeper: $0.53. Measured. It compacted 19 s before the cache expired, then came the same message. 84% less than plain Pi, 90% less than the 1-hour cache.

#### Compacting the session

- Pi’s own compaction: $0.796. Measured.
- With pi-cache-keeper: $0.224. Measured. 72% less, with 99.7% read from the cache.

Measured with pi-cache-keeper 0.11.1 on 30 November 2026. The $3.21 is the same rewrite’s tokens at the 5-minute write price ($5 per million instead of $8), not counting any refreshes Pi’s own idle warming sends in its first 30 minutes. The setup, the raw usage and the arithmetic: [Measured by us](https://github.com/ngvoicu/pi-cache-keeper/blob/main/docs/reference.md#measured-costs).

### My open-source work

The tools I set up, and where the workshop’s numbers come from.

- [providers.dev](https://providers.dev)

  It measures how long a prompt cache really lives, per endpoint, model and route, and shows that beside what the provider documents. [The measurements](https://providers.dev/evidence/#cache) · [Prompt cache calculator](https://providers.dev/calculator/)

- [pi-cache-keeper](https://pi-cache-keeper.providers.dev)

  It makes Pi’s compaction read from the warm cache, and compacts just before that cache expires. Built on Nico Bailon’s pi-cached-compaction. The session above is its measurement.

- [Provimux](https://provimux.providers.dev)

  My self-hosted gateway. It names the account that answered each request, keeps the prompt cache in use, and estimates cost by model and client key.

## Talks and consulting

I help engineering teams start building software with coding agents.

My talks and workshops go from “what is an LLM?” all the way to AI-native companies, software factories and AgentOS. I also run hands-on training for developers, and I can join a team and set it up in their own repositories: instruction files for the agents, a first spec, a shared knowledge base, review gates, and the security guardrails to run agents safely. I work on-site or remotely.

[Email me about a talk or training](mailto:office@ngvoicu.dev?subject=Talk%20or%20consulting) [Read the AI-native guide](https://ngvoicu.dev/becoming-an-ai-native-company/)

### The Enhanced Forge Flow

This is the delivery loop I teach. One model writes the spec with you. Then one to four other models review it, each in a fresh session, from the same model family or a different one. The author model gets the best critiques back, and you implement only what you and the author model agree on. The code goes through the same review.

1. Receive\
   Requirements Human

2. Create\
   Branch Human

3. Write Spec research, interview one LLM, e.g. Claude Opus 5.5 Author LLM + Human

   [Kluris memory brain](https://kluris.ngvoicu.dev) [Specmint spec engine](https://specmint.ngvoicu.dev)

4. Review Spec 1–4 fresh LLM sessions Adversarial review

   [ConsensFlow](https://consensflow.ngvoicu.dev)
   - GPT-6.2 Sol
   - DeepSeek V4 Pro
   - Claude Fable 5.2
   - Claude Opus 5.5

5. Implement\
   \+ Tests accepted feedback Author LLM

6. Review\
   & Polish AI-assisted Human

7. Review\
   Implementation 1–4 fresh LLM sessions Adversarial review

   [ConsensFlow](https://consensflow.ngvoicu.dev)
   - GPT-6.2 Sol
   - DeepSeek V4 Pro
   - Claude Fable 5.2
   - Claude Opus 5.5

8. Run Tests\
   CI / CD CI/CD

9. Update\
   Memory knowledge base AI-assisted Human

   [Kluris memory brain](https://kluris.ngvoicu.dev)

10. Archive\
    Spec Human
