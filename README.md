<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F2027,50:203A43,100:2C5364&height=235&section=header&text=Andrii%20Kohut&fontSize=70&fontColor=E6F1F5&fontAlignY=40&desc=AQA%20LEAD%20%E2%80%A2%20SENIOR%20SDET%20%E2%80%A2%20WARSAW%2C%20POLAND&descSize=16&descAlignY=62&animation=fadeIn" width="100%" alt="Andrii Kohut — AQA Lead / Senior SDET" />

<img src="https://readme-typing-svg.demolab.com/?font=Fira+Code&weight=600&size=21&duration=3200&pause=900&color=2A9D8F&center=true&vCenter=true&width=760&lines=I+build+test+systems+teams+can+trust.;Slow+feedback%3F+Flaky+suites%3F+Untrusted+builds%3F;TypeScript+%C2%B7+Playwright+%C2%B7+WebdriverIO+%C2%B7+Appium+%C2%B7+CI%2FCD;Quality+is+an+engineering+problem%2C+not+a+phase." alt="I build test systems teams can trust" />

<br/><br/>

<img src="https://img.shields.io/badge/ROLE-AQA_LEAD_%C2%B7_SENIOR_SDET-1a7f74?style=for-the-badge&labelColor=0d1117" alt="Role: AQA Lead / Senior SDET" />
<img src="https://img.shields.io/badge/EXPERIENCE-8%2B_YEARS_IN_QA-1a7f74?style=for-the-badge&labelColor=0d1117" alt="Experience: 8+ years in QA" />
<img src="https://img.shields.io/badge/FOCUS-SCALABLE_TEST_AUTOMATION-1a7f74?style=for-the-badge&labelColor=0d1117" alt="Focus: Scalable Test Automation" />
<img src="https://img.shields.io/badge/SCOPE-WEB_%C2%B7_MOBILE_%C2%B7_API-1a7f74?style=for-the-badge&labelColor=0d1117" alt="Scope: Web, Mobile, API" />

<img src="https://img.shields.io/badge/DOMAINS-B2B_SAAS_%C2%B7_HEALTHCARE_%C2%B7_FINTECH-e9c46a?style=for-the-badge&labelColor=0d1117" alt="Domains: B2B SaaS, Healthcare, Fintech" />
<img src="https://img.shields.io/badge/LOCATION-WARSAW,_POLAND-e76f51?style=for-the-badge&labelColor=0d1117" alt="Location: Warsaw, Poland" />

<br/><br/>

<a href="https://www.linkedin.com/in/andrii-kohut/"><img src="https://img.shields.io/badge/LinkedIn-andrii--kohut-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
<a href="mailto:a.kogut01@gmail.com"><img src="https://img.shields.io/badge/Email-a.kogut01%40gmail.com-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" /></a>

</div>

## 🧭 whoami

- 🎯 **AQA Lead / Senior SDET (TypeScript / JavaScript)**, Warsaw. 8+ years in software quality, 5+ of them in hands-on test automation. I build web and mobile automation frameworks from scratch with Playwright, WebdriverIO and Appium, and wire them into CI/CD so teams ship with confidence.
- 👥 Today I lead a QA team that owns the quality of a core part of a B2B SaaS product: the manual + automated test strategy and release sign-off, a web & mobile framework built from scratch that became the team's main regression suite, an in-house iOS/Android device farm for parallel runs, and **Claude Code agentic workflows** that give the whole team one entry point for AI-assisted testing.
- 🌍 Domains: **B2B SaaS, healthcare and fintech** — on web, mobile web, native iOS and Android (React / React Native apps under test). On a healthcare project I tested and automated **Bluetooth Low Energy** between an Apple Watch / iPhone app and a medical device, on real hardware: pairing, reconnects, data sync, out-of-range and background edge cases.
- 🚀 I'm building two products of my own, end to end: **[Forma](https://github.com/forma-finance)** — a financial operating system for freelancers, and **[Zagaday](https://github.com/zagaday)** — AI-personalized party games.
- 🔬 In the open, I've built and maintain **[Flakemetry](https://github.com/AKogut/flakemetry)** (test runs as traces) and **[Sentra](https://github.com/AKogut/ai-flaky-test-triage)** (AI triage for CI failures, now a GitHub Action for any Playwright or Vitest suite) — and I'm pushing **AI-assisted quality engineering** well past autocomplete.
- 🤖 Two agents work beside me: **[kogut](https://github.com/AKogut/ai-agentic-workflow)** maintains my open-source repos, and **steward** does the engineering work on my private products — policy in code, judgement in the model.

## 🎯 Problems I solve

| The problem | How I solve it | Proof in the open |
|---|---|---|
| *"Our suite is flaky and nobody trusts red anymore."* | Treat every test run as a **trace**, not a pass/fail report. Measure what varied between passing and failing runs, make flakiness **explainable**, and eliminate it with data instead of re-runs. | [Flakemetry](https://github.com/AKogut/flakemetry) |
| *"Engineers burn hours triaging CI failures."* | Put an **AI triage layer** in the pipeline: classify every failure on two orthogonal axes, hypothesise the root cause, post **one** actionable PR comment — and hold the model to a hand-labelled golden dataset and a non-LLM baseline. | [Sentra](https://github.com/AKogut/ai-flaky-test-triage) |
| *"Feedback takes hours — every branch queues for one shared staging env."* | Give every pull request its **own ephemeral environment**: isolated Kubernetes namespace, suite sharded across parallel Indexed Jobs, one aggregated report, and a teardown the pipeline itself proves. | [Ephemeral K8s test envs](https://github.com/AKogut/ephemeral-k8s-test-envs) |
| *"Our E2E suite collapsed as soon as a second person touched it."* | Architecture before scripts: page objects, fixtures and selectors as **separate layers**, suites split by trigger, a global health check that fails fast with a reason. Built for a team to **extend**, not just to run. | [Playwright E2E framework](https://github.com/AKogut/playwright-ecommerce-framework) |
| *"API tests are green, but integrations still break in production."* | Test **contracts, not status codes**: schema validation on every response — including **across services** — consumer-driven contracts with Pact, property-based tests that generate the edge cases nobody hard-codes, and k6 performance budgets. | [Microservices API testing](https://github.com/AKogut/restful-booker-api-testing) |
| *"Appium or native? Everyone argues, nobody measures."* | Test the **same app three ways** — Appium, XCUITest, Espresso: 70 · 63 · 60 cases traced to **one shared test-case catalogue**, behind one CI pipeline with a combined report, so the trade-off is demonstrated on evidence, not opinion. | [Mobile automation, 3 ways](https://github.com/AKogut/mobile-task-manager-automation) |
| *"Dependabot PRs pile up — and green CI doesn't prove an upgrade is safe."* | Split the work: **policy in code, judgement in the model.** Tested scripts own the merge gate; the AI only reads release notes against the code actually in use and explains red workflows. It can hold a PR back, never merge past a blocker, and every fix it writes is merged by me. | [kogut](https://github.com/AKogut/ai-agentic-workflow) |
| *"We have no automation at all. Where do we even start?"* | Build the framework from scratch, wire it into CI/CD from day one, and mentor the team until the system is **theirs** — I optimise for what keeps working after I leave the room. | every repo here started as an empty folder |

## ⚙️ How I work

1. **Start from the problem, not the tool.** Frameworks, runners and dashboards are consequences. The failure mode you are fighting comes first; the stack follows.
2. **Tests are production code.** Same architecture standards, same code review, same refactoring discipline. A suite nobody can extend is technical debt with a green checkmark.
3. **CI from day one.** A test that doesn't run on every change doesn't exist. Quality gates, sharding and fail-fast health checks are part of the framework, not an afterthought.
4. **Make quality observable.** Reports, traces, metrics. A red build must mean something — flakiness is a signal to measure and eliminate, not noise to re-run.
5. **AI with evals, not vibes.** I use AI for test generation, failure triage and root-cause analysis — and hold it to golden datasets and baselines like any other system in the pipeline.
6. **Prove the boring parts.** Teardown is tested. Reports are published. Docs let the next engineer onboard without me. Done means demonstrated.

## 🚀 Products I'm building

Two products, both mine from A to Z — product thinking, code, infrastructure and quality:

### 🏦 [Forma](https://github.com/forma-finance) · `@forma-finance`

**The financial operating system for freelancers, creators and the self-employed.** Self-employed people don't have a financial system — they have fragments: a spreadsheet, a government portal, an accountant who answers in three days, and their own memory. Forma is the calm, guided layer on top, answering three questions on every screen: *am I okay? what needs attention? what happens next?* Mobile-first (React Native, iOS + Android), built on a deterministic, versioned, source-backed rule engine — Poland first, starting with Ukrainians running a JDG.

**Stage:** 🟡 **pre-release** — onboarding, the Today and Money screens and the on-device rule engine are built; the first Polish ruleset, thirteen obligations each cited to its act, awaits professional review. The website is built, with deployment next · Ukrainian, Polish and English from day one.

### 🎲 [Zagaday](https://github.com/zagaday) · `@zagaday`

**Party word games, personalized by AI.** An offline-first party word game (explain-the-word, team vs team) with a twist no clone has: type *"Olia's bachelorette party"* or *"IT company offsite"* — and AI generates a word deck that's actually about **your** crowd. Generated once, stored locally, playable offline forever. Ukrainian-first 🇺🇦, decks are never translated — each language gets its own culturally-native content. And no ads mid-round, ever.

**Stage:** 🚧 **iOS ready for TestFlight** — moving along a six-stage roadmap:

| Piece | Status |
|---|---|
| Product spec, design system, content guidelines | ✅ done — the source of truth |
| iOS app — Swift 6 · SwiftUI · SwiftData · StoreKit 2 | ✅ built and tested — 1.0 ships free with 750 words, purchases are built and switched off; TestFlight, then the App Store |
| AI deck generation + Pro (Python/FastAPI backend) | 🚧 built and tested offline — the differentiator, dark in the apps until launch |
| Android app — Kotlin · Jetpack Compose | 🚧 the whole game is ported and playable offline; Google Play after iOS ships |
| Website — landing, legal pages, press kit (Astro) | ✅ built in Ukrainian and English — goes live with the launch |
| Polish & English decks | 📋 planned |
| Online mode | 🔮 only if traction proves it |

## 📦 Projects & completion status

| Project | What it is | Stack | Status |
|---|---|---|---|
| **[Flakemetry](https://github.com/AKogut/flakemetry)** | OpenTelemetry-native test-intelligence platform — test observability, explainable flaky-test detection, AI root-cause analysis; Playwright, Vitest, Jest and WebdriverIO reporters on npm, a pytest plugin, a GitHub Action, and a [live demo](https://akogut.github.io/flakemetry/demo/) on the real CI history of four public suites | TypeScript · OpenTelemetry · Fastify · PostgreSQL · Next.js · Helm | <!-- progress:AKogut/flakemetry -->`▓▓▓▓▓▓▓▓▓░` ~95%<!-- /progress --> · 🟢 **released — maintained** (the pytest plugin on PyPI and the public launch left) |
| **[Sentra — AI flaky-test triage](https://github.com/AKogut/ai-flaky-test-triage)** | AI triage layer for CI failures — two-axis classification, root-cause & fix-suggestion agents, one PR comment; a GitHub Action for any Playwright or Vitest suite. Both axes right on **92%** of 39 hand-labelled failures vs 36% for a non-LLM baseline, and on 73% of 15 held-out ones ([evaluation](https://github.com/AKogut/ai-flaky-test-triage#evaluation-honestly)) | TypeScript · Claude API · Zod · Vitest · Playwright · GitHub Actions | <!-- progress:AKogut/ai-flaky-test-triage skip=After -->`▓▓▓▓▓▓▓▓▓▓` 100%<!-- /progress --> · 🟢 **released — <!-- version:AKogut/ai-flaky-test-triage -->v1.10.1<!-- /version -->**, maintained; already triaging the Playwright framework below |
| **[kogut — agentic maintainer](https://github.com/AKogut/ai-agentic-workflow)** | Maintenance agent for the seven public repos in this table, its own included, and their 71 CI workflows — Dependabot reviews, red-CI diagnosis, hygiene audits, fix PRs under its own GitHub App ([how it works](#-two-agents-one-method)) | Claude Code · Bash · jq · GitHub App · Discord | `▓▓▓▓▓▓▓▓▓▓` 100% · 🟢 **live — <!-- version:AKogut/ai-agentic-workflow -->v1.3.0<!-- /version -->**, 110 Dependabot PRs merged since October 2026 |
| **steward** 🔒 | Engineering agent for my private products — a bot writes, an independent session reviews, a gate in code decides what merges; nine repositories, two Macs | Claude Code · Bash · jq · GitHub App · JSON Schema | <!-- progress:AKogut/steward skip=Beyond -->`▓▓▓▓▓▓▓░░░` ~75%<!-- /progress --> · 🟡 **building** — the first slice works on a real repository, from issue to merge; more lanes and projects next |
| **MoonTrack** 🔒 | Time-off management for teams — approvals, leave balances with accrual, team calendar with Google, Outlook and Apple subscriptions, two-step sign-in, audit log, isolated multi-tenant organisations — built together with its test suite (Playwright E2E + API specs, pytest, Vitest) in one monorepo | Python · FastAPI · SQLAlchemy · PostgreSQL · Next.js 16 · TypeScript · Playwright · pytest · Docker | <!-- progress:AKogut/moontrack -->`▓▓▓▓▓▓▓▓▓░` ~95%<!-- /progress --> · 🟢 **beta — v0.1.0-beta.5**, the whole request-to-approval loop works (first deployment next) |
| **[Ephemeral K8s Test Envs](https://github.com/AKogut/ephemeral-k8s-test-envs)** | Per-pull-request ephemeral environments on Kubernetes — isolated namespaces, 113 API tests sharded across 4 Indexed-Job pods (~3.2× faster), aggregated Allure report, teardown the pipeline proves | TypeScript · Kubernetes · Helm · kind · Docker · Allure | `▓▓▓▓▓▓▓▓▓▓` 100% · ✅ **complete — reference build** |
| **[Playwright E-Commerce Framework](https://github.com/AKogut/playwright-ecommerce-framework)** | Layered E2E framework built for a team to extend — POM, fixtures, selectors, tagged critical / smoke / regression suites, accessibility checks with axe, Chromium · Firefox · WebKit CI matrix, Flakemetry reporter, Sentra triage, live test-health dashboard | TypeScript · Playwright · GitHub Actions · Allure | `▓▓▓▓▓▓▓▓▓▓` 100% · ✅ **complete — maintained** |
| **[Restful Booker API Testing](https://github.com/AKogut/restful-booker-api-testing)** | Production-grade API automation for a Spring Boot microservices platform — nine test layers: Zod contracts incl. cross-service, Pact consumer contracts, property-based, OWASP-oriented security (ZAP), k6 performance budgets — plus mutation testing and 15 documented platform bugs | TypeScript · Vitest · Axios · Zod · Pact · Stryker · k6 · Docker | `▓▓▓▓▓▓▓▓▓▓` 100% · ✅ **complete** |
| **[Mobile Task Manager Automation](https://github.com/AKogut/mobile-task-manager-automation)** | One React Native app tested **three ways** — Appium + WebdriverIO (70 cases), XCUITest (63), Espresso (60) — traced to one test-case catalogue, one nightly CI pipeline with a combined live report, flaky retries tracked in Flakemetry | TypeScript · Appium · XCUITest · Espresso · WebdriverIO | `▓▓▓▓▓▓▓▓▓▓` 100% · ✅ **complete** |

<div align="center"><sub>Progress = closed issues across each project's planned milestones · 🔒 private repository<br/>📊 Live test reports: <a href="https://akogut.github.io/playwright-ecommerce-framework/">E2E</a> · <a href="https://akogut.github.io/restful-booker-api-testing/">API</a> · <a href="https://akogut.github.io/mobile-task-manager-automation/">Mobile</a> · 📚 Docs: <a href="https://akogut.github.io/flakemetry/">Flakemetry</a> · <a href="https://akogut.github.io/ai-flaky-test-triage/">Sentra</a></sub></div>

## 🤖 Two agents, one method

Both are built on Claude Code on one rule: **policy in code, judgement in the model.** Tested scripts decide everything that needs no judgement; the model judges only what code can't. Both read text written by strangers — release notes, CI logs, issues — so both treat it as an attack: least-privilege allowlists, a GitHub App identity that can't bypass a ruleset, and a stop switch that fails closed.

**[kogut](https://github.com/AKogut/ai-agentic-workflow)** · public · <!-- version:AKogut/ai-agentic-workflow -->v1.3.0<!-- /version --> — the maintainer of the seven public repos above, its own included, and their 71 CI workflows. It reviews Dependabot PRs against the code actually in use, diagnoses red workflows, audits repo hygiene, opens fix PRs as `kogut-agent[bot]` and reports per repo to Discord. The merge gate is Bash and jq under 1,000+ policy checks: the model can hold a PR back, never merge past a blocker, and I merge every fix. From 30 October to 21 December 2026 it merged 110 Dependabot PRs and opened 122 PRs of its own, 121 of them merged. On its first run it caught dependency PRs with breaking changes behind green CI, and a nightly E2E workflow GitHub had silently switched off.

**steward** · private · in progress — the engineering agent for my products: nine private repositories, from Swift and Kotlin to FastAPI and React Native. A bot writes the code in its own worktree; a separate reviewer session reads the pull request from GitHub, the way a teammate would; a gate in code decides what may merge. Auth, payments and migrations wait for me by default; CI, secrets and tax rules always do. Its first four pull requests are merged, two of them with no person involved. No model holds a token that can write — an instruction hidden in an issue can waste a run, but it can't push, merge or post.

<a href="https://github.com/AKogut/ai-agentic-workflow"><img src="https://img.shields.io/badge/Architecture_%26_threat_model-ai--agentic--workflow-D97757?style=for-the-badge&logo=github&logoColor=white" alt="kogut on GitHub: architecture and threat model" /></a>

## 🛠️ Toolbox

**Automation**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/Playwright-2EAD33?style=flat-square&logo=playwright&logoColor=white" alt="Playwright" />
<img src="https://img.shields.io/badge/WebdriverIO-EA5906?style=flat-square&logo=webdriverio&logoColor=white" alt="WebdriverIO" />
<img src="https://img.shields.io/badge/Appium-663399?style=flat-square&logo=appium&logoColor=white" alt="Appium" />
<img src="https://img.shields.io/badge/Selenium-43B02A?style=flat-square&logo=selenium&logoColor=white" alt="Selenium" />
<img src="https://img.shields.io/badge/Cucumber-23D96C?style=flat-square&logo=cucumber&logoColor=black" alt="Cucumber" />

**Languages & runtime**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript" />
<img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black" alt="JavaScript" />
<img src="https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white" alt="Node.js" />
<img src="https://img.shields.io/badge/SQL-0d1117?style=flat-square" alt="SQL" />

**Mobile**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/XCUITest-147EFB?style=flat-square&logo=apple&logoColor=white" alt="XCUITest" />
<img src="https://img.shields.io/badge/UiAutomator2-3DDC84?style=flat-square&logo=android&logoColor=white" alt="UiAutomator2" />
<img src="https://img.shields.io/badge/Espresso-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Espresso" />
<img src="https://img.shields.io/badge/BrowserStack-FF6600?style=flat-square&logo=browserstack&logoColor=white" alt="BrowserStack" />
<img src="https://img.shields.io/badge/Device_Farm-0d1117?style=flat-square" alt="Mobile Device Farm" />
<img src="https://img.shields.io/badge/BLE_on_real_devices-0082FC?style=flat-square&logo=bluetooth&logoColor=white" alt="Bluetooth Low Energy testing on physical devices" />

**API & contracts**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/REST-0d1117?style=flat-square" alt="REST" />
<img src="https://img.shields.io/badge/Postman-FF6C37?style=flat-square&logo=postman&logoColor=white" alt="Postman" />
<img src="https://img.shields.io/badge/Axios-5A29E4?style=flat-square&logo=axios&logoColor=white" alt="Axios" />
<img src="https://img.shields.io/badge/Zod-3E67B1?style=flat-square&logo=zod&logoColor=white" alt="Zod" />
<img src="https://img.shields.io/badge/Vitest-6E9F18?style=flat-square&logo=vitest&logoColor=white" alt="Vitest" />
<img src="https://img.shields.io/badge/Pact-0d1117?style=flat-square" alt="Pact" />
<img src="https://img.shields.io/badge/k6-7D64FF?style=flat-square&logo=k6&logoColor=white" alt="k6" />
<img src="https://img.shields.io/badge/SoapUI-0d1117?style=flat-square" alt="SoapUI" />

**CI/CD & infrastructure**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white" alt="GitHub Actions" />
<img src="https://img.shields.io/badge/GitLab_CI-FC6D26?style=flat-square&logo=gitlab&logoColor=white" alt="GitLab CI" />
<img src="https://img.shields.io/badge/Jenkins-D24939?style=flat-square&logo=jenkins&logoColor=white" alt="Jenkins" />
<img src="https://img.shields.io/badge/Azure_DevOps-0078D7?style=flat-square" alt="Azure DevOps" />
<img src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white" alt="Docker" />
<img src="https://img.shields.io/badge/Kubernetes-326CE5?style=flat-square&logo=kubernetes&logoColor=white" alt="Kubernetes" />
<img src="https://img.shields.io/badge/Helm-0F1689?style=flat-square&logo=helm&logoColor=white" alt="Helm" />
<img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL" />
<img src="https://img.shields.io/badge/AWS-232F3E?style=flat-square&logo=amazonwebservices&logoColor=white" alt="AWS" />

**Observability & reporting**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/OpenTelemetry-000000?style=flat-square&logo=opentelemetry&logoColor=white" alt="OpenTelemetry" />
<img src="https://img.shields.io/badge/Datadog-632CA6?style=flat-square&logo=datadog&logoColor=white" alt="Datadog" />
<img src="https://img.shields.io/badge/Allure_Report-16C7B9?style=flat-square" alt="Allure Report" />

**AI-assisted engineering**&nbsp;&nbsp;
<img src="https://img.shields.io/badge/Claude_Code-D97757?style=flat-square&logo=claude&logoColor=white" alt="Claude Code" />
<img src="https://img.shields.io/badge/Claude-D97757?style=flat-square&logo=claude&logoColor=white" alt="Claude" />
<img src="https://img.shields.io/badge/GitHub_Copilot-000000?style=flat-square&logo=githubcopilot&logoColor=white" alt="GitHub Copilot" />
<img src="https://img.shields.io/badge/Cursor-0d1117?style=flat-square" alt="Cursor" />
<img src="https://img.shields.io/badge/Devin-0d1117?style=flat-square" alt="Devin" />

## 📫 Reach me

**LinkedIn** — [linkedin.com/in/andrii-kohut](https://www.linkedin.com/in/andrii-kohut/) · **Email** — [a.kogut01@gmail.com](mailto:a.kogut01@gmail.com)

Always up for a conversation about test architecture, flaky tests, mobile automation, or bringing AI into quality engineering.

<div align="center">
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F2027,50:203A43,100:2C5364&height=110&section=footer" width="100%" alt="" />
</div>
