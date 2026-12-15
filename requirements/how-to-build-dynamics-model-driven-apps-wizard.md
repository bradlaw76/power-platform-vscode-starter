# Dynamics Model-Driven App Wizard (VS Code + Copilot)

Confirmed presentation/connected-demo delivery uses
[the dedicated demonstration skill](../docs/demo-delivery.md), explicitly
`/power-platform-demo-delivery`. Reuse accepted existing-demo planning; capture
only material gaps. Journey/fidelity/native verification/rehearsal/reset guidance
does not change discovery modes, verification profiles or actual authority.

Reuse existing confirmation for original accepted outcomes; link exact
excerpts/hash, implementation tasks and proportional functional criteria in
`requirements-coverage.json`. Mapping/read-only completion cannot replace
mutations. Use the consolidated safe capability preflight and
[handoff](../docs/framework-handoff.md#accepted-outcome-reliability); missing
source/installed capabilities block affected work. Apply
[semantic fields](../docs/semantic-field-type-standard.md) with actual
`field-type-decisions.json`/report approvals, never simulation provenance.
No extra discovery question, stage or approval ledger is required.

In integrated source, stages 30/65/90 enforce semantic Payload/Metadata and
requirements-backed HTML definitions through existing validators. Missing,
unapproved or stale inputs block affected work; preflight requires actual source
hooks and declared runtime closure. Offline tests are not native acceptance.

Created: 2026-05-29
Scope: Generic wizard playbook (not project-specific)
Audience: Teams that want a guided, question-first process from idea to release

## 0. How This Wizard Works

Follow [authorization and execution](../docs/policies/authorization-and-execution.md)
for all workloads and generated projects. Reuse valid scoped permission without
repeating approval questions; preserve planning, platform and environment gates.
Carry the policy or a reviewed equivalent through existing distribution review.

Follow the canonical authorization-and-execution.md policy for development-first
corrections, actual safety gates, writer recovery and native evidence; do not
reproduce its procedures here.

This document is designed as a facilitation wizard.

Before discovery, use the confirmed runtime's shared offline
`04-check-wizard-update.ps1 -Action Status` banner. Terminal startup does this
without an extra question; agents offer Review changes / Update wizard / Skip
for now through the same command. Skip continues unchanged. Follow
[H009 version/update safeguards](../docs/wizard-updates.md); no release identity
from profile versions, no network by default or Apply without publisher trust.

Optional accepted-planning continuation follows
[the installed H008 handoff](../docs/framework-handoff.md). Preserve standard
table identities and relationship evidence. Missing Spec Kit is a no-op;
synchronization is explicit opt-in, without a new controller or scheduler.
The same handoff's optional Q29 `browser` action takes `BrowserConfigPath`
and delegates fresh read-only Playwright diagnostics to the installed runtime,
without an intake question, build stage, silent installation or deployment grant.
Optional Q30 `deploy` requires existing `AuthorizationPath`/`TenantId` and the
installed runtime's nonproduction delivery profile. Reuse scoped discovery,
verified backups, conditional repair, exact publication, published readback,
rendered form/binding diagnostics and guarded source reconciliation. Functional
vertical slices do not waive protected-component or wider-publication gates.
Installed Q31 `discover`/`deliver`/`feedback` reuses that same runtime and task
store. Prefer discovered facts over repeat questions; support build/enhance/repair
and single-operator/multi-persona/production-oriented fidelity. Read-only discovery
and accepted feedback can precede planning; execution retains affected planning,
semantic/security gates and scoped authority. Inspect a first slice and reconcile
only affected tasks rather than restarting intake.
Optional installed Q32 `agent-test` validates external fictional conversations,
versioned instructions, clarification, negative behavior, grounding and
escalation/tool prerequisites. Reuse supported Direct Line/verifier evidence;
unknown telemetry remains unverified. Live test effects require exact authority;
automatic correction is local-fictional-only, with no actual agent edit/publish.
Optional installed Q33 reuses Playwright for scoped responsive geometry,
accessibility, navigation and native context checks; thresholds are scenario
decisions, not universal certification. Reuse accepted fictional records for
read-only presentation, block duplicate seeding/accepted-record changes and
require exact synthetic reset authority. Offline selected-PR/writer inspection
preserves unique/merge changes and recovery refs; never auto-merge/close or
release expired/uncertain writers. No additional mandatory stage.
Accepted table coverage must be complete and unique. Preserve accepted
relationship endpoints and business meaning; native many-to-many has no child
lookup, while one-to-many requires it.
Existing handoff adoptions accept explicit canonical delivery updates without
re-enabling synchronization. Preserve Unicode through the UTF-8 CLI protocol.
Read-only Status projects canonical task counts, native IDs, dependencies,
owner/lease holds and timestamped next actions. It does not dispatch, persist
lease expiry or substitute coordinator eligibility for worker authorization.
Unchanged synchronization conflict holds retain exit 3 without document,
journal or history writes. Changed inputs resume; other incomplete steps retry.

Keep discovery mode, delivery goal and build verification independent. Follow
[release operating modes](../docs/release-consolidation.md): `Legacy` defaults,
explicit `Demo`/`Acceptance`, independent rerun/export options and unchanged
mandatory gates. Resume requires the same execution mode/effective policy;
none of these selections authorizes Apply or installs automation.

For this repository, start with `/power-platform-wizard-init` in Copilot Chat. The shared skill lets the builder choose guided chat or terminal intake, enforces the planning gate, and can monitor existing progress telemetry. Direct routes remain supported: `/power-platform-demo-wizard` and `pwsh ./scripts/bootstrap/05-start-wizard.ps1`. See `docs/wizard-walkthrough.html` for the clickable end-to-end guide.

- Ask each question block in order.
- Capture answers directly in the response template under each step.
- Do not move to the next step until the exit criteria are met.
- Use Copilot prompts in each step to generate draft artifacts.
- Validate generated output before accepting it.

Wizard outcome:
- A complete, traceable blueprint and implementation path for a model-driven Dynamics app built from VS Code.
- A beginner-usable onboarding path that works in any repository.

Mandatory rule:
- New/material tables, forms, views, flows and solution artifacts require affected
  accepted Spec Kit planning. Routine corrections reuse accepted requirements and
  reconcile affected notes after implementation; actual safety gates still apply.

**Proportional scenario-impact gate:** classify the actual change under [the scenario change impact gate](../docs/scenario-change-impact-gate.md). Minor maintenance uses accepted planning and focused checks; do not regenerate the full matrix. A bounded scenario delta updates only affected contracts and dependent surfaces; a new or cross-cutting scenario reviews the applicable end-to-end chain before implementation. Preserve native field/security proof before live binding and continue independent prepared work without crossing blocked dependencies.

### 0A. End-to-end flow this wizard supports

Use this sequence from first clone to final handoff:

1. Clone repo.
2. Open repo in VS Code.
3. Install required tools and extensions.
4. Validate PAC CLI and prerequisites.
5. Authenticate to Power Platform.
6. Choose/create environment.
7. Answer discovery questions.
8. Generate Spec Kit specification.
9. Create implementation plan.
10. Create task list.
11. Build or modify artifacts.
12. For Framework Acceptance, run the stable-ID/zero-duplicate second-pass verifier, then export and unpack the unmanaged solution through the checked-in stages.
13. Commit to Git.
14. Pack and import only for a separately approved normal ALM workflow. Never import the Framework Acceptance export.

Executable scenario contracts use `reporting-*.json` with `64-build-charts-dashboard.ps1`, `data-*.json` with `66-seed-synthetic-data.ps1`, and optional bounded `security-roles-*.json` with preview-first `68-build-security-roles.ps1`. The orchestrator captures and verifies the second pass with `85-verify-idempotency.ps1`, then gates `95-export-unmanaged-solution.ps1` on final solution membership.
15. Document finished demo.

Validation checkpoint:
- Pause at each step until validation passes. Do not continue on failed checks.

### 0B. Discovery modes

Use `demo-builder` by default. Ask six business questions and two delivery-context questions, then present one inferred technical recommendation for confirmation. Use `advanced-builder` explicitly to ask and capture the following detailed answers before Step 1. Use `framework-acceptance` explicitly to add environment authorization, isolated naming, acceptance source tags and hero labels, rerun evidence, retention, separately approved cleanup, and evidence planning.

Optional `-ApplicationProfile new-dynamics-365-app` and
`-RequirementsMaterialsFile` use [the source-note contract](../docs/wizard-contract-v1.md#optional-workload-and-reviewed-source-input).
Keep existing discovery/confirmation, preserve quoted source status/questions,
and confirm licensing and separate-app intent. The terminal does not fetch
source content or provision first-party products; notes are not approval.

Every mode captures or reuses the delivery goal and owner timeframe under [delivery pacing and tooling](../docs/delivery-pacing-and-tooling.md). Guided execution does not require WSL; optional automation requires owner opt-in and a demonstrated net-time benefit. Required validation, security and deployment gates remain mandatory regardless of deadline.

Advanced Builder questionnaire:

1. What type of demo or app are you building?
2. Is it for Dynamics 365 Sales, Customer Service, Field Service, Contact Center, Power Apps, Power Pages, Copilot Studio, or Dataverse?
3. Who is the target audience?
4. What business problem does it solve?
5. Who are the users?
6. What data tables or entities are needed?
6b. Use standard Dataverse tables (Contact, Account, Case, etc.) or create custom tables? (standard/custom/both)
7. What screens, forms, views, pages, flows, or copilots are needed?
8. What does a successful demo look like?
9. What environment should it be built in?
10. Does it need demo data?
11. Should the output be a managed or unmanaged solution?

Optional extension blocks (profile-driven):
- table-strategy (standard/custom and mapping)
- solution-identity (new/existing solution and publisher prefix)
- reporting (optional web resources)
- retrofit (current-state and remaining-work intake)
- source-control (read-only target-repository preflight, scenario branch, related work, commit checkpoints, discovered validation/CI, pull request handoff, and merge strategy)

Exit criteria:
- The selected mode's intake is complete. Demo Builder uses eight business/delivery questions plus one confirmation; Advanced Builder completes the 11 core questions, two delivery questions and selected extensions.
- Selected extension blocks completed.
- Stakeholder confirms the answers are complete enough to draft `spec.md`.
- For table-strategy, standard tables have been identified using `docs/standard-dataverse-tables.md` as reference.
- For solution-identity, solution name and publisher prefix are validated (script 10-auth-connect.ps1 will verify these exist or guide creation).
- For source-control, apply `requirements/GithubInstructions_General.md` throughout the app or demo lifecycle. Record the plan in scenario artifacts; do not stage, commit, or push during intake.

Before Step 1:
- Ensure the repo includes a standard bootstrap contract (`scripts/bootstrap/*`, `payloads/*`, `docs/onboarding.md`, `.vscode/extensions.json`).
- Run the new-hire setup path from `how-to-build-dynamics-model-driven-apps-in-vscode-with-copilot.md` Section 15.

## 1. Wizard Kickoff: Principles and Build Contract

Goal: Establish decision principles before any tables, forms, or flows are created.

Ask the user:
1. What business outcome must this app achieve in one sentence?
2. Who are the primary personas and what decisions do they make?
3. Is this a demo build, production build, or phased demo-to-production?
4. What constraints are mandatory (compliance, security, time, budget)?
5. What quality bar defines success (accuracy, cycle time, adoption)?

Define principle set:
- Principle 1: Business task clarity over technical complexity.
- Principle 2: Dataverse schema first, UI second.
- Principle 3: Least privilege by default.
- Principle 4: Environment-safe configuration (no hard-coded endpoints).
- Principle 5: Traceability from requirement to artifact.

Exit criteria:
- One-page principle charter approved.
- In-scope and out-of-scope boundaries written.

Copilot prompt:
"Create a one-page model-driven app principle charter with scope, non-scope, constraints, and measurable success criteria."

Response template:
- Outcome statement:
- Personas:
- Build type:
- Constraints:
- Success metrics:
- Approved principles:

## 2. Spec Kit Start (Speck Kit) and System Design Intake

Goal: Start the Spec Kit workflow with enough detail to design the system correctly.

Ask the user:
1. What problem statement should seed the feature spec?
2. What business process stages must be represented?
3. What are the required data entities and ownership boundaries?
4. What external systems must integrate and who is source of truth per field?
5. What risks must be designed around from day one?

Required artifacts to create in this step:
- spec.md (feature specification)
- plan.md (implementation and architecture plan)
- tasks.md (ordered execution tasks)

System design outputs:
- Context diagram (actors, systems, boundaries)
- Data model draft (tables, keys, relationships)
- Lifecycle state model (status and transition rules)
- Integration contract map (inputs, outputs, error handling)

Exit criteria:
- spec.md, plan.md, and tasks.md exist and are internally consistent.
- High-risk assumptions are called out explicitly.

Copilot prompts:
"Generate a spec.md for a generic Dynamics model-driven app with personas, workflow stages, constraints, and acceptance criteria."
"Generate a plan.md with architecture, data model, integration approach, security model, and release gates."
"Generate a dependency-ordered tasks.md grouped by schema, app layer, automation, security, and validation."

Response template:
- Spec seed statement:
- Workflow stages:
- Core entities:
- Integrations:
- Critical risks:
- Artifact status (spec/plan/tasks):

## 3. Data Architecture Wizard (Dataverse First)

Goal: Lock schema decisions before UI and automation work.

Ask the user:
1. Which tables are system-of-record entities vs reference entities?
2. What columns are required at creation time?
3. What lifecycle states need status and status reason?
4. Which relationships are required and what cascade behavior is expected?
5. What audit and retention fields are mandatory?
6. Which shared source-tagging field (for example `demo_datacustomerapplication`) must be present on every app table and demo seed row?

Build decisions:
- Naming convention (publisher prefix, schema style, relationship naming).
- Parent-before-child creation order.
- Required vs optional field policy.
- Data classification per table.

Exit criteria:
- Table catalog with required columns completed.
- Relationship map approved.
- State transition table defined.

Copilot prompt:
"Create a Dataverse schema checklist with table definitions, required columns, relationships, status model, validation rules, and audit metadata."

Response template:
- Table catalog:
- Required columns:
- Relationship map:
- Status model:
- Data classification:

## 3A. User Task, Relationship, and Demo Data Wizard

Goal: Turn the approved schema into testable user work and relationship-aware synthetic data planning.

Ask the user:
1. What are the top user tasks by persona, frequency, entry table/view, and expected outcome?
2. Who owns each implementation task and what is its done definition?
3. For each relationship, what are the referencing/referenced tables, cardinality, requiredness, existing/new status, cascade behavior, and supporting task or surface?
4. If demo data is enabled, should it cover all scenario-created custom tables or selected tables?
5. What exact tables receive data and how many records should each receive?
6. For standard reused tables, should records be created, existing rows reused, or both?
7. Which business scenarios and lifecycle states must the records cover?
8. Which records are hero records, how many are needed per table, and what demo scenario or purpose does each support?
9. What parent/child distribution is required across relationships?
10. Should related Dataverse Task activities be created? If yes, which parent tables qualify, should tasks target the latest, all, or selected parent records, what is the source-record limit (default 10 for latest), which field determines recency, and how many tasks are created per selected record?
11. Should creation be scripted, manual, or imported?
12. What synthetic-data/privacy constraints apply? In Framework Acceptance only, also capture rerun behavior, source tags, retention, and separately approved cleanup.

Build decisions:
- Task-to-artifact traceability for forms, views, navigation, BPF, automation, and validation.
- Parent-before-child data ordering based on approved relationships.
- Explicit record-count plan per table; do not implicitly seed standard reused tables.
- Named hero records tied to specific demo scenarios or walkthrough purposes.
- Bounded Task activity generation; default to the latest 10 eligible parent records and require explicit approval for `all`.
- In Framework Acceptance, an idempotent rerun and separately approved cleanup strategy using an acceptance source tag.
- Synthetic data only unless an approved policy explicitly allows another source.

Exit criteria:
- User tasks have owners and done definitions.
- Relationship decisions are complete and approved.
- When demo data is enabled, `demo-data-plan.json` includes table scope, counts, scenarios/states, hero records, relationship distribution, bounded Task activity generation, method, and privacy constraints. Framework Acceptance also includes rerun, source-tag, retention, and cleanup decisions.
- This planning stage creates no Dataverse rows.

Copilot prompt:
"Create a task and demo-data plan from the approved Dataverse schema, including relationship-aware insertion order, per-table counts, named hero records, bounded Dataverse Task activity generation, synthetic-data constraints, owners, and done definitions. In Framework Acceptance, also add idempotent rerun evidence, acceptance source tagging, retention, and separately approved cleanup."

## 4. App Experience Wizard (Model-Driven Layer)

Goal: Convert approved schema into task-oriented app navigation and record experiences.

Ask the user:
1. What are the top 3 user tasks by frequency?
2. Which records need quick create versus full form?
3. What views represent work queues and approvals?
4. What dashboard metrics are needed for daily operations?
5. What accessibility requirements must be enforced?

Build decisions:
- Sitemap areas aligned to business workflow.
- Form density and sectioning strategy.
- View filters for triage behavior.
- Chart/dashboard baseline KPIs.
- Starter form source strategy: payload-driven fields from `columns-*.json` plus primary name field first.
- Label strategy: payload `DisplayName.LocalizedLabels` first; friendly logical-name fallback if labels are missing.
- Rerun behavior: patch Starter Main Form, preserve non-starter Main forms.

Exit criteria:
- Sitemap draft approved.
- Forms/views matrix complete.
- Dashboard metric list signed off.
- Form label behavior documented for create and rerun scenarios.

Copilot prompt:
"Draft a model-driven app sitemap and forms/views matrix aligned to task-centric workflows, including accessibility checkpoints."

Response template:
- Top tasks:
- Sitemap sections:
- Forms matrix:
- Views matrix:
- Dashboard KPIs:

## 4A. Report Scoping Wizard (Web Resources)

Goal: Identify which tables require report surfaces and define report content before development begins.

First explain native dashboards (standard Dataverse charts/dashboard), HTML web
resources (tailored layouts), both (complementary tasks), or none. Demo Builder
includes this scope recommendation in its existing consolidated confirmation,
not another discovery question. `yes` approves the displayed recommendation;
blank/`defer` is unconfirmed; `no` cancels. Detailed modes retain the reporting
slot and legacy yes=HTML/no=none.

All five artifacts share `Reporting Selection` with recommendation/rationale,
selected scope, native/HTML flags, decision/source, and mapping status:
`explicitly-approved`, `explicitly-declined`, `recommended-not-confirmed`, or
`not-applicable`. Defaults and disabled discovery never imply customer refusal.
Scope approval alone does not approve report content or deployment. Explain each
report's audience, decision, metrics/calculations, record scope, placement,
limitations, and overlap before mapping approval. Unconfirmed scope or pending
mappings block planning completion. Do not migrate existing customer artifacts
without separate authorization. See [reporting consent](../docs/wizard-contract-v1.md#reporting-consent-h010).

Recheck current reporting consent/mapping status before new or resumed
orchestration. Do not reuse completed validation as new consent. Native/HTML
stage selection must honor independent flags, not leftover payloads or prose.

Mode-specific input:

**Greenfield mode** (new app):
- Ask the user to reference planned tables from `spec.md` and `tasks.md`.
- Ask which of those tables are marked as critical or high-frequency in the workflow.

**Retrofit mode** (existing implementation):
- Ask the user to list tables already created in the current solution (from `spec.md` table inventory or Dataverse solution explorer).
- Ask which existing tables require new report surfaces.

Wizard questions:
1. Which tables in your solution require report surfaces for supervisors, analysts, or executives?
2. For each selected table, what report type is needed:
   - **Case form web resource** (embedded iframe on record form)
   - **Table dashboard KPI** (dashboard tile summarizing table data)
   - **Queue or view-level summary** (view-level web resource or ribbon notification)
3. For each report, what business decision should it support? (e.g., case escalation, agent performance review, SLA risk assessment)
4. For each report, what fields are required:
   - Status fields (e.g., status, status reason)
   - Risk fields (e.g., severity, priority, SLA status)
   - Recommendation fields (e.g., suggested action, next step)
   - Date or SLA fields (e.g., created date, due date, resolved date)
5. Should each report be table-level (summary across all records), record-level (detail on one record), or both?
6. Who owns the report definition and validation in Dataverse? (Persona or team)
7. If a table is marked critical in the workflow, must it have a report? (Blocker rule)

Build decisions:
- Report Mapping Table (artifact): `report-mappings.md` with one row per report, including logical name, report type, target placement, required fields, and owner.
- Report Build Tasks (artifact): `tasks.md` entries for payload creation, HTML source, web resource build, placement verification, and data rendering validation.
- Blocker rule: If a table is marked as critical and has no approved report decision, wizard flags this and blocks progression until resolved.

Exit criteria:
- Report Mapping Table completed and approved.
- Each critical table has an explicit report type decision.
- Each report has target form/dashboard/view placement confirmed.
- Report field mapping validated against table schema.

Copilot prompt:
"Create a Report Mapping Table with one row per report, including table logical name, report surface name (form/dashboard/view), report type, target placement, required fields (status/risk/recommendation/date), owner (Dataverse record owner), and validation checklist."

Response template:
- Tables identified:
- Report Mapping Table:
- Validation gate sign-off:

## 5. Automation and Integration Wizard

Goal: Place logic in the correct layer and define safe integration behavior.

Ask the user:
1. Which rules are simple UI/data validation versus orchestration?
2. Which flows are synchronous and which are asynchronous?
3. What retry policy and idempotency key strategy is required?
4. How should failures be surfaced to users and operators?
5. What correlation ID strategy will be used across systems?

Build decisions:
- Business Rules for deterministic local logic.
- Power Automate for orchestration and integration.
- Plug-ins only for advanced transactional behavior.

Exit criteria:
- Logic placement matrix approved.
- Flow catalog with trigger/action/error path completed.
- Integration error taxonomy documented.

Copilot prompt:
"Generate a logic placement matrix and Power Automate flow catalog with retries, idempotency, correlation IDs, and failure handling paths."

Response template:
- Logic placement matrix:
- Flow catalog:
- Retry/idempotency strategy:
- Error taxonomy:
- Monitoring signals:

## 6. Security, Compliance, and Governance Wizard

Goal: Ensure the app is safe and policy-aligned before release planning.

Ask the user:
1. Which personas need create/read/update/delete privileges by table?
2. What sensitive data exists and how is it protected?
3. Which DLP policies affect required connectors?
4. What audit events must be retained and for how long?
5. What production hardening items are deferred and why?

Build decisions:
- Persona-to-privilege matrix.
- Sensitive field handling (masking, restricted visibility).
- Auditing scope and retention.

Exit criteria:
- Role matrix approved with least-privilege checks.
- DLP and connector policy fit confirmed.
- Compliance exceptions documented with owner and due date.

Copilot prompt:
"Create a security and compliance checklist for a model-driven app with least-privilege role matrix, DLP checks, audit scope, and deferred hardening log."

Response template:
- Role matrix:
- Sensitive data controls:
- DLP decisions:
- Audit policy:
- Deferred hardening items:

## 7. ALM and Environment Wizard

Goal: Make deployment repeatable, reversible, and environment-safe.

Ask the user:
1. What are dev, test, and prod environment boundaries?
2. Managed versus unmanaged solution strategy by stage?
3. Which environment variables and connection references are required?
4. What validation gates must pass before promotion?
5. What rollback condition and backout procedure is required?

Build decisions:
- Versioning model.
- Promotion gates.
- Smoke test set.
- Rollback triggers.

Exit criteria:
- ALM workflow documented end to end.
- Pipeline quality gates listed.
- Rollback runbook approved.

Copilot prompt:
"Generate an ALM release checklist for Dynamics model-driven apps including versioning, gate checks, environment variables, connection references, smoke tests, and rollback criteria."

Response template:
- Environment strategy:
- Versioning model:
- Promotion gates:
- Variables and references:
- Rollback runbook summary:

## 8. Validation Wizard (Functional + Operational)

Goal: Confirm the solution works for users and operators under realistic conditions.

Ask the user:
1. What are must-pass end-to-end scenarios?
2. What negative-path and permission-denied tests are required?
3. What performance thresholds are required for forms and views?
4. Which operational alerts are required for flow/integration failures?
5. What evidence must be retained for release sign-off?

## 9. AI Next Best Action Wizard (Case Form)

Goal: Generate a reliable AI summary and next best action on the case form using existing Dataverse fields.

Ask the user:
1. Which exact existing fields will feed the prompt?
2. What output format is required (JSON strongly recommended)?
3. Which case field will store rendered output?
4. Should output be plain text, HTML, or both?
5. What backfill strategy is required for existing records?

Recommended minimal field set:
- `cfd_processstage`
- `cfd_dockettype`
- `cfd_nodtimelinessstatus`
- `cfd_evidencewindowenddate`
- `cfd_bvadecisionoutcome`

Build decisions:
- Use AI Builder custom prompt with JSON-only output.
- Parse output with `Parse JSON` before writing fields.
- Use trigger filter columns to prevent update loops.
- Render HTML in `cfd_recommendednextaction` and optionally present through an HTML web resource.

Exit criteria:
- Prompt returns valid JSON for positive and missing-data paths.
- Flow writes the parsed result to the target case field.
- Form renders output correctly via rich text field or web resource.
- Backfill run has completed for existing records.

Copilot prompt:
"Generate a Power Automate implementation checklist for AI Next Best Action on a Dataverse case table using five existing fields, JSON output parsing, and HTML rendering."

Response template:
- Prompt name:
- Input fields:
- JSON schema:
- Flow name:
- Trigger filter columns:
- Target output field:
- Backfill plan:

Build decisions:
- Test scenario catalog by risk area.
- Evidence format (logs, screenshots, timestamps, defect notes).
- Sign-off owners and sequence.

Exit criteria:
- Validation evidence package complete.
- Defects triaged and dispositioned.
- Release sign-off recorded.

Copilot prompt:
"Generate a validation suite for a model-driven app that includes happy paths, negative paths, role boundary tests, integration failures, and release evidence requirements."

Response template:
- E2E scenarios:
- Negative tests:
- Performance checks:
- Operational alerts:
- Sign-off evidence:

## 9. Release and Handoff Wizard

Goal: Complete production-ready handoff with ownership clarity.

Ask the user:
1. Who owns post-release monitoring and support?
2. What known gaps remain and what are target dates?
3. What training or enablement is required for users/admins?
4. What metrics will be reviewed in week 1 and month 1?
5. What is the first improvement backlog after go-live?

Exit criteria:
- Release notes published.
- Ownership matrix published.
- Improvement backlog seeded.

Copilot prompt:
"Create release notes and handoff pack for a model-driven app including support ownership, known gaps, success metrics, and first-iteration improvement backlog."

Response template:
- Support owners:
- Known gaps and target dates:
- Training plan:
- Success metric review cadence:
- Improvement backlog:

## 10. End-to-End Wizard Checklist

- [ ] Principles and scope charter approved
- [ ] Spec Kit artifacts created (spec.md, plan.md, tasks.md)
- [ ] Dataverse schema and lifecycle model locked
- [ ] Sitemap/forms/views defined for core tasks
- [ ] Automation and integration contracts documented
- [ ] Security, DLP, and audit baseline approved
- [ ] ALM gates and rollback runbook finalized
- [ ] Validation evidence package complete
- [ ] Release and handoff artifacts published

## 11. Fast-Start Session Script (Facilitator Use)

Use this script to run a live wizard session in VS Code:

1. Start with Section 1 and collect principles before discussing implementation.
2. Complete Section 2 and create Spec Kit artifacts before metadata changes.
3. Lock Section 3 outputs before building forms or flows.
4. Complete Sections 4-7 to design app, logic, security, and ALM.
5. Use Section 8 to collect release evidence.
6. Close with Section 9 handoff and Section 10 checklist.

Session rule:
- If any exit criteria fails, pause progression and resolve gaps before advancing.

## 12. Git Install and Update (Workspace Setup Add-On)

Use this add-on when the team needs repeatable source-control setup in a new machine or repo clone.

### Install Git (Windows)

1. Install Git from https://git-scm.com/download/win.
2. Verify installation:

```powershell
git --version
```

### Initial Git Identity

Run once per machine:

```powershell
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

### Connect Local Repo to Remote

Run from the repository root:

```powershell
git remote add origin <REMOTE_URL>
git branch -M main
git push -u origin main
```

If `origin` already exists, update it:

```powershell
git remote set-url origin <REMOTE_URL>
```

### Safe Update Flow (Pull Latest)

Use this sequence to avoid overwriting local work:

```powershell
git status -sb
git fetch origin
git pull --ff-only origin <BRANCH_NAME>
```

If local changes block pull, stash first:

```powershell
git stash push -u -m "temp before pull"
git pull --ff-only origin <BRANCH_NAME>
git stash pop
```

### Submodule/Nested Repo Check

If a nested folder is tracked as a separate git repo, update it explicitly:

```powershell
git -C <NESTED_REPO_PATH> status -sb
git -C <NESTED_REPO_PATH> fetch origin
git -C <NESTED_REPO_PATH> pull --ff-only origin <BRANCH_NAME>
```

Exit criteria:
- Git is installed and version check passes.
- Local repo has a valid `origin` remote.
- Pull completes with `--ff-only` on target branch.
- Any nested repo is updated independently when applicable.
