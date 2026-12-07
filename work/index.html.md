---
title: "Work: AI agents, ZeeSpire and open source — Gabriel Voicu"
description: "Enterprise AI agents, application security, ZeeSpire, and open source: Specmint, Kluris, ConsensFlow, providers.dev, Provimux, pi-provimux, pi-cache-keeper."
canonical: https://ngvoicu.dev/work/
author: Gabriel Voicu
---

# Work

## Enterprise work

### Agents that fix security findings

![A list of warnings goes to two small robots that patch a page of code, which then passes through a pipeline to a green check mark](https://ngvoicu.dev/images/work/remediation-agents-800.webp)

**What it is.** Security scanners find problems faster than teams can fix them, and most of the fixes are repetitive. On a cross-team initiative, we built agents that take a static-analysis finding all the way to a merge request and through the project’s pipeline. They now open merge requests for teams across the organization, and another team built them into its own agent platform.

**My part.** I was one of the lead engineers. I built the remediation agents and shaped how they stay safe and how their work gets checked. Every finding is sorted first: the agent may fix it, a developer gets guidance for the fix, or it’s outside what the agent may touch. The security owners carry the risk, so we agreed with them what the agent may do on its own. The model has no credentials and can’t push code; plain, deterministic code does those steps. Tool checks and a separate verification agent look at every fix, and a failed check guides the next attempt. Then a second loop works on whatever breaks in the project’s own CI.

> “The challenge was not simply to have AI generate a fix, but to build a workflow that engineering and security could trust.”

Director of software engineering and distinguished engineer, about automating vulnerability fixes

**Stack:** AI agents, static analysis, merge requests, CI pipelines.

### The shared security library and SDK

![A tangle of separate gatekeeper boxes fades away behind a tidy grid of six services, each with the same small shield and lock inside](https://ngvoicu.dev/images/work/security-sdk-800.webp)

**What it is.** My department’s services used to check security in different places: in proxies in front of them, and in small services that did nothing but validate requests. Every fix had to be made more than once. Now one library inside each service does it, with an annotation for each kind of authentication, from OpenID Connect with enterprise identity providers to HMAC between services, device validation and role checks. The same endpoint can serve clients that send different kinds of tokens.

**My part.** With a colleague, I rewrote the library and integrated the identity providers into it. I led the work on the SDK around it, which puts security, auditing, error handling and secrets in one place, with a shared bill of materials so dependency upgrades happen once for every service. I proposed moving the checks out of the proxies and into the services, then delivered the change and removed the proxy layer. The rewrite helped close findings from penetration tests and let us retire the validation services. Separately, I built a proof of concept for securing Java applications with OAuth, and another part of the company adopted it for all of its Java applications.

> “Excellent work rewriting the Security Library covering multiple authentication and authorization needs in a single library which can be integrated to any application to secure the endpoints.”

A senior colleague, about the library a colleague and I rewrote

**Stack:** OAuth 2.0, OpenID Connect, JWT, HMAC, Vault for secrets, a shared bill of materials.

### MCP agents for an internal platform

![A person at a laptop asks a question in a speech bubble; a coordinator robot passes it to three worker robots, each plugged into a different service](https://ngvoicu.dev/images/work/platform-agents-800.webp)

**What it is.** Agents in front of an internal platform, so teams can ask for what they need in plain language. The platform has many capabilities, each behind its own API, and every team that used it had to learn them one at a time. This was the first multi-agent setup in that stack.

**My part.** I built it: MCP servers in front of two of the platform’s services, a worker agent for each, and an orchestrator agent that keeps the session and coordinates them. Calls are authenticated, with tokens checked against the identity provider’s published keys, and audit-logged. On my own initiative I also built a desktop tool for the Kubernetes clusters our services run on: sign-in across clusters, the logs of every pod in a deployment in one filtered view, AI agents to help read them, and a read-only mode. It does the work of two tools developers used to switch between.

**Stack:** MCP, multi-agent orchestration, JWT and JWKS, audit logging, Kubernetes.

### Moving a department to AI-native work

![Four colleagues around a table with laptops and a shared checklist, helped by two small robots](https://ngvoicu.dev/images/work/ai-native-800.webp)

**What it is.** When generative AI arrived, a few people in my department tried it on the side. Some worried it would replace them. Others didn’t trust AI-written code in production. Both worries were fair. Today spec-driven development is the department’s standard way of building software with AI.

**My part.** I was given the role of driving the move. Before I asked anyone to adopt spec-driven development, I proved it on a real modernization project, with Specmint and later Kluris. I made it a one-command install, answered questions in a channel set up for them, and gave talks and hands-on demos, tailored to other teams’ applications when they asked. I also wrote a skill, tested by its own evaluation suite, that teaches coding agents the company’s design-system components, and curated knowledge bases for the systems we own. When the whole department had to pick up Go, I set up a coding dojo and we learned it together.

**Stack:** Specmint, Kluris, spec-driven development, agent skills with evaluation suites.

- [Consulting](https://ngvoicu.dev/consulting/)
- [The AI-native guide](https://ngvoicu.dev/becoming-an-ai-native-company/)

### Rebuilding the services that deliver software to devices

![A tangle of old wiring fades out behind three clean service blocks that send small packages to a sensor, a box-like device and a screen](https://ngvoicu.dev/images/work/modernization-800.webp)

**What it is.** The services I work on send software and files out to devices in the field. When something goes wrong there, customers feel it, and issues used to be fixed one at a time as they came in. We rebuilt the services on a simpler architecture with clearer, reusable API contracts. They’re now simpler to run and to change.

**My part.** I analyzed the components and recommended the rebuild, then built many of the new services myself: access, upload, retrieval, audit, email and antivirus scanning, several with reusable clients. I moved the gateway from Zuul to Spring Cloud Gateway, with caching and a Spring Security upgrade, added pagination where consumers needed it, and retired old endpoints in stages so no consumer broke. Along the way we moved the services to the company’s Kubernetes platform, and I helped build a shared OpenTelemetry logging framework. I also worked on modernizing a log-processing suite and helped design a multi-year migration of stored data between storage platforms.

**Stack:** Spring Cloud Gateway, Spring Security, Kubernetes, OpenTelemetry, Angular, Python, Kafka.

### Earlier work

**What it is.** Two earlier roles, in 2020 and 2021.

**My part.**

- In 2020, at the same technology company, we built tools for configuring enterprise storage systems and delivered one in time for its product’s launch. I brought its data import down from 40 minutes to under 40 seconds with careful Hibernate and JPA work.
- In 2021, at a financial-services company, I rebuilt the microservice template that new services started from, with modern patterns, standard configuration and tests built in, and wrote a generator that set up a new service in minutes. I also re-engineered two troublesome services, including a move to a different database.

**Stack:** Java, Hibernate and JPA, microservices.

## ZeeSpire

[ZeeSpire](https://zeespire.com/) is my software company, which I co-founded. It started in 2016, when I began taking on Java work as a freelancer. Today we build AI integrations and custom software for clients, and products of our own.

### Atlas

![Three documents pulled from a stack of papers feed the answer in a chat window](https://ngvoicu.dev/images/work/atlas-800.webp)

**What it is.** An enterprise chat assistant built on retrieval-augmented generation, with multi-stage retrieval.

**My part.** It’s one of my own products. I built it end to end.

**Stack:** Google Agent Development Kit for the agents, Qdrant for vector search, Keycloak for sign-in.

### Burn The Burnout

![A short check-in form beside a gauge running from yellow to green, with a rising trend line and a potted plant](https://ngvoicu.dev/images/work/burn-the-burnout-800.webp)

**What it is.** A platform for regular wellbeing check-ins, burnout risk tracking and follow-up support at work. Employees answer short questionnaires and get scores, a color-coded risk level and personal recommendations. When the risk is high, it can suggest or start a structured support plan with activities over a set period. Managers see risk levels and trends for their direct reports, and HR sees teams and the organization as heatmaps. Those views show scores and risk levels, without individual questionnaire responses. An in-app assistant answers questions about the platform and burnout from a curated knowledge base, with access scoped to the person’s role.

**My part.** It’s my product. I designed it, built it end to end and run it in production, and I make its product and engineering decisions. I designed it around separate company tenants, with tenant-scoped queries, database constraints, and privileged-role checks against both the token and the database. The evaluation flow includes backend checks for explicit employee consent. I designed the assistant to stay within its source material, say when it doesn’t know, and avoid diagnosis. It’s live at burntheburnout.ro, in Romanian and English.

**Stack:** Kotlin, Spring Boot 4, PostgreSQL, Next.js 16, React 19, Keycloak, a small TypeScript service for the assistant, Testcontainers.

- [Visit burntheburnout.ro](https://burntheburnout.ro/en)

### InYourMind

![A comfortable armchair beside a simple web page with a contact form, and an envelope flying out of it](https://ngvoicu.dev/images/work/inyourmind-800.webp)

**What it is.** A presentation and intake site for a psychotherapy and psychiatry practice, in Romanian and English. Visitors find the practice and send an intake or contact request, which reaches the practice by email. There is no application database.

**My part.** We built it at ZeeSpire.

**Stack:** Astro, as a static site on Cloudflare Pages, with forms sent through Resend.

- [Visit inyourmind.ro](https://inyourmind.ro)

### AI-native talks and consulting

![Gabriel at a whiteboard, running a workshop for a small team of developers](https://ngvoicu.dev/images/consulting/workshop-800.webp)

**What it is.** Talks and workshops, from “what is an LLM?” all the way to AI-native companies, software factories and AgentOS, and hands-on training for developers.

**My part.** I give them myself, on-site or remotely, and I can join a team and set it up in its own repositories.

- [Consulting](https://ngvoicu.dev/consulting/)
- [Coding-agent setup](https://ngvoicu.dev/consulting/#agent-setup)
- [Workshop: coding agents without bill shock](https://ngvoicu.dev/consulting/#workshop)
- [The AI-native guide](https://ngvoicu.dev/becoming-an-ai-native-company/)

## Open source

Six MIT-licensed tools for AI coding agents and the models behind them, and a benchmark with a public method and public results, all from 2026. I build them and use them in my own work.

### Specmint

![Two hands pass a checklist document from one terminal window to another, like a baton](https://ngvoicu.dev/images/work/specmint-800.webp)

**What it is.** Coding agents lose their plan when the session ends. Specmint keeps it. It researches your codebase, interviews you, then writes a spec with phases, tasks, a decision log and resume context into `.specs/`. The next session picks it up, in whichever tool you open.

**My part.** I wrote it. It comes as four skills: core and test-first, each writing specs as Markdown or HTML. The test-first variants work red, green, refactor.

**Stack:** Agent Skills. Works with Claude Code, Codex, Cursor, Windsurf, Cline and Gemini CLI.

**Install:**

```
npx skills add ngvoicu/specmint-core -g
```

**Three more variants**

- ```
  npx skills add ngvoicu/specmint-tdd -g
  ```

  Test-first.

- ```
  npx skills add ngvoicu/specmint-core-html -g
  ```

  Specs as HTML, with diagrams, diffs and mockups.

- ```
  npx skills add ngvoicu/specmint-tdd-html -g
  ```

  Test-first, as HTML.

- [specmint.ngvoicu.dev](https://specmint.ngvoicu.dev)
- [The article](https://ngvoicu.dev/articles/specmint-persistent-ai-coding-specs/)
- [The video](https://www.youtube.com/watch?v=QSI-C57bt78)

### Kluris

![A brain drawn as linked note cards, with three robot terminals reading from it and a person ticking a new note with a check mark](https://ngvoicu.dev/images/work/kluris-800.webp)

**What it is.** Agents start every session knowing nothing about your team. Kluris gives them one shared brain: a git repository of Markdown notes, organized as lobes, neurons and synapses, that agents search with ranked keyword search. Agents propose new knowledge, and a person approves every write.

**My part.** I wrote it. It’s a single binary, written in Rust, that installs each brain as a skill in your coding agents, among them Claude Code, Codex, Cursor, Copilot and Hermes. Every command keeps the brain in step with your team through git.

**Stack:** Rust, Markdown in git, BM25 keyword search. Runs on macOS, Linux and Windows.

**Install:**

```
curl -fsSL https://kluris.ngvoicu.dev/install.sh | sh
```

**On Windows**

- ```
  irm https://kluris.ngvoicu.dev/install.ps1 | iex
  ```

  In PowerShell.

- [kluris.ngvoicu.dev](https://kluris.ngvoicu.dev)
- [The article](https://ngvoicu.dev/articles/the-sme-your-team-never-had/)
- [The video](https://www.youtube.com/watch?v=ei1F0ZbNX3o)

### ConsensFlow

![A person at a board of task cards, handing cards to three terminal windows: a coding robot, a reviewer with a magnifier and a tester with a check mark](https://ngvoicu.dev/images/work/consensflow-800.webp)

**What it is.** A desktop app that runs a team of AI coding agents on your project. You talk to one agent, the Chief of Staff. It plans the work and puts tasks on a board; the other agents on your staff pick them up, each in a terminal of its own, and every result comes back to the board. ConsensFlow works through the coding agents you already use (Claude Code, Codex, Pi, Devin and Muse Code), with your own logins. It stores no passwords and needs no API keys. You can make every message between agents wait for your approval.

**My part.** I wrote it. It started in July 2026 as a Claude Code plugin and a Pi extension that let your agent ask a different model for a second opinion. It’s now this desktop app.

**Stack:** Rust, Tauri, xterm.js. Runs on a Mac with Apple silicon (macOS 13.5 or later) and on Windows 10 or 11, 64-bit.

- [consensflow.ngvoicu.dev](https://consensflow.ngvoicu.dev)
- [Download for Mac or Windows](https://github.com/ngvoicu/consensflow/releases)
- [Source on GitHub](https://github.com/ngvoicu/consensflow)

### The providers.dev family

A second family, since November 2026, under its own name: the models behind the agents, as each provider and access method really exposes them, tools to use them well, and a benchmark of a chief with workers against one model alone. I set teams up with them: [the coding-agent setup](https://ngvoicu.dev/consulting/#agent-setup).

#### providers.dev

![A ledger of model cards fed by four windows; a robot times an hourglass with a stopwatch, and a person with a magnifying glass looks at two pinned notes with a small warning sign between them](https://ngvoicu.dev/images/work/providers-dev-800.webp)

**What it is.** The real context window, maximum output, price and cache lifetime of a model for the way you actually reach it: an API key, a reseller or a subscription login such as Claude Code, Devin or Google Antigravity. Your tools size their conversations and their compaction from these numbers: with too small a window they compact too early, and without the cache’s real lifetime they can’t keep it warm or compact before it goes cold. Each quantity has one value, measured where it can be measured, with every source’s own figure beside it and a warning where they disagree. A price is the list price in effect when the data was published. Every model, provider and entry has its own page, and Provimux and pi-cache-keeper read the same data.

**My part.** I built it, and groundtruth, the tool that does its measuring:

- The subscription logins and other providers the imported catalogue doesn’t list, and corrections to single fields, each with its reason and its source. A release date only from the lab’s own sources.
- The rule that gives each quantity one safe value (input window, maximum output, the short and the long cache lifetime, price): measurements first, then the corrections, every source kept beside it.
- groundtruth, which measures how long prompt caches really live and how large the limits really are, per endpoint, model and route. A subscription login is measured first through the vendor’s own client (Claude Code, Codex CLI, Devin CLI, Muse Code), driven as its user drives it, and a gateway as a coding agent meets it: Pi through Provimux, with the account that answered each request. Each measurement names the client that sent it, and each cache evaluation counts by groundtruth’s published counting rules.
- Each provider’s model list as the vendor itself gives it to a signed-in account, read every day.
- Prices: list prices only, each the one in effect when the data was published, with the dated changes that come next. A subscription entry shows the API list price of the same model.
- The site and the API: a page for every model, provider and entry, and a read-only JSON API with no key, one contract every object keeps, an OpenAPI document and versions. `/api/v2/meta` (under `directory.pi_routes`) says which providers.dev provider each of Pi’s providers is, with an API key and with a login.

**Stack:** TypeScript and Astro on Cloudflare Workers, the pages built at deploy. groundtruth is TypeScript on Node, with no runtime dependencies, and Python to drive the vendors’ clients.

**Try the API:**

```
curl https://providers.dev/api/v2/entries/anthropic/claude-opus-5-5
```

- [providers.dev](https://providers.dev)
- [The API](https://providers.dev/docs/api/)
- [Source on GitHub](https://github.com/ngvoicu/providers.dev)
- [groundtruth on GitHub](https://github.com/ngvoicu/groundtruth)

#### Provimux

![Three robot terminals and a person at a laptop, each holding the same small golden key, send lines into one stone archway with a key in its lock; lines run on to six windows holding keys and badges, and a small tag flies back from the second](https://ngvoicu.dev/images/work/provimux-800.webp)

**What it is.** One key for every AI account. Provimux is a self-hosted AI gateway: one endpoint that speaks the OpenAI, Claude and Gemini formats for your AI API keys (Anthropic, OpenAI, Gemini, Vertex, xAI and Meta keys, OpenRouter and any OpenAI-compatible service), for you or your whole team, each person with a client key of their own. Several keys can serve one name, tried in the order you set, so a rate-limited key hands the request to the next. It keeps the prompt cache in use, so you pay for a prompt once and read it after that; it names the account that answered, and its Savings page estimates cost by model and client key and shows what prompt caching was worth. It can also use a subscription login you own, for your own use, where its provider allows it.

**My part.** I build it, as my distribution of [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI):

- Virtual models: a model name you set, on every account that can serve the model, made in one save, and the switch “Serve only virtual models”, which serves nothing else.
- The console’s own pages: Accounts (every API key and login, and whether it works now), Models (every name, the accounts behind it in the order they are tried, their cooldowns), Savings (cost estimates by provider, model and client key, and what prompt caching was worth) and Restarts (what a stop or an upgrade does to the answers in flight).
- Who answered: every response names its account (an API key or a login, the provider and host) and, where Provimux can map the request it sent, the providers.dev entry of the model that answered. With `X-Provimux-Protocol: 3`, the model list names the accounts behind each model in the order they are tried and maps them to their providers.dev entries so tools read the published prices and cache lifetimes of what answered.
- Fallbacks that come back: an overloaded Anthropic or OpenAI key gets one more try before the request moves down your list, and a conversation that fell back returns to its first account by itself, after a time you set on the console’s Routing page.
- Restarts: a stop, a restart or an upgrade lets the answers in flight finish and, with session affinity on, conversations go back to the account whose cache holds them.
- The right limits: models you declare under an API key report their real context window and output limit, and a name that several accounts serve reports the smallest of their limits.
- Live model lists: your API keys and the Claude, Codex, Meta and Devin logins serve what their own accounts list, kept up to date by themselves, so retired models go and new ones appear the day they are listed.
- The prompt cache kept in use: on OpenRouter, cache markers and one upstream per conversation, with each model’s real limits and reasoning levels; on OpenAI keys, the caller’s longer cache lifetime; on a Codex WebSocket, no double bill for a replay.
- Devin: each model’s real output limit, and a quota pause on the one model that ran out, not on the whole login.
- pi-provimux, its Pi extension, which brings your API keys into Pi through Provimux or CLIProxyAPI: each model in Pi’s `/model` says which accounts serve it, the footer names the service that answered, and pi-cache-keeper gets the published prices and cache lifetimes of what answered. `/provimux-route` shows which account a conversation is on and moves it back to a free first route. Claude models go in Claude’s own format, which brings Anthropic’s 1-hour cache.

**Stack:** Go, with a React and TypeScript console. Runs on macOS, Linux, Windows and FreeBSD, and in Docker.

**Install:**

```
brew install ngvoicu/tap/provimux
brew services start provimux
```

**With Docker, or from a release archive**

- ```
  docker run -d --name provimux -p 8317:8317 \
    -v "$PWD/config.yaml:/CLIProxyAPI/config.yaml" \
    -v "$PWD/auths:/root/.cli-proxy-api" \
    ghcr.io/ngvoicu/provimux:latest
  ```

  For linux/amd64 and linux/arm64. Archives for macOS, Windows, Linux and FreeBSD are on [the releases page](https://github.com/ngvoicu/provimux/releases).

- [provimux.providers.dev](https://provimux.providers.dev)
- [Source on GitHub](https://github.com/ngvoicu/provimux)
- [The console, provimux-ui](https://github.com/ngvoicu/provimux-ui)
- [pi-provimux](https://github.com/ngvoicu/pi-provimux)
- [pi-provimux on npm](https://www.npmjs.com/package/pi-provimux)

#### pi-cache-keeper

![A long scroll from a robot’s terminal runs through a warm, glowing jar of rolled pages, and robot hands fold its end into one short card; an hourglass runs low, a small robot tends the flame under the jar, and a person walks off with a coffee mug](https://ngvoicu.dev/images/work/pi-cache-keeper-800.webp)

**What it is.** Summarize long Pi chats for less. When a Pi chat gets long, Pi replaces older messages with a summary, written at the full input price. pi-cache-keeper writes that summary from the cache the session already built, which the provider reads at its cache-read price: when the context gets full, and just before the cache expires when you step away, so your next message carries the summary instead of paying to write the whole session again. In our run of a 642k-token Opus 5.5 session, at Anthropic’s list prices, compacting 19 s before the cache expired cost $0.224, with 99.7% read from the cache, against $0.796 for Pi’s own compaction: 72% less. After an idle hour, compacting and the next message cost $0.53, against $3.21 (computed from the measured tokens) for that message once the cache had expired with plain Pi’s default 5-minute cache (84% less), or $5.14 if you ask for the 1-hour cache (90% less). Two extras stay off until you turn them on: keeping the cache warm through a break, and a model you pick to write the summary when the cache is cold. The summarizer gets the tool output the model saw, past Pi’s usual 2,000-character cut (through pi-claude-bridge, a tool result over about 50 KB is a 2 KB preview), and the footer shows how long the cache stays warm and the price. What Pi doesn’t know about a model, it fills in from providers.dev.

**My part.** It grew from Nico Bailon’s [pi-cached-compaction](https://github.com/nicobailon/pi-cached-compaction). I added:

- Compacting early, when the context is full: at 90% of the window or a token cap you set, while a summary still fits. Pi waits for its last 16k tokens, too little room for a summary on a big model, so its own compaction runs at full price.
- A fallback model, off by default: when the cache is cold, the summary would cost your session model’s full input price, so a model you pick (a cheaper one, or one on a login with quota to spare) writes it instead, and the session goes on with its own model. It steps in too when your model refuses the summary or can no longer hold the conversation.
- Keeping the cache warm through a break, off by default, so your next message reads the session instead of paying to write it again: for as long as you choose, within a budget of about one cache miss. `/cache-keeper-stop` stops new refreshes in every window, and `/cache-keeper-warm` lets it warm a model again after two refreshes in a row missed the cache.
- The footer: the countdown and what it means for cost, the cache lifetimes and the tier in use, what the last request asked for, the price, whether a subscription or an API key answered, and what went wrong, fitted to the terminal’s width. Through Provimux or CLIProxyAPI, it says what really answered, with its price and cache lifetimes.
- Model data from providers.dev: cache lifetimes, input limits and prices, looked up at the providers.dev provider that each of Pi’s providers is, for 41 of Pi’s 42 API-key providers and 6 of its 7 subscription logins.
- `/cache-keeper-settings`: a menu for the eight settings, and settings per session over the defaults.

**Stack:** TypeScript, as a Pi extension, with no runtime dependencies. Needs Pi 1.6.0 or newer.

**Install**, then run `/reload` in Pi:

```
pi install npm:pi-cache-keeper
```

- [pi-cache-keeper.providers.dev](https://pi-cache-keeper.providers.dev)
- [Source on GitHub](https://github.com/ngvoicu/pi-cache-keeper)
- [On npm](https://www.npmjs.com/package/pi-cache-keeper)
- [Changelog](https://github.com/ngvoicu/pi-cache-keeper/blob/main/CHANGELOG.md)

#### Team vs Solo

![One robot alone at its laptop, and a chief robot handing cards to three worker robots, build the same flywheel machine from one pinned plan; a box of hidden checks, a stopwatch and a price tag hang above, and a person compares the two finished machines](https://ngvoicu.dev/images/work/team-vs-solo-800.webp)

**What it is.** One model alone, or a chief with workers? Team vs Solo is a benchmark of coding models by providers.dev. It gives the same written request to one coding model working alone and to a chief model that hands tasks to workers. Hidden checks score what each one built, and each run is also measured on its price, the tokens at list prices, and on its time on the clock. The question: does a chief with workers match the best single model, and at what price and time? The first round is being played; its results appear on the site when it is complete.

**My part.** I build the tests, and I publish the method and the results openly:

- Three ways to do the same request: Solo, one model alone; Delegation, a chief that hands tasks to workers and reads their reports; and Active, where the chief and its workers also talk while a worker works. The models work in their usual coding tools: Claude Code, Codex or Pi.
- Three tests, each one written request for a piece of software: Tally (extend an accounting tool from version 1.0 to 2.0), Conduit (a blog app: a Go server and a plain web front) and Valkey (a Valkey-compatible server in Go or Rust).
- The score: the number of cases the finished build passed, counted by checks the models never see. For Valkey they are 1,707 cases from a fixed subset of Valkey’s own public integration tests; for the other tests the checks are private.
- Which runs count: a run is ranked only if it ended because the model said it was done and every check judged every one of its cases. Any other run is listed as not ranked, with the reason.
- Keeping the checks out of reach: every session runs inside a lock of the operating system that refuses it the places where the checks are kept, and each run’s records are screened for reads outside the project.
- What is public: the method and its limits, and the results of each round once it is complete, with one record for each run. The requests and the hidden checks stay private, so every run stays fair.

- [teamvssolo.providers.dev](https://teamvssolo.providers.dev)
- [The method and its limits](https://teamvssolo.providers.dev/method/)
- [The tests](https://teamvssolo.providers.dev/tests/)

### Pools for CLIProxyAPI

![Five windows, each holding a key, send lines into one round green pool, and one line runs on to a laptop where a robot works; a person guides the last line into the pool](https://ngvoicu.dev/images/work/cpa-pools-800.webp)

**Deprecated and archived:** no further releases. What it did is now part of [Provimux](https://ngvoicu.dev/work/#provimux), above, as virtual models: a model name you set on every account that can serve a model, made on the console’s Models page, and the switch “Serve only virtual models” takes the place of the plugin’s pools-only view. See [Virtual models on provimux.providers.dev](https://provimux.providers.dev/#virtual-models). The plugin stays here as the place where virtual models began.

**What it is.** A plugin for [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), the open-source proxy that serves your AI subscriptions and API keys as one local API. Every provider names the same model differently, so the same model from different accounts never shares the load. The plugin adds a Pools page to the proxy’s console: pick a model, and every account and key that serves it joins one pool under the model’s plain name. New accounts join on their own, and model lists drop provider labels such as “(Devin)”.

**My part.** I wrote it. It saves pools as the proxy’s own model aliases, so routing stays with the proxy and the pools keep working without the plugin. It was submitted to the CLIProxyAPI plugin store.

**Stack:** Rust, a CLIProxyAPI plugin with a plain JavaScript page. Runs on macOS, Linux and Windows.

- [The article](https://ngvoicu.dev/articles/cliproxyapi-model-pools/)
- [Source on GitHub](https://github.com/ngvoicu/cpa-pools-and-aliases)
