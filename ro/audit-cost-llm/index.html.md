---
title: "Audit de cost LLM: Claude, OpenAI, Gemini — Gabriel Voicu"
description: "Audit de cost LLM pentru echipe care folosesc agenți de programare sau API-uri LLM: tokeni, cache de prompturi, compactare, modele și rute. 1.000 €, preț fix."
canonical: https://ngvoicu.dev/ro/audit-cost-llm/
author: Gabriel Voicu
---

# Audit de cost LLM

## Oferta

Vă reduc factura de Claude, OpenAI sau Gemini.

Pentru echipe care lucrează cu agenți de programare sau cu API-uri LLM. Mă uit la consumul și la configurația voastră și vă spun ce e de schimbat. Lucrez în română sau în engleză.

**Ce primiți.** Un raport scris, cu fiecare schimbare și economia ei, măsurată pe traficul vostru, și un apel în care îl parcurgem împreună.

Preț: 1.000 € preț fix

[Scrieți-mi pentru un audit](mailto:office@ngvoicu.dev?subject=Audit%20de%20cost%20LLM) [In English](https://ngvoicu.dev/consulting/#llm-cost-audit)

### Ce verific

- **Unde se duc tokenii.** Pe fiecare model și pe fiecare rută.
- **Cache-ul de prompturi.** Dacă este citit cu adevărat și cât ține pe rutele voastre.
- **Compactarea.** Când își rezumă agentul conversația și cât costă rezumatul.
- **Modelul și ruta.** Ce model pentru ce treabă și pe unde ajungeți la el: cheie API, abonament sau gateway.

## Pe ce mă bazez

Uneltele mele open source, care răspund la aceleași întrebări. Paginile lor sunt în engleză, ca și [restul muncii mele](https://ngvoicu.dev/work/).

- [providers.dev](https://providers.dev)

  Măsoară cât ține cu adevărat un cache de prompturi, pe fiecare endpoint, model și rută, și arată valoarea lângă cea din documentația furnizorului. [Măsurătorile](https://providers.dev/evidence/#cache)

- [pi-cache-keeper](https://pi-cache-keeper.providers.dev)

  Face ca agentul Pi să își compacteze conversația din cache-ul cald. Pornește de la pi-cached-compaction al lui Nico Bailon: în testul lui, pe o sesiune de 667.000 de tokeni, rezumatul a costat 0,19 $ la prețurile de API, față de circa 1,40 $ estimat pentru rezumatul obișnuit al lui Pi.

- [Provimux](https://provimux.providers.dev)

  Gateway-ul meu, pe care îl găzduiți voi. Spune ce cont a răspuns la fiecare cerere, ține cache-ul de prompturi în uz și estimează costul pe model și pe cheie de client.
