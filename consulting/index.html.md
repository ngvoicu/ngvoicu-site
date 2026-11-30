---
title: "AI-native consulting and LLM cost audit — Gabriel Voicu"
description: "I help engineering teams build software with coding agents: talks, workshops and hands-on training. And an LLM cost audit of your model bill: €1,000, fixed."
canonical: https://ngvoicu.dev/consulting/
author: Gabriel Voicu
---

# Consulting

## What I offer

### AI-native talks and consulting

I help engineering teams start building software with coding agents.

My talks and workshops go from “what is an LLM?” all the way to AI-native companies, software factories and AgentOS. I also run hands-on training for developers, and I can join a team and set it up in their own repositories: instruction files for the agents, a first spec, a shared knowledge base, review gates, and the security guardrails to run agents safely. I work on-site or remotely.

[Email me about a workshop](mailto:office@ngvoicu.dev?subject=Workshop%20or%20consulting) [Read the AI-native guide](https://ngvoicu.dev/becoming-an-ai-native-company/)

![Gabriel at a whiteboard, running a workshop for a small team of developers](https://ngvoicu.dev/images/consulting/workshop-800.webp)

### LLM cost audit

I cut your Claude, OpenAI or Gemini bill.

For teams that use coding agents or LLM APIs. I read your usage and your configuration, and look at four things:

- Where the tokens go, by model and by route.
- Whether the prompt cache is really read, and how long it lasts on your routes.
- Compaction: when a long session is summarized, and what that costs.
- The model and the route for each job: an API key, a subscription or a gateway.

**What you get.** A written report with each change and its saving, measured on your own traffic, and a call to go through it.

Price: €1,000 fixed price

[Email me about an audit](mailto:office@ngvoicu.dev?subject=LLM%20cost%20audit) [În română](https://ngvoicu.dev/ro/audit-cost-llm/)

### What the audit rests on

My open-source work on the same questions.

- [providers.dev](https://providers.dev)

  It measures how long a prompt cache really lives, per endpoint, model and route, and shows that beside what the provider documents. [The measurements](https://providers.dev/evidence/#cache)

- [pi-cache-keeper](https://pi-cache-keeper.providers.dev)

  It makes Pi’s compaction read from the warm cache. Built on Nico Bailon’s pi-cached-compaction: in his replay of a 667k-token session, the summary cost $0.19 at API rates, against about $1.40 estimated for Pi’s own.

- [Provimux](https://provimux.providers.dev)

  My self-hosted gateway. It names the account that answered each request, keeps the prompt cache in use, and estimates cost by model and client key.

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
