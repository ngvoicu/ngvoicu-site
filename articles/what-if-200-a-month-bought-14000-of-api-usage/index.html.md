---
title: "What If $200 a Month Bought $14,000 of API Usage?"
description: "Why AI subscriptions should become API plans: one monthly balance, an API key for every tool, published prices for every model, and limits you can see."
canonical: https://ngvoicu.dev/articles/what-if-200-a-month-bought-14000-of-api-usage/
author: Gabriel Voicu
published: 2026-12-02
updated: 2026-12-02
---

# What If $200 a Month Bought $14,000 of API Usage?

By Gabriel Voicu, published 2 December 2026

Suppose my $200 a month bought $14,000 of API usage, counted against a public price list. I’d spend it during the month, in whatever tool I liked. Anything left would expire, and the next month would start with a full balance.

The figures are illustrative, and each provider would set its own. The proposal itself is simple: **make the subscription an API plan that works in every compatible tool.**

![Ink-and-watercolour painting: a developer with a shoulder bag holds up one small green card before a row of four doors, marked with a chat bubble, a terminal prompt, curly braces and a small robot peeking out. Each door has the same keyhole, glowing green, and one round gauge hangs above them.](https://ngvoicu.dev/articles/what-if-200-a-month-bought-14000-of-api-usage/images/doors-1200.webp)

## Even OpenAI has three doors

Take Pi, an AI coding tool. Its menu lists [OpenAI](https://github.com/earendil-works/pi/blob/main/packages/ai/src/providers/openai.ts) and [OpenAI Codex](https://github.com/earendil-works/pi/blob/main/packages/ai/src/providers/openai-codex.ts), and the OpenAI entry connects in two ways.

| Connection in Pi | What pays for the usage |
|---|---|
| `openai` + API key | Your API account, billed separately |
| `openai` + Sign in with ChatGPT | Your eligible ChatGPT plan |
| `openai-codex` + Codex sign-in | Your eligible ChatGPT plan, through the Codex connection |

That’s one company, two menu entries, three ways to connect and two billing systems: OpenAI [bills API-key usage separately from ChatGPT](https://help.openai.com/en/articles/9039756-managing-billing-for-chatgpt-and-the-api-platform).

So before I can start, I have to answer a question that should be obvious: am I using the subscription I already pay for, or paying separately?

Choosing how to connect an editor shouldn’t require a billing tutorial.

## One subscription, every tool

Every model request would draw on the same balance, whether it came from the provider’s chat app, its coding agent, Pi, or software I wrote myself.

The provider still gets the monthly payment. It can still build a great app and give me reasons to choose it. But changing tools should take no more than authorizing another client. My subscription should follow me.

## Just give me an API key

For developer tools, I want one way to connect: an API key. I create it, add it to Pi or my own agent, and it spends the same monthly balance. Each tool gets its own key, with clear permissions, a spending limit and easy revocation, and I can see what each key spends.

OpenAI is already halfway there. With [Sign in with ChatGPT](https://help.openai.com/en/articles/20001542-using-your-chatgpt-plan-in-other-apps-and-sites), a Go, Plus, Pro, or Business plan can pay for a participating app’s requests. On Go, Plus, and Pro, Settings \> Usage shows each app’s usage and lets you set a weekly limit for it, all from one allowance: “An app limit is a cap - not a separate pool of usage.” Now do the same with plain API keys, priced at a published meter.

Claude’s Pro and Max plans are further away. Anthropic’s Claude Code documentation says subscription sign-in [“is designed to support ordinary use of Claude Code and other native Anthropic applications”](https://code.claude.com/docs/en/legal-and-compliance#authentication-and-credential-use), and that third-party developers may not offer Claude.ai login in their own apps.

[OAuth](https://www.rfc-editor.org/rfc/rfc6749.html) could draw from the same balance too. I’d rather have a key: one credential type for every tool.

## Same model, same meter

Publish the price of each model: input, output and cache. Give me a live balance and a usage API, so my tools can show the same figures the provider does.

[Anthropic’s API pricing](https://platform.claude.com/docs/en/about-claude/pricing) already separates ordinary input, output, cache writes and cache reads. That accounting should carry through the whole subscription, and the same request should cost the same whichever client sends it.

## Let good engineering buy more AI

A tool that picks a cheaper model where one will do, sends less context and reuses discounted cached input should make the balance last longer.

With the costs visible, I could compare workflows on quality and on what they consume. I could see which decisions saved money and which ones burned through my allowance.

## Use it or lose it, and know what it’s worth

Monthly expiry is part of the deal. I get a generous allowance, and the provider gets recurring payments without unused credit piling up forever.

Expiry helps the economics, but it won’t make every allowance affordable. The real figure depends on the provider’s costs and on how heavily customers use it.

Whatever the figure, $14,000 should mean $14,000 at the published rates, with those rates fixed for the period I’ve paid for. A large balance means little if its purchasing power can quietly shrink.

## Keep the limits, open the tools

Providers can still enforce published rate limits and concurrency caps. Those govern how fast I can use the service; the balance governs how much. Both should be visible, both should apply the same way in every compatible client, and third-party tools should be explicitly supported.

This would still be a quota. It would be one I could understand, measure and use where I want.

**Give me a clear budget. Let me choose how to spend it.**

---

*2 December 2026. I build Pi extensions and [providers.dev](https://providers.dev), which measures what each route really costs.*

Gabriel Voicu

I’m a software engineer. I build AI agents that work inside large systems, and I write open-source tools for coding agents.

[More about me](https://ngvoicu.dev/about/)
