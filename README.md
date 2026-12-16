<!-- markdownlint-configure-file {"MD033": {"allowed_elements": ["img"]}} -->
<!-- GitHub-safe HTML is limited to width-controlled navigation card images. -->

# Power Platform VS Code Wizard

![Power Platform VS Code Wizard — AI-assisted Power Platform development. Discover deliberately, preserve work, plan together, and build within explicit authority. Community project, not an official Microsoft product.](docs/assets/wizard-hero.svg)

A reusable, source-controlled authoring wizard for **model-driven Power Apps,
Dynamics 365 extensions and native Dataverse reporting**. Copilot helps turn
business outcomes and existing application evidence into a reviewed plan.
Dataverse is the application's data platform; a solution groups its components.
PAC CLI is the Power Platform command-line tool.

> [!IMPORTANT]
> **Reviewed source, not a released installer.** Starter PR #23 and optional
> Automation PR #31 are merged; both main validation runs passed. Separate-checkout
> greenfield/retrofit discovery, external backup/recovery and unchanged-app
> preservation passed 34 source-evaluation assertions. This is **not** native
> Copilot or end-to-end app acceptance. No stable releases; official consumer
> **Apply remains disabled**. [Evidence and boundaries](docs/release-consolidation.md#canonical-consumer-readiness-consolidation).

## Start here

[<img src="docs/assets/wizard-new-application.svg" width="250" alt="New application: business outcome, discovery, design and plan.">](docs/coworker-quickstart.md#choose-new-development-or-existing-app-repair)
[<img src="docs/assets/wizard-resume-application.svg" width="250" alt="Resume application: preserve existing work and plan from a separate source checkout.">](docs/coworker-quickstart.md#resume-an-existing-demo-now-source-evaluation)
[<img src="docs/assets/wizard-modernize-installation.svg" width="250" alt="Modernize earlier installation: reviewed instruction-only migration or separate source evaluation; not an executable upgrade.">](docs/wizard-updates.md#local-instruction-inheritance-and-migration)

Use the [consumer quick start](docs/coworker-quickstart.md) for all three paths.
First time in VS Code? [START HERE](START%20HERE.md) explains the tools and workspace.
Source planning requires **Git, PowerShell 7 and Python 3.10+**.
Optional Automation uses a separate private **Python 3.11+** environment.
Neither WSL nor Automation is required for the local planning path.

## Capability map

![Eleven disciplines with evidence categories: requirements, architecture and backup have proven local planning paths; data model, apps, source control, security and validation have source workflows with live gates; Automation and AI agents are optional; lessons need review.](docs/assets/wizard-capability-map.svg)

**Planning** is locally proven, **source** is not live acceptance, **optional**
means separately selected and gated, and **review** never means automatic adoption.
See the [capability and installation reference](docs/intelligent-wizard-getting-started.md)
and the preserved [enhancement registry](#enhancement-registry) for exact scope.

## Architecture and trust boundaries

Solid arrows describe the source/planning workflow; dashed arrows are optional
or require separate authority. This is a technical map, not a claim that every
integration is installed or every target has been validated.

```mermaid
flowchart TD
    accTitle: Planning architecture and authorization boundaries
    accDescr: Developer-directed Copilot uses reviewed Starter source and managed skills to plan changes while preserving application repositories. Automation and external skills are optional. Source validation is verified; Power Platform work and native acceptance require separate authority and evidence. Consumer release acceptance remains future work.
    Dev["Developer<br/>Direction + decisions + authority"]
    Copilot["Copilot in VS Code<br/>Assistance; native session blocked"]
    Starter["Starter: reviewed source<br/>Separate-checkout planning verified"]
    Internal["Managed internal skills<br/>Repository-owned instructions"]
    External["Managed external skills<br/>Optional, pinned and reviewed"]
    Auto["OPTIONAL Automation peer<br/>SDK planning proven<br/>Private Python 3.11+"]
    App["Application repositories<br/>Preserve code, Git state<br/>and custom instructions"]
    Plan["Scenario planning artifacts<br/>specs/slug/: spec.md,<br/>plan.md, tasks.md + decisions"]
    Checks["Validation<br/>Source assertions + hosted CI<br/>Verified, not live acceptance"]
    Gate{"Approved plan +<br/>scoped authority +<br/>applicable gates?"}
    PP["Power Platform environments<br/>Separately authorized live work"]
    Acceptance["Native / live acceptance<br/>Separate evidence required"]
    Future["Future consumer release<br/>Installer, trust, licensing,<br/>real upgrades / rollback"]
    Dev --> Copilot
    Copilot --> Starter
    Internal --> Starter
    External -.-> Copilot
    Starter -.-> Auto
    App --> Starter
    Starter --> Plan
    Plan --> Checks
    Checks --> Gate
    Dev --> Gate
    Gate -.-> PP
    PP -.-> Acceptance
    Checks -.-> Future
    classDef proven fill:#e8f0fb,stroke:#174f91,color:#10243d
    classDef gated fill:#fff,stroke:#52677f,color:#10243d,stroke-dasharray:5 4
    class Starter,Plan,Checks proven
    class Copilot,External,Auto,Gate,PP,Acceptance,Future gated
```

Internal and external skill management does **not** mean all skills are
downloaded or enabled. Optional Automation is a separate repository/runtime;
its validation does not certify consumer installation.

On a small screen, open an SVG image at full size to read its editable labels;
the surrounding text and image descriptions carry the same workflow boundaries.

## Lifecycle: discover to improve

![Discover → Design → Plan → Build → Validate → Improve, looping back to discovery with evidence. Build requires an approved plan and scoped authority.](docs/assets/wizard-lifecycle.svg)

Choose the delivery goal and timeframe before the toolchain; verification is
proportional, not optional. Create aligned `spec.md`, `plan.md` and `tasks.md`
under `specs/<scenario-slug>/` **before any build**. Approve semantic field
decisions and applicable report definitions separately. Follow
[onboarding](docs/onboarding.md) for authoritative bootstrap order,
[delivery pacing](docs/delivery-pacing-and-tooling.md) for tooling choices, and
the [change impact gate](docs/scenario-change-impact-gate.md) for existing scenarios.

For **minor maintenance**, retain accepted planning and use focused checks
without regenerating the full matrix. Scenario deltas reconcile affected
contracts and dependent surfaces; preserve native field/security proof before
live binding. The [Scenario Change Impact Gate](docs/scenario-change-impact-gate.md)
is planning guidance, not an automatic impact compiler or a new build stage.

### Developer and Copilot responsibilities

![Developer owns direction, requirements, decisions, execution authority and acceptance. Copilot assists discovery, supported setup, verified backups, recommendations, planning, authorized implementation and testing. Assistance never grants authority.](docs/assets/wizard-responsibilities.svg)

The [authorization and execution policy](docs/policies/authorization-and-execution.md)
governs scoped permissions and safety gates. An onboarding prompt does not
authorize deployment, runtime replacement or changes to protected functionality.

## Bring an existing application safely

![Existing-app onboarding: open app → Copilot → verified external backups and recovery → validated separate source → prerequisites → local discovery → clarifying questions → prioritized plan → developer authorization → development. Preserve app bytes, Git state, instructions and unknown ownership. Last steps are gated, not executed by the prompt.](docs/assets/wizard-existing-app-path.svg)

Use the [copy-ready existing-app prompt](docs/coworker-quickstart.md#copy-ready-copilot-prompt)
and its preservation checklist. Open the **application** in VS Code; point
Copilot at the **separate pinned source checkout**. Verify an external backup and
recovery into a new directory. Plan only remaining work, preserving existing
requirements and native identities. Local files are not proof of deployed state.
Never disable workspace trust or automatically trust a parent folder.

## Actual validation, not a simulated product screenshot

[![Genuine public GitHub Actions validation page for Starter main run 48810325611 at d0b20f5. This is CI evidence, not native Copilot chat or application acceptance.](docs/assets/wizard-validation-actions.png)](https://github.com/bradlaw76/power-platform-vscode-starter/actions/runs/48810325611)

**Provenance:** browser capture of the public
[Starter main run 48810325611](https://github.com/bradlaw76/power-platform-vscode-starter/actions/runs/48810325611),
2026-12-11, source `d0b20f5f18aa36e6005f45022fd4dea4d5ddd8d1`.
Native Windows and Ubuntu validation passed. Optional
[Automation main run 48810312408](https://github.com/bradlaw76/Power-Platform-vs-code-starter-automation-pipeline/actions/runs/48810312408)
also passed browser/verify checks.

**Native screenshot limitation:** fresh first-party VS Code Copilot acceptance
was blocked by Restricted Mode. No genuine native chat/application screenshot is
claimed or fabricated; terminal and SDK peer planning are different evidence.

## Scenario concepts

![Generic scenario concepts: case management, customer service, contact center, citizen services, requests, assets and inspections, process automation. These illustrations are not screenshots, shipped templates or certified end-to-end apps.](docs/assets/wizard-scenario-concepts.svg)

These are **ideas for discovery**, not a delivered app catalog. Each scenario
needs its own requirements, licenses, data, design, authority and acceptance.

## Documentation navigation

| Need | Canonical starting point |
| --- | --- |
| New app, existing app or earlier installation | [Consumer quick start](docs/coworker-quickstart.md) |
| First-time setup and bootstrap sequence | [START HERE](START%20HERE.md) · [Onboarding](docs/onboarding.md) |
| Model-driven planning | `/power-platform-wizard-init` · [Wizard contract](docs/wizard-contract-v1.md) |
| Existing-app native reports | `/dataverse-report-wizard` · [Report Wizard guide](docs/dataverse-report-wizard.md) |
| Source identity, migration and release limits | [Updates](docs/wizard-updates.md) · [Release readiness](docs/wizard-release-readiness.md) |
| Field types and report definitions | [Semantic fields](docs/semantic-field-type-standard.md) · [HTML reports runbook](docs/live-report-web-resources-runbook.md) |
| Multi-step authorized work | [Queue and web-resource-first guide](docs/QUEUED_AUTONOMOUS_DELIVERY.md) — guidance, not an installed background executor |
| Evidence and build records | [Release consolidation](docs/release-consolidation.md) · [Build log](docs/build-log.md) |
| Advanced reference and required maintenance surfaces | [Enhancement registry](#enhancement-registry) · [Detailed contents](#table-of-contents) |

## Current limitations

- **No stable releases or official executable installer.** Real consumer
  upgrades/rollback, publisher/trust/licensing and native filesystem release
  acceptance remain incomplete. Official Apply stays disabled.
- **Modernization is bounded:** reviewed instruction-only migration or separate
  source evaluation; not a runtime upgrade, automatic merge or adoption.
- **Source/CI proof is not native/live proof.** Actual SDK peer planning was
  demonstrated, but fresh first-party Copilot remains blocked as described above.
- **No implicit live permission:** authentication, target identity, semantic,
  membership, publishing and acceptance gates still apply. FAST-dependent Apply
  remains disabled; optional integrations require separate selection and authority.

## Contribution and support

![Evolution: application lessons → candidates → review and tests → canonical integration → future adoption. Every transition is selective; no automatic app rewrite or runtime update.](docs/assets/wizard-evolution.svg)

Keep application-specific changes in the app repository. Propose reusable lessons
with scoped evidence and tests; canonical integration and later adoption are
separate decisions. Preserve the registry and maintenance checklist below.
For help, use [troubleshooting](#troubleshooting) or
[repository issues](https://github.com/bradlaw76/power-platform-vscode-starter/issues);
include exact source/version, host and redacted reproduction details, never credentials.

---

## Detailed operating reference, history and enhancement registry

The visual guide above is the primary entry point. The detailed guidance and
governance records below remain available; use the current consumer status and
authoritative onboarding sequence when interpreting historical candidate notes.

## Supported workloads

| Workload | Entry point | Use when |
| --- | --- | --- |
| Model-driven app development | `/power-platform-wizard-init` | Plan a new model-driven Power App or Dynamics 365 extension, or retrofit existing work. |
| Existing-app native reporting | `/dataverse-report-wizard` | Add native Dataverse charts, dashboards and FetchXML previews to an existing app. |
| Direct reporting runtime | `pwsh .\scripts\bootstrap\08-report-wizard.ps1` | Use the same reporting workflow directly from PowerShell. |

The [Report Wizard guide](docs/dataverse-report-wizard.md) covers simulation,
metadata discovery and separately approved deployment. The reporting workload
reuses Starter authentication, Dataverse runtime, solutions, publishing and CI.

### Enhancement registry

| Enhancement | Contract and runtime scope |
| --- | --- |
| Accepted-outcome reliability | [Existing handoff](docs/framework-handoff.md#accepted-outcome-reliability); `requirements-coverage.json` links original confirmed excerpts/hash, implementation tasks and proportional functional criteria. `12-check-wizard-capabilities.ps1` consolidates source/installed API checks, including conditional Windows owned-Job availability, without credentials or installation; validator source alone is not native build readiness. `ReconcileOnly` bypasses historical handoff caches and forwards explicit existing `TaskIds` without releasing protected holds. No extra discovery question, stage or approval workflow. |
| Delivery context | [Delivery pacing](docs/delivery-pacing-and-tooling.md); shared intake records goal/timeframe, with guided execution and optional WSL/automation |
| H011 dedicated demo delivery | [Demo delivery skill and gaps](docs/demo-delivery.md); `/power-platform-demo-delivery`, automatic presentation/connected-demo guidance, complete journey and fidelity, synthetic hero records, native evidence, rehearsal/recovery/reset and optional presenter handoff. [R2 behavioral review in PR #28](https://github.com/bradlaw76/power-platform-vscode-starter/pull/28) distinguishes response evidence from native readiness. Existing demos retain approved planning; no new mode, profile, executor or publication authority. |
| Proportional scenario impact | [Impact gate](docs/scenario-change-impact-gate.md); affected-scope planning guidance, not a new build stage or impact compiler |
| Authorization and execution | [Canonical policy](docs/policies/authorization-and-execution.md); standing scoped nonproduction authority, accepted-requirements reuse, proportional checks, recoverable administration/repair documentation, evidence-based writer recovery and native browser/principal/publication/record/form safety; byte-identical policy copies through the Claude installer. [Temporary registration proposal](docs/audits/development-execution-simplification-registration-proposal.md), no H allocation or new executor |
| Development-first instruction refactoring | Existing canonical policy, concise referencing entry points and generated tasks; routine corrections implement/validate before affected-note reconciliation. [Migration](docs/skill-distribution.md#versioning-and-updates) preserves verified framework pins and custom text; no updater, merge, tenant or protected-functionality authority |
| Starter H008 handoff | [Installed framework handoff](docs/framework-handoff.md); complete accepted table/relationship decisions, UTF-8 CLI transport, explicit delivery resume, canonical tasks/journals, read-only task/lease/dependency status, unchanged conflict-hold replay and opt-in synchronization. Expired retained owners are explicitly flagged for reconciliation without becoming eligible; no scheduler or implicit live deployment |
| Q29 Playwright diagnostics | Same [framework handoff](docs/framework-handoff.md#playwright-diagnostics-q29), optional `browser` action with selected `BrowserConfigPath`; installed Automation browser capability, fresh read-only observations, separate synthetic/live evidence and existing scoped repair executor; no automatic sign-in, installation or deployment grant |
| Q30 targeted delivery | Same [handoff](docs/framework-handoff.md#targeted-delivery-q30), optional `deploy` action with exact `AuthorizationPath`/`TenantId`; existing nonproduction delivery profile, conditional repair, published readback, rendered form/binding diagnostics and guarded source reconciliation; no cached success, broad publication or production grant |
| Q31 adaptive discovery | Same [handoff](docs/framework-handoff.md#adaptive-discovery-q31): `discover`/`deliver`/`feedback`, build/enhance/repair entry paths, configurable fidelity, material questions and existing canonical slice execution; read-only discovery/accepted feedback can precede planning, while bootstrap, semantic, deployment and security gates remain |
| Q32 agent behavioral testing | Same [handoff](docs/framework-handoff.md#agent-behavioral-testing-q32), `agent-test` with external versioned instructions/scenarios; supported Direct Line or normalized verifier observations, behavioral assertions, regression comparison and one approved local-fictional correction; live conversations require exact effects scope, no actual agent editing/publication |
| Q33 native quality, replay and Git inspection | Same [handoff](docs/framework-handoff.md#native-quality-replay-and-git-inspection-q33): scoped responsive/accessibility/context checks in existing Playwright, accepted-record read-only presentation with no repeated transactions, exact synthetic-only reset authority and offline selected-PR/writer analysis preserving unique changes/recovery refs; no automatic merge/close |
| Q34 candidate acceptance | Existing optional handoff boundaries, inherited policies and Automation end-to-end synthetic/portable-wheel compatibility checked; browser-triggered Q30 verification closes the prior diagnostic context before repair and opens a fresh retest. No new stage, authentication authority, native Windows supervisor or released-version claim. |
| Q37 operational readiness | [Concise getting started](docs/intelligent-wizard-getting-started.md); existing identity/update/migration/rollback mechanisms and optional POSIX workers. Explicit hosted PR discovery uses Automation CLI only; Starter's manifest inspection stays offline. Candidate source is not an official release, and actual native acceptance remains blocked. |
| Explicit delivery verification | [Release operating modes](docs/release-consolidation.md); `90-run-build.ps1` keeps `Legacy` by default, with explicit `Demo`/`Acceptance` and independent rerun/export opt-ins; required membership/security gates remain |
| Optional workload and source notes | [Wizard contract](docs/wizard-contract-v1.md); explicit new-Dynamics intent and schema-validated review notes, without extra mandatory discovery prompts or source fetching |
| Explicit scenario slug guard | [Hardening runbook](docs/wizard-hardening-runbook.md); explicit context slugs require lowercase letters/numbers and single hyphens; legacy default selection is unchanged |
| H009 version/update manager | [Version and safe updates](docs/wizard-updates.md); offline startup identity with PowerShell-relative runtime paths, Windows checkout-aware Git status, shared explicit choices, stable-only discovery, exact ownership-aware preview and guarded fixture recovery; [candidate distribution and release trust](docs/wizard-release-readiness.md); official Apply remains blocked without publisher policy |
| H008/Q13 candidate archive integrity | The existing [H009 inventory generator](docs/wizard-release-readiness.md#reproducible-candidate-archives) builds deterministic exact-owned Git-blob ZIPs and verifies canonical archive bytes without extraction. Rejects altered/extra/link entries and output collisions; candidate artifacts are not authenticated releases, complete consumer installations or updater authority. |
| Existing-demo source evaluation | [Coworker quickstart](docs/coworker-quickstart.md#resume-an-existing-demo-now-source-evaluation): use a separate full source checkout for local discovery/retrofit planning while preserving the application, unknown/customized framework files and instructions. Existing intake writes a new scenario in the runtime; no consumer installation, optional Automation, official updater activation or live authority. Independent checkout, external backup/recovery, greenfield/retrofit and dependency-failure acceptance lives in `test-source-evaluation.ps1`. |
| Development-first instruction inheritance/migration | [Shared local instruction lifecycle](docs/wizard-updates.md#local-instruction-inheritance-and-migration); new terminal/chat projects inherit actual policy and assets; existing H009 transactions preview, preserve customizations, back up and recover instruction-only changes without upgrading runtime or bypassing official release gates |
| H010 reporting consent | [Discovery contract](docs/wizard-contract-v1.md#reporting-consent-h010); native/HTML/both/none in the existing consolidated confirmation, explicit provenance, unconfirmed/not-applicable states, current-consent checks before resume, independent native/HTML stage selection and separate mapping approval; no legacy artifact migration |
| Q13-R7 native source integration | Existing stages 30/65/90 reuse semantic and requirements-backed HTML gates from exact prior source `378ebd0a90c609207b767a9bac81ab72f4c98f35`; preflight checks actual source hooks and explicit runtime asset closure. Offline real-path regressions are not native acceptance. FAST-dependent Apply stays blocked; no release/publisher identity or automatic installation is granted. |
| Q13-R9B Choice creation/readback | Stage 30 accepts approved base labels before optional presentation, using the existing semantic validator; final Metadata still requires decorated labels, numeric identities, types and vocabulary. The offline lifecycle fixture injects approved stage-35 output because stage 35 is not shipped in this candidate. Exact Automation 0.2.2rc2 compatibility joins 0.2.1/0.2.2rc1 without loosening API/origin/version checks. |
| Retrofit entry correction | Existing `-Retrofit` selects Advanced Builder when mode is omitted; explicitly combining Demo Builder and retrofit fails before writes. Existing solution/publisher and current-state intake are preserved; normal greenfield defaults and explicit acceptance selection are unchanged. See the [consumer quick start](docs/coworker-quickstart.md). |

For changes to these enhancements, keep the profile, prompt, both shipped skill families, authoritative guides, generated planning surfaces and applicable CI tests aligned. Preserve required approvals and verification; do not add an intake question, runtime stage or absent integration feature by implication.

For demo-delivery changes, keep the paired portable references, goal routing,
installer, instruction-migration allowlist, ownership catalog and fictional
regressions aligned. Preserve pilot/production exclusion, accepted live fidelity
and distinct implementation/deployment/native/rehearsal evidence. Refresh the
exact-source candidate inventory after committed shipped-byte changes; do not
equate instruction tests with an actual rehearsed demonstration.

For coverage/preflight changes, also align the one coverage schema, task/criterion
links, installed runtime API/version/origin probe, packaging ownership policy and
existing handoff/build log. Refresh candidate inventory only against the eventual
exact committed source; do not publish a dirty-tree inventory as a release.
For candidate archive changes, keep the existing distribution generator/tests,
ownership exclusions, release-readiness contract and consumer distribution/
quickstart boundaries aligned. Preserve exact-source generation, canonical
verification, output no-overwrite and disabled consumer Apply. Do not equate
archive construction with executable installation, native or agent acceptance.
For source-evaluation changes, keep the quickstart, both skills, shared prompt,
onboarding and separate-checkout acceptance aligned. Preserve application bytes,
Git state and unknown ownership; distinguish runtime and app source-control facts.
Keep official installation/trust gates independent and closed; native Copilot
acceptance requires an actual consumer session, not terminal fixtures alone.
For worker handoff corrections, preserve fresh source/verifier reconciliation,
explicit task-ID forwarding and canonical holds in both entrypoints and tests.
For Choice readback changes, keep creation and existing-column validation aligned;
test base creation, approved presentation and strict final Metadata together,
including wrong numeric values, types and vocabulary. Do not infer optional
stage execution or native acceptance from injected offline presentation.

Native field decisions remain explicitly approved `field-type-decisions.json`
under the semantic standard; report-definition approval remains independent of
architecture/coverage confirmation.

For authorization/execution changes specifically, update the canonical policy,
Copilot instructions, prompt, both wizard/report skill families, consumer
distribution guidance, existing task templates, scenario-impact/queue guides,
engineering requirements and existing review handoff together. Run
`AuthorizationExecution.Tests.ps1` (including installer byte equality),
`SkillParity.Tests.ps1` and affected template/contract checks. Keep registration
proposals separate for STARTER and AUTO allocator review; preserve historical
H008/H009/H010 and central standards. Do not infer native acceptance from these
instruction/distribution regressions.

Q09–Q12 native safety guidance extends that same policy with actual browser
principal proof, publication blast-radius/draft preservation, unexpected record
change evidence, restriction classification without bypass, app/user form
eligibility and independent browser-session recovery. Keep these six obligations
aligned in distributed instructions, skills, task templates and parity tests.
Runtime implementations belong to Automation, not Starter; no native pilot or
installed browser driver is claimed.

The [release consolidation guide](docs/release-consolidation.md) distinguishes
installed functionality from unmerged candidate capabilities, explains native
Windows/WSL recovery, and records the dependency-aware PR integration sequence.
Its [release-candidate notes](docs/release-consolidation.md#release-candidate-notes---2026-11-23)
cover verified features, adoption/migration limits and outstanding owner gates.
The [additive audit proposal](docs/audits/h008-release-consolidation-proposal.md)
locates historical handoffs without selecting or rewriting their divergent
branch records.

Q11's fresh native/WSL acceptance preserved source and human documents, but did
not deploy Dataverse or complete every canonical task. Publisher metadata is not
modeled by the memory adapter; independent native/framework namespaces must be
reconciled before a custom build. Read the [final acceptance boundaries and
next backlog](docs/release-consolidation.md#q7-q12-finalization-and-next-backlog).
H009 now provides offline version/status and opt-in update planning, not automatic
updates or an official release. Profile 1.6, contract 1.10.0 and installed
automation package 0.2.1 (or explicitly tested 0.2.2rc1/0.2.2rc2 with required APIs)
remain separate versions. Try
`pwsh .\scripts\bootstrap\05-start-wizard.ps1 -VersionOnly` or the agent-shared
`pwsh .\scripts\bootstrap\04-check-wizard-update.ps1 -Action Status`.

Historically, at the Q18 handoff, H009 was an **unmerged source candidate in
[implementation PR #16](https://github.com/bradlaw76/power-platform-vscode-starter/pull/16)**,
not an official release. That source is now integrated in the recorded main
baseline; official release trust and automatic runtime installation remain
unavailable. Current status supersedes historical integration language in the
[canonical consolidation handoff](docs/release-consolidation.md#canonical-consumer-readiness-consolidation).
[Design PR #15](https://github.com/bradlaw76/power-platform-vscode-starter/pull/15)
remains separate pending owner disposition. See the
[verified host matrix](docs/wizard-updates.md#supported-host-and-verification-matrix),
[installation boundaries](docs/skill-distribution.md#reviewed-candidate-installation)
and [final review/next actions](docs/wizard-release-readiness.md#q18-final-review-and-handoff).
An unreleased clone shows `release unknown - development checkout`.

### What happens when you use this starter

1. You create a local **authoring workspace**: a full clone of this reusable
   wizard.
2. The wizard checks prerequisites, confirms the workload, asks discovery
   questions, and prepares planning artifacts before it runs any build steps.
3. It can then guide or run the model-driven build sequence for the specific
   application, extension, or reporting work you chose.

The wizard keeps generic capabilities, templates, and workflow instructions
separate from each build's generated artifacts. Follow the guided workflow;
it determines where its planning and build artifacts belong.

If Git, VS Code, and Copilot Chat are already available, clone this canonical
repository:

```powershell
git clone https://github.com/bradlaw76/power-platform-vscode-starter.git
cd power-platform-vscode-starter
code .
```

When the folder opens in VS Code, open Copilot Chat and choose the entry point
for your workload. For model-driven app development, enter:

```text
/power-platform-wizard-init
```

If the slash command is not shown, enter this instead:

```text
Start the Power Platform wizard in this repository.
```

For reporting in an existing model-driven app, enter:

```text
/dataverse-report-wizard
```

See the [complete Dataverse Report Wizard guide](docs/dataverse-report-wizard.md)
before live deployment. The report wizard defaults to safe simulation and
requires separate approval before using its deployment mode.

If `git` or `code` is not recognized, use the [first-time machine setup](#1-install-required-tools) below. You can also use GitHub's **Code > Download ZIP**, extract the folder, and open it with **File > Open Folder** in VS Code.

You do not need to work out the setup order first. Before the discovery wizard asks about your app, Copilot will:

1. Confirm that it is working in the repository you intended.
2. Inspect the repository and working tree without modifying tracked project files.
3. Run the non-destructive prerequisite check for VS Code, PowerShell 7, Azure CLI, Power Platform CLI (PAC CLI), and Git.
4. Explain any missing setup and help resolve it.
5. Ask whether this is a new build or retrofit of existing work, then whether to continue in chat or the terminal.

This initial setup writes local progress telemetry under `.wizard-metrics/` unless `WIZARD_METRICS_OPTOUT=1`. It does **not** sign in to Power Platform, create or change Dataverse resources, run build scripts, commit, or push. After setup passes, the wizard starts discovery and prepares the required Spec Kit planning files: `spec.md`, `plan.md`, and `tasks.md`.

---

## Table of Contents

- [Supported workloads](#supported-workloads)
- [Start here](#start-here)
- [What this repo is for](#what-this-repo-is-for)
- [Who this is for](#who-this-is-for)
- [Key concepts](#key-concepts)
- [How it works](#how-it-works)
- [Visual walkthrough](docs/wizard-walkthrough.html)
- [Getting started](#getting-started)
- [Install Spec Kit tooling](#install-spec-kit-tooling)
- [Build sequence](#build-sequence)
- [End-of-Build Analysis](#end-of-build-analysis)
- [Using VS Code chat and Claude Code](#using-vs-code-chat-and-claude-code)
- [Solution lifecycle](#solution-lifecycle)
- [Git workflow](#git-workflow)
- [Script reference](#script-reference)
- [Repo contents](#repo-contents)
- [Troubleshooting](#troubleshooting)
- [Related documents](#related-documents)

---

## What this repo is for

Use this starter when you want to:

- Build standalone model-driven Power Apps or extend Dynamics 365 from VS Code
- Add native Dataverse charts and dashboards to an existing model-driven app
- Replace manual portal clicks with repeatable, source-controlled scripts
- Plan work with Spec Kit artifacts before writing any metadata
- Package and promote results as a Power Platform solution across environments
- Reuse one project-neutral authoring tool across many separate demonstrations
  or applications

**Core outcome:** Select the appropriate workload and move from requirements to
reviewable Dataverse artifacts that use the same solution, application,
publishing, schema-validation, and CI foundations.

---

## Who this is for

| You are... | This repo gives you... |
| --- | --- |
| A first-time model-driven app builder new to VS Code | A step-by-step wizard with no assumed knowledge |
| A maker adding reports to an existing model-driven app | A focused wizard for safe preview and approved native report deployment |
| A team that wants scripted, repeatable builds | Idempotent bootstrap scripts for every build phase |
| A repo needing a consistent onboarding contract | A single `docs/onboarding.md` any new person can follow in under an hour |

No prior experience needed with VS Code terminals, Git branches, PAC CLI, or Dataverse solution management. This documentation explains each term on first use.

---

## Key concepts

| Term | Meaning |
| --- | --- |
| **PAC CLI** | The Power Platform command-line tool (`pac`) for solution operations and environment auth |
| **Dataverse** | The data platform behind model-driven apps: tables, columns, relationships, forms, views |
| **Solution** | The deployable package containing your app components |
| **Unpack / Pack** | Convert a solution zip to editable source files (unpack), then rebuild the zip (pack) |
| **Spec Kit** | A planning method requiring `spec.md`, `plan.md`, and `tasks.md` before any implementation |
| **Claude Code skill** | A reusable workflow guide made available to Claude Code for AI-assisted builds |

---

## How it works

For model-driven app development, the primary entry point is the VS Code shared
skill. Direct app-wizard routes remain supported and lead to the same
planning/build sequence:

Prefer a clickable visual guide? Open [docs/wizard-walkthrough.html](docs/wizard-walkthrough.html).

| Entry point | How to start | Best for |
| --- | --- | --- |
| **VS Code shared skill (primary)** | `/power-platform-wizard-init` in Copilot Chat | Guided chat-or-terminal kickoff plus progress monitoring |
| **VS Code Copilot Chat (direct wizard path)** | `/power-platform-demo-wizard` in Copilot Chat | Direct chat-first planning and Spec Kit generation |
| **Terminal wizard** | `pwsh ./scripts/bootstrap/05-start-wizard.ps1` | Eight business/delivery questions plus one confirmation by default; scaffold planning files |
| **Claude Code skill** | Available after `01-install-skills.ps1` | AI-guided builds with full workflow and troubleshooting context |

All three paths converge on the same sequence:

```text
Discovery -> Spec Kit -> Demo script -> Dataverse schema -> App experience -> Solution export -> Git -> Import
```

For reporting against an existing model-driven app, use
`/dataverse-report-wizard` or
`pwsh .\scripts\bootstrap\08-report-wizard.ps1`. That workload follows:

```text
Report request -> Metadata discovery -> FetchXML preview -> Review -> Approved deployment -> Publish
```

See the [Dataverse Report Wizard guide](docs/dataverse-report-wizard.md) for the
complete reporting workflow, safety gates, generated artifacts, and CI usage.

Disclosed local usage metrics are available for wizard runs. Bootstrap scripts log non-identifying step progress to `.wizard-metrics/events.jsonl`, print a telemetry notice when they do so, and support opt-out with `WIZARD_METRICS_OPTOUT=1`.

---

## Getting started

The recommended path is the guided start above: open the repository and enter `/power-platform-wizard-init`. The sections below are the detailed manual setup reference. You can use them directly, or let the init skill walk through them and explain each result.

### 1. Install required tools

This wizard uses **Visual Studio Code (VS Code)**, not the full Visual Studio
IDE. If you have used Visual Studio before, install VS Code separately unless
`code --version` already returns a version number.

```powershell
winget install Microsoft.VisualStudioCode
winget install Microsoft.PowerShell
winget install Microsoft.AzureCLI
winget install Microsoft.PowerPlatformCLI
winget install Git.Git
```

Verify all tools are accessible:

```powershell
pwsh --version; az --version; pac --version; git --version; code --version
```

Each command must return a version number. Fix any failures before continuing.

---

### 2. Clone and open

```powershell
git clone https://github.com/bradlaw76/power-platform-vscode-starter
cd power-platform-vscode-starter
code .
```

When VS Code opens, accept the extension recommendations when prompted. If you missed the prompt, open Extensions (`Ctrl+Shift+X`), search `@recommended`, and install all.

**Extensions installed by this repo:**

| Extension | Purpose |
| --- | --- |
| GitHub Copilot | AI assistant |
| GitHub Copilot Chat | In-editor chat for the prompt-based wizard |
| Power Platform Tools | Maker portal and CLI integration |
| PowerShell | Terminal language support |
| JSON | Schema validation for payload files |
| Markdown lint | Documentation quality checks |
| YAML | Process definition file support |

---

### 3. Install Claude Code skills (once per machine)

```powershell
pwsh ./scripts/bootstrap/01-install-skills.ps1
```

Expected output:

```text
=== Install Claude Code Skills ===
Source: ..\.claude\skills
Dest:   C:\Users\<you>\.claude\skills

  INSTALLED power-platform-vscode-wizard
  INSTALLED dataverse-report-wizard

Done. Installed: 2  Skipped: 0
```

This copies the wizard and reporting skill folders, with bundled authorization
policy, to `~/.claude/skills/`. It installs instructions, not a missing runtime.
The installer force-copies matching files: **do not rerun over customized skills
without reviewing and backing up the exact destination folders first**. Existing
unlisted files can remain, so copying is not an exact transactional synchronization.
Use the [reviewed installation guidance](docs/skill-distribution.md); the installer
cannot bypass H009's trust, ownership or local-edit gates.

For VS Code Copilot Chat users, this repo also includes a shared skill at `.github/skills/power-platform-wizard-init` that can be invoked as `/power-platform-wizard-init` without running the installer.

---

## Install Spec Kit tooling

If you are looking for "Speck Kit" installation: this repo uses **Spec Kit** as a planning gate and includes the setup path already. There is no separate external installer required for basic use.

Official upstream project:

- https://github.com/github/spec-kit/
- Docs: https://github.github.io/spec-kit/

Use this setup so Spec Kit artifacts can be created consistently:

1. Install repo skills (once per machine):

```powershell
pwsh ./scripts/bootstrap/01-install-skills.ps1
```

2. Start the guided planning flow (creates `spec.md`, `plan.md`, `tasks.md`):

```powershell
pwsh ./scripts/bootstrap/05-start-wizard.ps1
```

The default `demo-builder` asks six business questions and two delivery-context questions, then presents one consolidated technical recommendation for approval. Use `-Mode advanced-builder` for direct architecture and mapping controls. Use `-Mode framework-acceptance` only for explicitly authorized framework acceptance engineering. Both detailed modes also capture the delivery goal and timeframe.

3. Optional chat-first path in VS Code Copilot Chat:

```text
/power-platform-demo-wizard
```

Optional: install the upstream Specify CLI from the official Spec Kit repo
(recommended if you also want full Spec Kit CLI workflows outside this starter):

Prerequisites from upstream: Python 3.11+, `uv` (recommended) or `pipx`, and Git.

```powershell
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git@vX.Y.Z
```

Then initialize Spec Kit in any project:

```powershell
specify init my-project --integration copilot
```

Replace `vX.Y.Z` with a released tag from:
https://github.com/github/spec-kit/releases/latest

Validation checkpoint:

- `spec.md`, `plan.md`, and `tasks.md` exist in root or under `specs/<scenario-slug>/`.
- The three files are reviewed and consistent before running scripts `20` to `60`.

---

### 4. Check prerequisites

```powershell
pwsh ./scripts/bootstrap/00-prereq-check.ps1
```

All tools must show **PASS** before continuing. Install any that show **FAIL** using the install commands in step 1.

---

### 5. Run the discovery kickoff (primary: shared skill)

Primary path:

```text
/power-platform-wizard-init
```

Direct wizard alternatives (still supported):

```powershell
# Demo Builder (default)
pwsh ./scripts/bootstrap/05-start-wizard.ps1

# Advanced Builder (explicit technical controls)
pwsh ./scripts/bootstrap/05-start-wizard.ps1 -Mode advanced-builder

# Framework Acceptance (explicit authorized acceptance only)
pwsh ./scripts/bootstrap/05-start-wizard.ps1 -Mode framework-acceptance
```

```text
/power-platform-demo-wizard
```

All modes capture or confirm the same architecture contract, then scaffold compatible `answers.md`, `spec.md`, `plan.md`, `tasks.md`, and `report-mappings.md` files under `specs/<scenario-slug>/`. Demo Builder uses eight business/delivery questions plus one confirmation; Advanced Builder exposes the 11 core discovery questions, two delivery questions and technical extensions; Framework Acceptance adds environment safety and evidence controls.

Canonical source for discovery/planning/execution contract:

- `docs/wizard-contract-v1.md`
- `wizard.profile.json`

**Application profiles (selected before discovery):**

- `standalone-model-driven`: a normal Power Apps model-driven app, usually built from custom tables, with neutral operational report labels.
- `dynamics-sales-extension`, `dynamics-customer-service-extension`, or `dynamics-field-service-extension`: an extension that can reuse standard Dynamics tables and either create dedicated forms or update selected forms in place.
- `generic-dataverse-solution`: Dataverse components packaged in a solution with the same explicit app contract.

Every new profile-based run records its table/form strategy, primary entry-point table, named landing view, required app artifacts, and navigation group. The wizard creates or updates the model-driven review app on every run. App assembly places the entry-point table first in an app-aware sitemap and attaches the requested view; it does not change that table's environment-wide default view.

**Discovery questions:**

1. What type of demo or app are you building?
2. Is it for Dynamics 365 Sales, Customer Service, Field Service, Contact Center, Power Apps, Power Pages, Copilot Studio, or Dataverse?
3. Who is the target audience?
4. What business problem does it solve?
5. Who are the users?
6. What data tables or entities are needed?
7. What screens, forms, views, pages, flows, or copilots are needed?
8. What does a successful demo look like?
9. What environment should it be built in?
10. Does it need demo data?
11. Should the output be a managed or unmanaged solution?

**Optional extension blocks (profile-driven):**

- table strategy and explicit mapping
- solution identity (new/existing solution + publisher prefix)
- reporting module scope
- retrofit mode (current state + remaining work)

Exit criteria: all 11 answers captured and reviewed before moving to authentication.

---

### 6. Authenticate

```powershell
pwsh ./scripts/bootstrap/10-auth-connect.ps1
```

Prompts for environment URL, Azure tenant, publisher prefix, and solution names. Saves a local `.env.ps1` -- never committed (protected by `.gitignore`).

Solution safety rules in this step:

- The default path is `new` solution creation.
- Reusing an existing solution requires explicitly choosing `existing`.
- If you choose `new` and the solution unique name already exists, the script stops so you can enter a unique name instead of reusing the old solution by accident.

Additional auth modes:

```powershell
pwsh ./scripts/bootstrap/10-auth-connect.ps1 -UseDeviceCode    # No browser / remote machine
pwsh ./scripts/bootstrap/10-auth-connect.ps1 -ServicePrincipal # CI / service principal
```

Validation: `az account show` and `pac auth list` both return your profile and environment.

---

## Build sequence

> [!IMPORTANT]
> Do not run build scripts until your planning files are complete and reviewed (`spec.md`, `plan.md`, and `tasks.md` in root or under `specs/<scenario-slug>/`). This is a hard gate -- building before planning creates rework.

Optional but recommended before authentication and build scripts:

```powershell
pwsh ./scripts/bootstrap/06-demo-script-wizard.ps1 -ScenarioSlug <scenario-slug>
```

This second wizard reads the scenario created by `05-start-wizard.ps1`, suggests a business use case, asks for the hero record and demo emphasis, and generates:

- `demo-walkthrough.md` (engineer/operator runbook)
- `demo-talk-track.md` (presenter narrative)
- `demo-script.md` (compatibility copy of the talk track)

Add payload files to `payloads/` before running scripts:

| File pattern | Contents |
| --- | --- |
| `payloads/table-*.json` | Table definitions |
| `payloads/columns-*.json` | Column definitions |
| `payloads/relationships-*.json` | Lookup relationship definitions |

Before payload generation, planning must include an explicit mapping section:

- Standard reused tables (mapped to Dataverse logical names, e.g., Case -> incident)
- Custom tables to create (generated with the selected publisher prefix)
- Standard fields reused
- Custom fields to add
- Relationships to create

Rules:

- Never put standard entities (Contact, Account, Case/incident, Lead, Opportunity, Product, Task, Activity, etc.) in table-creation payloads.
- Table payloads must contain only true custom entities.
- Column and relationship payloads may target both standard and custom entities.

Forms and labels rules:

- `60-build-forms-views.ps1` builds Starter Main Form controls from `columns-*.json` for each custom table in `table-*.json`.
- Primary name field is placed first, then payload-defined fields in payload order.
- Visible labels use payload `DisplayName.LocalizedLabels` (language 1033 first, then first available).
- Missing labels fall back to friendly title-case labels from logical names (prefix removed, underscores replaced with spaces).
- If Starter Main Form exists, reruns patch its form XML to apply payload field/label changes.
- If a non-starter Main form exists, starter form creation/update is skipped.

Run build scripts in order:

```powershell
pwsh ./scripts/bootstrap/15-dry-validate.ps1
pwsh ./scripts/bootstrap/20-build-tables.ps1
pwsh ./scripts/bootstrap/30-build-columns.ps1
pwsh ./scripts/bootstrap/40-build-relationships.ps1
pwsh ./scripts/bootstrap/50-add-to-solution.ps1
pwsh ./scripts/bootstrap/55-build-business-process-flows.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/60-build-forms-views.ps1
pwsh ./scripts/bootstrap/64-build-charts-dashboard.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/62-build-app-module.ps1 -ScenarioSlug <scenario-slug>
# Optional if enabled by profile + planning selection
pwsh ./scripts/bootstrap/70-build-web-resources.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/66-seed-synthetic-data.ps1 -ScenarioSlug <scenario-slug>
# Optional security-role contract; preview is the default
pwsh ./scripts/bootstrap/68-build-security-roles.ps1 -ScenarioSlug <scenario-slug>
# Apply requires separate approval
pwsh ./scripts/bootstrap/68-build-security-roles.ps1 -ScenarioSlug <scenario-slug> -Mode Apply
# Final read-only inventory and export gate
pwsh ./scripts/bootstrap/50-add-to-solution.ps1 -ScenarioSlug <scenario-slug> -InventoryOnly -EnforceExportGate
pwsh ./scripts/bootstrap/85-verify-idempotency.ps1 -ScenarioSlug <scenario-slug> -Phase CaptureBaseline
# Rerun idempotent experience/data stages and the final membership gate
pwsh ./scripts/bootstrap/85-verify-idempotency.ps1 -ScenarioSlug <scenario-slug> -Phase Verify
pwsh ./scripts/bootstrap/95-export-unmanaged-solution.ps1 -ScenarioSlug <scenario-slug> -SolutionUniqueName <solution-name>
# End-of-build analysis
pwsh ./scripts/bootstrap/80-post-build-analysis.ps1 -ScenarioSlug <scenario-slug>
# Generate a progress matrix from disclosed step events
pwsh ./scripts/bootstrap/81-build-progress-matrix.ps1
# Generate an HTML analytics dashboard from telemetry
pwsh ./scripts/bootstrap/82-build-progress-report.ps1
```

After each script: check that the failed count is zero before running the next. All scripts are idempotent -- safe to rerun after fixing any failure.

Solution isolation behavior:

- `50-add-to-solution.ps1` derives the expected table set from payload references and fails fast if the target solution already contains foreign table components.
- `50-add-to-solution.ps1` also writes a contamination scan artifact covering expected components, wizard-managed foreign artifacts, and manual or legacy artifacts in the solution.
- Strict mode is on by default. Override only for intentional reuse with `pwsh ./scripts/bootstrap/50-add-to-solution.ps1 -FailIfSolutionHasForeignTables:$false`.
- To review or remove foreign tables from an existing unmanaged solution, use `pwsh ./scripts/bootstrap/57-prune-foreign-tables.ps1`.
- `55-build-business-process-flows.ps1` validates explicit `process-*.json` input and generates a Power Apps designer handoff. Apply mode requires the matching category-4 process to exist through that supported designer/solution path; the script then validates, activates, adds, and links it without fabricating workflow definition metadata.
- If the scenario only defines CRUD tables without a staged business progression, script 55 skips BPF generation and explains why in its report artifact.
- `60-build-forms-views.ps1` applies quality gates to forms and views and writes population artifacts for both.
- `62-build-app-module.ps1` creates or updates the scenario-aware model-driven app shell and validates its attached components.
- `64-build-charts-dashboard.ps1` creates native Dataverse charts and dashboards from scenario payloads; it is not the HTML web-resource stage.
- `66-seed-synthetic-data.ps1` safely upserts source-tagged records by stable natural key and exact relationship references.
- `68-build-security-roles.ps1` previews by default and applies exact, solution-owned Dataverse role privileges only with `-Mode Apply`; identity creation, assignments, field security, and SharePoint remain out of scope.
- `85-verify-idempotency.ps1` proves stable component/record IDs and zero second-pass creates.
- `95-export-unmanaged-solution.ps1` performs gated unmanaged export and local unpack/inspection only; it never imports the package.
- The final inventory-only pass records all mandatory and optional categories with Dataverse IDs and blocks export when required membership fails. Strict mode also blocks unauthorized components.
- See [docs/solution-isolation-runbook.md](docs/solution-isolation-runbook.md) for the clean-build, detection, and cleanup flows.

**After script 60:** Open [Power Apps Maker](https://make.powerapps.com), select your environment, and confirm tables, forms, and views appear inside the target solution before exporting.

Optional report web resources:

- `05-start-wizard.ps1` includes native/HTML/both/none in Demo Builder's consolidated recommendation. `yes` confirms the displayed scope; blank/`defer` leaves reporting unconfirmed. Detailed modes retain yes=HTML/no=none in the existing reporting slot. Review the shared `Reporting Selection` and approve scenario-specific mappings/content separately before implementation.
- `70-build-web-resources.ps1` is the canonical optional module entrypoint.
- `65-build-web-resources.ps1` remains the implementation script called by `70-build-web-resources.ps1`.
- The script upserts Dataverse HTML web resources and adds them to the selected solution.

Wizard step metrics:

- Bootstrap scripts disclose local step-progress telemetry and write events to `.wizard-metrics/events.jsonl`.
- Events include run ID, step code, status, and timestamps only; they do not include user name, machine name, email, or access tokens.
- Use `pwsh ./scripts/bootstrap/81-build-progress-matrix.ps1` to generate a run matrix showing which steps each user/run completed or dropped off on.
- Set `WIZARD_METRICS_OPTOUT=1` before running a script if you want to disable local telemetry for that session.

## End-of-Build Analysis

`80-post-build-analysis.ps1` produces a concise end-of-build summary and prints a preview before any write action.

It also generates a build mind map artifact for wizard-driven builds, visualizing what was created and how entities relate.

It reads:

- `specs/<scenario>/spec.md`
- `specs/<scenario>/plan.md`
- `specs/<scenario>/tasks.md`
- `scripts/payloads/table-*.json` and/or `payloads/table-*.json`
- `scripts/payloads/columns-*.json` and/or `payloads/columns-*.json`
- `scripts/payloads/relationships-*.json` and/or `payloads/relationships-*.json`
- `scripts/payloads/webresource-*.json` and/or `payloads/webresource-*.json`
- `README.md`

Optional overrides for generalized workflows:

- `-SpecPath`
- `-PlanPath`
- `-TasksPath`
- `-PayloadFolder`
- `-ReadmePath`
- `-MindMapOutputPath`

If one or more inputs are missing, summary sections render `Not available` instead of failing.

Generated mind map artifacts:

- `.wizard-metrics/artifacts/analysis/build-mind-map.md` (Mermaid graph)
- `.wizard-metrics/artifacts/analysis/build-mind-map.json` (structured data)

Interactive flow:

- Prompt: `Update README generated summary section now? (y/N)`.
- If yes: replace only the content between the generated summary markers.
- Prompt: `Stage and commit README update now? (y/N)`.
- If yes: show repository-target safety checks (`git rev-parse --show-toplevel`, `git remote -v`, `git branch --show-current`) and require explicit confirmation before commit/push.
- Prompt: `Push to origin/<current-branch> now? (y/N)` before any push.

Preview mode:

```powershell
pwsh ./scripts/bootstrap/80-post-build-analysis.ps1 -ScenarioSlug <scenario-slug> -PreviewOnly
```

Progress matrix:

```powershell
pwsh ./scripts/bootstrap/81-build-progress-matrix.ps1
```

Default output is written to `.wizard-metrics/build-progress-matrix.md`.

HTML progress dashboard:

```powershell
pwsh ./scripts/bootstrap/82-build-progress-report.ps1
```

Outputs:

- `.wizard-metrics/build-progress-data.json` (analytics snapshot)
- `.wizard-metrics/build-progress-report.html` (self-contained dashboard)
- `.wizard-metrics/artifacts/analysis/build-mind-map.md` (build relationship mind map)
- `.wizard-metrics/artifacts/analysis/build-mind-map.json` (mind map source data)

Open the report:

- Wizard Progress Report: `.wizard-metrics/build-progress-report.html`
- Wizard Progress Data (JSON): `.wizard-metrics/build-progress-data.json`

Note: these links are local workspace artifacts. Run `pwsh ./scripts/bootstrap/82-build-progress-report.ps1` first if the files do not exist yet.

Update model:

- New work appends events to `.wizard-metrics/events.jsonl`.
- Re-run `82-build-progress-report.ps1` to refresh JSON + HTML from latest events.
- If you only want to re-render HTML from existing JSON, use: `pwsh ./scripts/bootstrap/82-build-progress-report.ps1 -SkipRefresh`.

BEGIN GENERATED BUILD SUMMARY
### Scenario and solution metadata
- Scenario slug: contoso-case-tracker
- Scenario summary: Contoso Case Tracker is a Model-driven app for tracking customer support cases for Dynamics 365 Customer Service.
- Environment: https://contoso-dev.crm.dynamics.com
- Solution type: Unmanaged
- Solution unique name: ContosoCaseTracker (new)
- Publisher prefix: cct (new)

### Tables built (standard table extensions and custom tables)
- Standard table extensions:
  - incident (columns: cct_escalationreason, cct_triagebucket)
- Custom tables:
  - Agent -> cct_agent
  - Customer -> cct_customer
  - Priority -> cct_priority

### Relationship map
- incident (referencing) -> cct_agent (referenced)
- incident (referencing) -> cct_priority (referenced)
- incident (referencing) -> contact (referenced)
- incident.cct_agentid -> cct_agent (cct_incident_cct_agent)

### Forms and views created or updated
- Case form
- active cases view

### Web resources created or updated
- (none detected)

### Demo talk track
- Demo Talk Track: Contoso Case Tracker - Run the end-to-end Contoso Case Tracker story from intake through closure, using Case, Customer, Agent, Priority and proving 'Agent opens a case, fills the f...

### Recommended next enhancements
- Identify tables requiring report surfaces (greenfield: from spec/tasks; retrofit: from existing solution inventory)
- Decide demo data approach: Yes
- Create Report Mapping Table in 'report-mappings.md' with one row per report (table logical name, report surface name, report type, target placement, required fields, Dataverse owner)
- For each table marked critical: confirm explicit report type decision (form web resource, dashboard KPI, or queue/view summary)
- For each report, document decision that report supports (e.g., case escalation, agent performance, SLA risk)
- Define report-level placement (form iframe, dashboard tile, view footer, or ribbon notification)
END GENERATED BUILD SUMMARY
Validation scenarios to run for every workflow change:

- Standard-only model: `table-*.json` includes no standard entities, and no custom duplicates (for example, `<prefix>_case`, `<prefix>_contact`) are created.
- Custom-only model: all required entities are created with the chosen prefix in lowercase logical form.
- Mixed model: standard entities are reused, only true custom entities are created, custom fields can be added to standard entities, and mixed relationships plus payload-referenced solution assembly succeed.
- Uppercase prefix input: users can enter mixed/uppercase prefix input, entity logical names and script filtering behave in lowercase consistently, and the dry check command is `pwsh ./scripts/bootstrap/15-dry-validate.ps1 -PayloadsFolder "./payloads/scenarios/mixed" -PublisherPrefixOverride "CcT"`.
- Form-label and rerun behavior: new custom table forms show business labels such as `Priority Code` rather than raw logical names, rerunning after payload label updates patches Starter Main Form labels, non-starter Main forms remain untouched, and repeated runs do not create duplicate starter forms.

---

## Using VS Code chat and Claude Code

### Copilot Chat prompts

```text
/power-platform-wizard-init path=terminal mode=full
/power-platform-demo-wizard Create a Dynamics 365 Customer Service demo for case triage
Walk me through this repo like a beginner wizard
Ask me the discovery questions one at a time and help me write spec.md, plan.md, and tasks.md
```

### Claude Code skill

After running `01-install-skills.ps1`, the `power-platform-vscode-wizard` skill is installed on this machine and available in Claude Code sessions. The skill provides the full wizard workflow, validation checkpoints, script reference, solution lifecycle commands, and troubleshooting.

### VS Code shared skill

This repo includes `.github/skills/power-platform-wizard-init`. In Copilot Chat, invoke `/power-platform-wizard-init` to choose chat or terminal kickoff, enforce planning gates, and monitor progress from existing telemetry.

### How the entry points connect

```text
VS Code shared skill (primary) -> path selection + progress monitoring -> same planning artifacts -> build scripts
Direct wizard routes            -> same planning artifacts              -> build scripts
Terminal wizard               -> spec.md, plan.md, tasks.md -> demo-walkthrough.md + demo-talk-track.md -> build scripts
Copilot Chat                  -> same planning artifacts     -> demo-walkthrough.md + demo-talk-track.md -> build scripts
Claude Code skill (available) -> guides the entire flow      -> inline help at each step
```

---

## Solution lifecycle

After validating in the Maker portal, use PAC CLI to source-control the solution:

```powershell
# Export unmanaged solution from source environment
pac solution export --name "<SolutionName>" --path "./out/<SolutionName>_unmanaged.zip" --managed false

# Unpack to editable source files (diff-friendly in Git)
pac solution unpack --zipfile "./out/<SolutionName>_unmanaged.zip" --folder "./solutions/<SolutionName>" --packagetype Unmanaged

# Pack source files back into a zip
pac solution pack --zipfile "./out/<SolutionName>_unmanaged_new.zip" --folder "./solutions/<SolutionName>" --packagetype Unmanaged

# Import into target environment
pac solution import --path "./out/<SolutionName>_unmanaged_new.zip"
```

Unpacked solution files can be diffed, reviewed in pull requests, and rolled back via Git history. The pack/import pattern gives a repeatable, reversible promotion path across environments.

---

## Git workflow

```powershell
git checkout -b feature/<short-description>
git status
git add .
git commit -m "Add <feature> Dataverse artifacts and docs"
git push -u origin feature/<short-description>
```

`git status` must show a clean working tree after commit. Never commit `.env.ps1` -- it contains tokens and is protected by `.gitignore`. Verify with `git status` before every commit.

Release and rollback references for this update bundle:

- Release tag: `payload-wizard-bundle-20260713`
- Rollback tag: `rollback-before-all-20260713`
- To consume this bundle from another repo, fetch tags from `origin` and cherry-pick or base your branch on the release tag.
- To revert locally, use the rollback tag or `git revert` against the release commit if you want a non-destructive undo.

---

## Script reference

| Script | Purpose | Changes environment? | Safe to rerun? |
| --- | --- | --- | --- |
| `00-prereq-check.ps1` | Verify all required tools are installed | No | Yes |
| `01-install-skills.ps1` | Copy Claude Code skills to `~/.claude/skills/` | Local only | Yes |
| `05-start-wizard.ps1` | Run discovery questions, scaffold Spec Kit files | No | Yes (prompts before overwrite) |
| `06-demo-script-wizard.ps1` | Generate scenario-aware `demo-walkthrough.md` and `demo-talk-track.md` (plus compatibility `demo-script.md`) | No | Yes (prompts before overwrite) |
| `07-demo-dry-run.ps1` | Rehearse a generated demo script and capture notes in `demo-dry-run.md` | No | Yes (prompts before overwrite) |
| `08-report-wizard.ps1` | Design and preview native Dataverse reporting for an existing model-driven app; deploy only with explicit approval | Only with `-Deploy` | Yes (`-Force` is required to replace generated local artifacts) |
| `10-auth-connect.ps1` | Sign in, create PAC auth profile, save `.env.ps1` | Local only | Yes |
| `15-dry-validate.ps1` | Validate planning artifacts, payload prerequisites, optional report/BPF/app inputs, and emit contract artifacts before mutation | No | Yes |
| `20-build-tables.ps1` | Create Dataverse tables from `payloads/table-*.json` | Yes | Yes |
| `30-build-columns.ps1` | Add columns from `payloads/columns-*.json` | Yes | Yes |
| `40-build-relationships.ps1` | Create lookups from `payloads/relationships-*.json` | Yes | Yes |
| `50-add-to-solution.ps1` | Add payload entities; in `-InventoryOnly` mode, read all-category membership, preserve IDs, and enforce the export gate without Dataverse mutation | Yes, except inventory-only mode | Yes |
| `55-build-business-process-flows.ps1` | Validate optional `process-*.json`, generate the supported designer handoff, and validate/activate/add/link an existing designer-authored BPF | Yes in apply mode; preview is local only | Yes |
| `60-build-forms-views.ps1` | Build payload-driven Starter Main Forms (create/update/skip) and Active views for payload-defined custom entities, then publish customizations | Yes | Yes |
| `62-build-app-module.ps1` | Create or update the scenario-aware model-driven app shell, attach intended components, and validate the resulting app | Yes | Yes |
| `70-build-web-resources.ps1` | Canonical optional reporting module entrypoint (wrapper) | Yes | Yes |
| `65-build-web-resources.ps1` | Generate optional scenario-driven HTML report web resources (agent, supervisor, executive KPI) and add them to solution | Yes | Yes |
| `80-post-build-analysis.ps1` | Generate post-build summary, optional README marker update, and optional guarded git commit/push prompts | No (unless user approves git actions) | Yes |
| `81-build-progress-matrix.ps1` | Summarize disclosed wizard telemetry into a per-run step matrix | No | Yes |
| `82-build-progress-report.ps1` | Generate a local HTML dashboard from wizard telemetry analytics | No | Yes |

---

## Repo contents

```text
power-platform-vscode-starter/
  .claude/
    skills/
      power-platform-vscode-wizard/
        SKILL.md              -- Claude Code skill: wizard workflow, scripts, troubleshooting
  .github/
    copilot-instructions.md   -- Repo-wide Copilot Chat behavior and workflow guidance
    skills/
      power-platform-wizard-init/
        SKILL.md              -- Shared Copilot skill: dual-path wizard kickoff + progress monitoring
        references/progress-monitoring.md -- Telemetry-based status guidance
    prompts/
      power-platform-demo-wizard.prompt.md -- Slash prompt for guided chat-based wizard
  .vscode/
    extensions.json           -- Recommended extensions (installs on first open)
  .gitignore                  -- Protects .env.ps1 and .wizard-metrics/ from accidental commits
  docs/
    onboarding.md             -- Step-by-step setup guide for new builders
    build-log.md              -- Log template for recording each build run
    wizard-contract-v1.md     -- Canonical workflow contract (discovery/planning/execution)
  payloads/                   -- Add table-*.json, columns-*.json, relationships-*.json here
  requirements/
    how-to-build-dynamics-model-driven-apps-in-vscode-with-copilot.md  -- Full implementation playbook
    how-to-build-dynamics-model-driven-apps-wizard.md                  -- Guided wizard and Spec Kit steps
  scripts/
    ci/
      test-docs-consistency.ps1  -- Guardrail: docs/prompt question-contract consistency
      test-script-order.ps1      -- Guardrail: docs/prompt script-order consistency
      test-script-smoke.ps1      -- Guardrail: reliability smoke checks (relationships/add-to-solution/view layout)
  scripts/
    bootstrap/
      00-prereq-check.ps1          -- Verify tools are installed (no changes made)
      01-install-skills.ps1        -- Copy Claude Code skills to ~/.claude/skills/
      05-start-wizard.ps1          -- Discovery questions -> Spec Kit starter files
      10-auth-connect.ps1          -- Sign in, configure PAC auth, save session
      15-dry-validate.ps1         -- Validate planning artifacts and payload prerequisites before mutation
      20-build-tables.ps1          -- Create tables from payloads/table-*.json
      30-build-columns.ps1         -- Add columns from payloads/columns-*.json
      40-build-relationships.ps1   -- Create lookups from payloads/relationships-*.json
      50-add-to-solution.ps1       -- Add payload-referenced entities to target solution
      55-build-business-process-flows.ps1 -- Validate and build optional Business Process Flows
      60-build-forms-views.ps1     -- Build payload-driven Starter Main Forms and Active views, then publish
      62-build-app-module.ps1      -- Create or update the scenario-aware model-driven app shell
      65-build-web-resources.ps1   -- Generate optional scenario-driven HTML report web resources and add to solution
      70-build-web-resources.ps1   -- Canonical optional reporting module entrypoint (wrapper)
      80-post-build-analysis.ps1   -- Post-build summary generation and optional README update/commit prompts
      81-build-progress-matrix.ps1 -- Build a run matrix from disclosed wizard telemetry events
      82-build-progress-report.ps1 -- Build an HTML dashboard from wizard telemetry analytics
      helpers/wizard-telemetry.ps1 -- Shared local telemetry helper for bootstrap steps
      wizard.profile.json          -- Project profile (required questions, modules, sequencing, conventions, gates)
      MIGRATION.md                 -- Upgrade guidance and compatibility expectations
```

---

## Troubleshooting

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `pac` not found | CLI not installed or PATH not updated | `winget install Microsoft.PowerPlatformCLI`, close and reopen terminal |
| 401 on every API call | Token resource URL mismatch | Rerun `10-auth-connect.ps1` -- no trailing slash on environment URL |
| Token works then stops mid-run | Token expired (60-90 min timeout) | Rerun `10-auth-connect.ps1` to refresh |
| PAC errors after `az login` | PAC and Azure CLI are separate auth mechanisms | Run both `az login` and `pac auth create` |
| Login opens wrong tenant | Multiple tenants on account | Pass `-tenantId` flag or rerun auth with explicit tenant |
| Solution not found in script 50 | Solution does not exist in environment yet | Create solution in Maker portal, then rerun `50-add-to-solution.ps1` |
| BPF build skipped | No `process-*.json` exists or the scenario has no clear staged progression | Leave BPF disabled or add a complete process definition with stages, fields, and criteria |
| BPF validation failed | Stage fields, primary entity, or cross-table relationships are missing or ambiguous | Fix `process-*.json`, explicit field mappings in planning artifacts, or the missing relationship payloads, then rerun `55-build-business-process-flows.ps1` |
| Build script fails midway | Any error during execution | Scripts are idempotent -- fix issue and rerun the same script |
| `code` command not found | VS Code shell command not in PATH | Command palette -> "Shell Command: Install 'code' command in PATH", restart terminal |
| `git push` rejected | Branch behind remote | `git pull --ff-only`, then push with `-u origin <branch>` |
| `.env.ps1` accidentally staged | `.gitignore` changed or bypassed | `git rm --cached .env.ps1`, verify `.gitignore` includes `.env.ps1` |
| Unpack fails | Wrong zip path or invalid export | Re-run export, verify zip exists in `out/`, then re-run unpack |
| Import fails: missing dependencies | Target environment missing base components | Import into correct base environment or include required dependencies |

---

## Related documents

| Document | Purpose |
| --- | --- |
| [docs/dataverse-report-wizard.md](docs/dataverse-report-wizard.md) | Complete guide for reporting against an existing model-driven app, including simulation, preview, deployment approval, and validation |
| [docs/onboarding.md](docs/onboarding.md) | Complete step-by-step setup guide with validation checkpoints and common issues |
| [docs/wizard-walkthrough.html](docs/wizard-walkthrough.html) | Full visual walkthrough with direct links to skill entry points, scripts, and runbooks |
| [docs/build-log.md](docs/build-log.md) | Template for recording each build run for traceability |
| [docs/wizard-contract-v1.md](docs/wizard-contract-v1.md) | Canonical workflow contract for discovery, planning, and execution |
| [docs/standard-dataverse-tables.md](docs/standard-dataverse-tables.md) | Reference for standard (out-of-box) vs. custom Dataverse tables -- helps you decide which to reuse and which to create |
| [requirements/how-to-build-dynamics-model-driven-apps-in-vscode-with-copilot.md](requirements/how-to-build-dynamics-model-driven-apps-in-vscode-with-copilot.md) | Full implementation playbook |
| [requirements/how-to-build-dynamics-model-driven-apps-wizard.md](requirements/how-to-build-dynamics-model-driven-apps-wizard.md) | Guided discovery wizard, Spec Kit steps, and architecture decision framework |
| [MIGRATION.md](MIGRATION.md) | Migration guidance for existing consumers moving to the contract/profile model |
