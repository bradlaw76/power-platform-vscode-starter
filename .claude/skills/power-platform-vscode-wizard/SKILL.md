---
name: power-platform-vscode-wizard
description: Use when building Power Platform model-driven apps, Dynamics 365 demos, or Dataverse solutions from VS Code using PAC CLI and the power-platform-vscode-starter repo bootstrap scripts
---

# Power Platform VS Code Wizard

For confirmed `presentation-demo` or `connected-demo` goals, load
`../power-platform-demo-delivery/SKILL.md` automatically (explicit invocation:
`/power-platform-demo-delivery`). Reuse accepted existing-demo planning; do not
reinitialize it. This methodology changes no discovery mode, verification
profile or authorization policy and does not apply to pilot/production delivery.

Preserve original confirmed outcomes, excerpts/hash, real tasks and applicable
functional criteria in scenario `requirements-coverage.json`, using existing
confirmation rather than extra discovery. Accepted mutations cannot become
mapping/read-only completion. Run project
`scripts/bootstrap/12-check-wizard-capabilities.ps1` credential-free; a copied
skill is not installed runtime capability. Missing capabilities block affected
work. Follow project `docs/semantic-field-type-standard.md` and actual
`field-type-decisions.json`/report approvals; simulation never grants them.
Reference: project `docs/framework-handoff.md#accepted-outcome-reliability`.
Integrated stages 30/65/90 enforce semantic and approved HTML source gates.
Source preflight requires hooks/dependency closure, not native acceptance.
Source-only `ReconcileOnly` always rechecks current source/verifier inputs.
Select existing `TaskIds` explicitly for eligible blocked source tasks; protected
holds remain with the canonical worker, not the handoff.

## Authorization and execution

Load and follow project-root `docs/policies/authorization-and-execution.md`.
Installed skills use bundled `references/authorization-and-execution.md` when
project-local policy is absent. If neither exists, report BLOCKED for mutating
work. During consumer compatibility review, include this policy or a reviewed
equivalent and reference it from the project's existing instruction entry point;
do not overwrite local instructions. This applies to all workloads.

Follow the canonical authorization-and-execution.md policy for development-first
corrections, actual safety gates, writer recovery and native evidence; do not
reproduce its procedures here.

## Overview

A wizard-guided workflow using PAC CLI and Dataverse Web API scripts. New or
material app/schema changes require affected `spec.md`, `plan.md`, `tasks.md`
planning. Routine authorized corrections reuse accepted behavior and reconcile
affected notes after implementation and targeted validation.

For an existing demo with an older/incomplete framework, use the separate full
source-evaluation checkout described in its `docs/coworker-quickstart.md`.
Preserve application instructions/configuration; record prior provenance or
unknown, inspect local source, and verify an external selected-file/Git backup.
Run source/planning preflight in the runtime and terminal retrofit with
`05-start-wizard.ps1 -Retrofit -WorkspaceRoot <runtime>`, never the app.
Use a new scenario in that runtime, keeping app/runtime Git identities distinct.
Read-only discovery need not wait for official publisher approval or installed
Automation. No app initialization, install/update, copied skills, relaxed build
preflight or Dataverse authority is implied; missing runtime dependencies still
block affected commands.

Optional Q29 read-only Playwright diagnostics uses the existing handoff's
`browser` action and explicit `BrowserConfigPath`; follow project-root
`docs/framework-handoff.md`. No silent installation or synthetic-to-live claim.
Optional Q30 `deploy` reuses an explicitly authorized nonproduction delivery
profile through that same handoff; require `AuthorizationPath`/`TenantId`.
Use functional slices, exact publication/readback and rendered binding checks;
never infer production, broad publication or native-save authority.
When installed Q31 is available, prefer the same handoff's `discover` before
repeating questions. Reuse selected source/scoped metadata for build/enhance/repair;
ask only material unresolved questions. Configure single-operator, multi-persona
or production-oriented fidelity without relaxing actual policy/security.
Read-only discovery and accepted `feedback` may precede Spec Kit. Deliver an
authorized first slice, offer inspection, then reconcile only affected tasks in
the same runtime. Legacy bootstrap planning and semantic gates remain unchanged.
For installed Q32, use that handoff's `agent-test` for ordered conversational
behavior and version regression, not instruction lint. Keep prompts/scenarios
external; Direct Line tests can invoke tools and need exact live-effects authority.
Missing tool/grounding/escalation evidence is unverified. Only one accepted local
fictional instruction correction can run automatically; never edit/publish an
actual agent or infer native acceptance from synthetic results.
For installed Q33, reuse the same handoff for scoped Playwright native quality
and context checks, accepted fictional replay and offline Git/writer inspection.
Presentation must not repeat transactions or duplicate seeds. Reset is explicitly
authorized synthetic-only. Preserve unique/merge changes, recovery refs and
expired/uncertain writer ownership; never auto-merge/close or add a mandatory stage.
Q37's optional Automation CLI hosted PR discovery requires explicit selected
repository/PRs; Starter's manifest handoff stays offline. No fetch/merge/close,
work allocation or release approval is inferred. Use the
[published installation and capability boundaries](https://github.com/bradlaw76/power-platform-vscode-starter/blob/campaign/starter-instruction-migration-q15-q16/docs/intelligent-wizard-getting-started.md).

Preserve approved native table/relationship decisions. Optional continuation
uses project-root `docs/framework-handoff.md` and the installed framework's
existing task store, locks and journals, with separate synchronization opt-in.
Read-only `status` projects canonical task counts, eligible IDs, dependency/
owner holds and timestamps without dispatch or persisted lease changes.
Eligibility is not worker authorization; missing/corrupt records are explicit.
Missing Spec Kit is a no-op. Native Windows guided use does not imply worker
supervision, automatic installation, a new controller or a persistent scheduler.
Windows workers additionally require the selected installed owned-Job v1.0
capability and actual process/checkpoint ownership reconciliation; a capability
probe, expired lease or WSL interop child is not ownership proof.
Retain every accepted table exactly once and explicit relationship business
meaning. Native many-to-many prohibits a child lookup; one-to-many requires it.
Use explicit canonical delivery JSON for handoff resume, not an inferred
deadline. Preserve Unicode and disabled synchronization.
Unchanged synchronization conflict holds retain exit 3 without document,
journal or history writes. Changed inputs resume; other incomplete steps retry.

Build verification is separate from discovery and delivery goals. Follow
project-root `docs/release-consolidation.md`: keep `Legacy` by default; explicitly
select `Demo`/`Acceptance` and independent rerun/export options only within
accepted scope. Preserve mandatory gates and same-mode/policy resume identity.

## Runtime Compatibility Preflight

For a confirmed new external project, use the runtime's
`05-start-wizard.ps1 -WorkspaceRoot <project> -InitializeInstructionsOnly`
before chat intake. It supplies actual local policy/assets, not a runtime.
Existing/custom instructions use H009 `-InstructionMigration` preview under
`docs/wizard-updates.md`; never copy over them.

### Installed wizard and updates (H009)

After confirming the runtime path, run
`pwsh .\scripts\bootstrap\04-check-wizard-update.ps1 -Action Status`
from that runtime, not the consuming project. Display its installed release,
source revision, contract/profile and update state before discovery. This shared
command is offline and read-only; a copied skill without it is not an installed
runtime. Report unavailable rather than inventing a version or installing it.
Offer Review changes, Update wizard, or Skip for now; use the same command's
Review/Update/Skip actions, never agent-authored pull/copy logic. Skip continues
unchanged with no new intake question. Online checking requires explicit opt-in.
Official Apply remains blocked until publisher trust, immutable release identity,
integrity, compatibility and ownership are verified. Preserve local instructions,
Spec Kit, credentials and native IDs. See `docs/wizard-updates.md` in the runtime.

Optional `-ApplicationProfile new-dynamics-365-app` and
`-RequirementsMaterialsFile` follow the repo's wizard-contract source-note
section and review schema. Preserve default prompt ordering; detailed modes
use existing A0. Confirm separate-app intent and licensing, not first-party
installation. Import only reviewed/redacted notes, keep unreviewed status and
quote source text. The terminal fetches no documents/images/URLs. Missing notes
are not approval; add no mandatory materials question.

Skill availability is not runtime installation. A copied `SKILL.md` does not provide the PowerShell scripts, helpers, schemas, profile, or canonical docs it references.

Before intake, inspect the target repository without modifying it. Report present, missing, and incompatible runtime files, including `wizard.profile.json`, `docs/onboarding.md`, `docs/wizard-contract-v1.md`, payload schemas, and every script named by the profile. Missing optional wizard runtime blocks only the affected wizard execution path; it does not block independent work using an established project's supported local workflow. For routine authorized corrections in an existing application, use its current policy, scripts, Spec Kit and verified evidence; do not bootstrap or migrate the wizard merely to complete them. If actual wizard execution is required and its runtime is absent, stop that path and offer a reviewed bootstrap plan. Mandatory authority, safety, ownership and build prerequisites remain binding. Never overwrite existing instructions, skills, scripts, specs, or payloads without explicit review and approval. Use `docs/skill-distribution.md` for installation and provenance checks.

## Mandatory Rule

> Do not build new/material tables, forms, views, flows or solution artifacts
> without affected accepted planning. Routine corrections do not need a new dossier.

Spec Kit artifacts required before scripts 20–60:
- `spec.md` — what to build and why
- `plan.md` — how it will be built
- `tasks.md` — ordered implementation work

## Bootstrap Sequence Authority

> **Single source of truth: `docs/onboarding.md`**

Always follow the step order in `docs/onboarding.md`. If the user mentions README.md or another file with a different order, clarify: *"The authoritative bootstrap sequence is in docs/onboarding.md."*

## Mid-Project Retrofit

If a user already has a partial implementation ("I already built some tables", "I started this weeks ago"), do **not** restart from scratch.

Reverse-engineer the discovery answers:
1. Ask what tables or entities already exist.
2. Ask what forms, views, or flows are already built.
3. Ask for the current solution name and publisher prefix.
4. Generate `spec.md` to reflect the **current state**.
5. Use `plan.md` to capture only the **remaining work**.
6. Run `06-demo-script-wizard.ps1` once the spec is ready to generate the demo story.

This keeps Spec Kit relevant for brownfield projects, not just greenfield builds.
Terminal `05-start-wizard.ps1 -Retrofit` selects Advanced Builder when `-Mode`
is omitted. Explicit Demo Builder retrofit is rejected before planning writes;
preserve the existing solution and publisher rather than generating new identity.

## Wizard Modes (Select First)

- `demo-builder` is the default. Ask six core business questions, two delivery-context questions (goal and timeframe), then one consolidated recommendation confirmation. Infer technical design and do not ask disposable-environment, destructive-cleanup, retention, acceptance-source-tag, or rerun-proof questions.
- `advanced-builder` requires explicit selection. Expose application profile, table strategy, form strategy, entry point, landing view, entity mapping, user tasks, relationships, reporting, demo data, solution identity, and source-control controls. Do not ask framework-acceptance or cleanup questions.
- `framework-acceptance` requires explicit selection. Add authorized-environment confirmation, isolated timestamped naming, acceptance source tags and hero labels, deterministic rerun evidence, retention policy, separately approved cleanup, and an acceptance evidence plan.

All modes generate compatible `answers.md`, `spec.md`, `plan.md`, `tasks.md`, and `report-mappings.md` files for the same build pipeline.

Explain native dashboards (standard Dataverse charts/dashboard), HTML web
resources (tailored layouts), both (complementary tasks), or none. Demo Builder
includes a scenario-based reporting recommendation in its existing consolidated
confirmation, not another business question. `yes` approves the displayed scope;
blank/`defer` leaves reporting unconfirmed; `no` cancels. Detailed modes keep the
existing reporting slot, with legacy yes=HTML/no=none.

All five artifacts share `Reporting Selection`: recommendation/rationale,
selected scope, independent native/HTML flags, decision/source, and mapping
status. Distinguish `explicitly-approved`, `explicitly-declined`,
`recommended-not-confirmed`, and `not-applicable`; disabled discovery is not a
customer decline. Unconfirmed scope or pending mappings block planning
completion. Scope approval does not approve content or deployment: explain
audience, decision, metrics/calculations, record scope, placement, limitations,
and overlap before mapping approval. Never migrate existing customer artifacts
without separate authorization. See `docs/wizard-contract-v1.md#reporting-consent-h010`.

Recheck current reporting consent/mapping status before new/resumed orchestration.
Saved stages are not new consent; native/HTML stages follow independent flags,
not leftover payloads or prose.

In every mode, capture or reuse the delivery goal (`prototype`, `presentation-demo`, `connected-demo`, `pilot`, `production`) and owner timeframe. Persist accepted delivery context in the scenario planning files. Guided execution does not require WSL. Automation remains off unless the owner opts in after a net-time comparison including setup, verification and recovery. Deadlines never weaken required CI, security, environment or deployment gates. See [delivery pacing and tooling](../../../docs/delivery-pacing-and-tooling.md).

Use the proportional [scenario change impact gate](../../../docs/scenario-change-impact-gate.md). Minor maintenance retains accepted planning and uses focused checks without regenerating the full matrix. Scenario deltas update affected contracts and dependent surfaces; preserve native field/security proof before live binding and every mandatory release gate.

## Advanced Discovery Questions

In Advanced Builder and Framework Acceptance, ask and capture all base discovery questions, then complete explicit entity mapping before any build work:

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
12. Should we create a new solution or use an existing one? If existing, what is the exact unique name?
13. Should we create a new publisher prefix or use an existing one? If existing, what is the prefix (e.g. cct, fabrikam)?
14. Standard reused tables (display/logical names)
15. Custom tables to create
16. Standard fields to reuse
17. Custom fields to add
18. Relationships to create
19. Include native dashboards, HTML web resources, both, or none? (native/html/both/none; legacy yes=HTML/no=none; defer leaves unconfirmed)

When reporting is selected, capture critical/high-frequency table logical names and one report mapping per surface: table, surface name, form/dashboard/view type, target placement, required fields, business decision, owner, and validation checklist. Generate `report-mappings.md` and block planning completion if any critical table lacks a mapping. Only a literal none/no reporting choice is an explicit decline; blank/default or disabled discovery is not.

After entity mapping in the detailed modes, also capture:
- Validate the primary entry-point logical name against reused standard tables, planned custom tables, or current retrofit inventory. Give every planned view an explicit `views.json` disposition. For a uniquely planned new custom table, use `adopt-generated-active` when the requested name exactly equals `Active {plural table display name}` and `create-custom` for a distinct business view. Use `explicit-decision-required` for standard, hybrid-standard, shared, preexisting, retrofit, or ambiguous tables; never infer adoption for them. Planning intent does not replace step 60's current-run creation and exact generated metadata proof. Require explicit-decision resolution and authenticated saved-query resolution before app assembly.
- Use only `.wizard-metrics/artifacts/manifest/<normalized-scenario-slug>/` for provenance. Validate scenario, solution, and publisher identity on every manifest read or write; any mismatch stops the stage. Preview cannot create or alter provenance. The legacy global manifest is never trusted automatically and may be copied only through the explicit validated migration helper documented in `docs/wizard-hardening-runbook.md`.
- Top user tasks: persona, task, frequency, entry table/view, expected outcome, owner, and done definition.
- Relationship decisions: cardinality, requiredness, existing/new status, cascade behavior, and supporting task/surface.
- When demo data is enabled: all-created vs selected table scope, resolved tables, per-table counts, scenarios/states, hero records and their demo purpose, relationship distribution, method, and synthetic-data/privacy constraints. Capture rerun evidence, acceptance source tags, retention, and cleanup only in Framework Acceptance.
- If Dataverse Task activities are requested: eligible parent tables, latest/all/selected scope, source-record limit (default 10 for latest), ordering field, and tasks per selected record. Never target every record unless the user explicitly selects all.

Generate `demo-data-plan.json` for approved demo-data planning. This does not authorize or execute Dataverse row creation.

Generate `report-mappings.md` for every run. Report payload and HTML implementation must not begin until the mapping is approved and its table, field, and placement references are validated.

When the `source-control` module is enabled, also inspect the target repository read-only and capture the scenario branch, related issue/spec, checkpoint strategy, validation/CI discovered from that repository, pull request handoff, and merge strategy. Apply `requirements/GithubInstructions_General.md` throughout whatever app or demo the end user is creating. Do not stage, commit, or push during intake.

## Ordered Build Flow

Follow this exact sequence — do not skip validation checkpoints:

| Step | Action | Validation |
|------|--------|------------|
| 0 | Clone repo, open in VS Code, install extensions | Extensions installed via `@recommended` |
| 1 | Start with `/power-platform-wizard-init` in Copilot Chat (primary), then choose mode and chat or terminal intake; default terminal path: `pwsh ./scripts/bootstrap/05-start-wizard.ps1` | Mode-specific discovery and source-control plan captured |
| 2 | **GATE: Complete Spec Kit** (`spec.md`, `plan.md`, `tasks.md`) | All three files exist and are consistent |
| 3 | Generate presenter script: `pwsh ./scripts/bootstrap/06-demo-script-wizard.ps1 -ScenarioSlug <scenario-slug>` | `demo-script.md` exists and matches the scenario story |
| 4 | Optional rehearsal: `pwsh ./scripts/bootstrap/07-demo-dry-run.ps1 -ScenarioSlug <scenario-slug>` | `demo-dry-run.md` captures rehearsal notes |
| 5 | Check prerequisites: `pwsh ./scripts/bootstrap/00-prereq-check.ps1` | All tools show PASS |
| 6 | Authenticate: `pwsh ./scripts/bootstrap/10-auth-connect.ps1` | `az account show` + `pac auth list` both return profile |
| 6.5 | **Validate solution + prefix** (`10-auth-connect.ps1` does this automatically) | Existing solution confirmed via `solutions?$filter=uniquename eq '<name>'`; existing prefix confirmed via `publishers?$filter=customizationprefix eq '<prefix>'`. Stop and fix if either is missing before running scripts 20–60. |
| 7 | Add payloads (`payloads/table-*.json`, `columns-*.json`, `relationships-*.json`) | Files present |
| 8 | Build in order (scripts 20–60, plus optional 65 if Q19=yes) | Each script exits with zero failed count |
| 9 | Verify in Maker portal | Tables, forms, views visible in target solution |
| 10 | Export + unpack → validated final commit → approved push/PR handoff → pack → import | See Solution Lifecycle below |
| 11 | Document in `docs/build-log.md` | Teammate can rerun the process |

## Build Scripts (Run in Order)

```powershell
pwsh ./scripts/bootstrap/20-build-tables.ps1
pwsh ./scripts/bootstrap/30-build-columns.ps1
pwsh ./scripts/bootstrap/40-build-relationships.ps1
pwsh ./scripts/bootstrap/50-add-to-solution.ps1
pwsh ./scripts/bootstrap/55-build-business-process-flows.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/60-build-forms-views.ps1
# Run when reporting-*.json exists
pwsh ./scripts/bootstrap/64-build-charts-dashboard.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/62-build-app-module.ps1 -ScenarioSlug <scenario-slug>
# Run only if Q19 answer was yes
pwsh ./scripts/bootstrap/65-build-web-resources.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/50-add-to-solution.ps1 -ScenarioSlug <scenario-slug> -InventoryOnly -EnforceExportGate
pwsh ./scripts/bootstrap/66-seed-synthetic-data.ps1 -ScenarioSlug <scenario-slug>
pwsh ./scripts/bootstrap/85-verify-idempotency.ps1 -ScenarioSlug <scenario-slug> -Phase CaptureBaseline
# Rerun idempotent experience/data stages and the final membership gate
pwsh ./scripts/bootstrap/85-verify-idempotency.ps1 -ScenarioSlug <scenario-slug> -Phase Verify
pwsh ./scripts/bootstrap/95-export-unmanaged-solution.ps1 -ScenarioSlug <scenario-slug> -SolutionUniqueName <solution-name>
```

All scripts are idempotent — safe to rerun after fixing failures.

Prefer `pwsh ./scripts/bootstrap/90-run-build.ps1 -ScenarioSlug <scenario-slug> -Mode <Preview|Apply>` for the complete ordered run. A planned BPF generates a designer handoff; author the initial definition through Power Apps. Script 55 validates, activates, adds, and links the existing category-4 process rather than fabricating workflow definition metadata. Do not export while the final solution membership gate fails.

Native charts/dashboard and HTML web resources are separate capabilities. Framework Acceptance uses scenario-owned reporting/data payloads, a controlled second pass proving stable IDs and zero duplicates, and unmanaged export plus local unpack/inspection. Never import the Framework Acceptance export.

Script 65 generates 3 Dynamics-blue HTML reports (agent performance, supervisor oversight, executive KPI) from scenario design files and adds them to the solution as web resources. It skips silently when reports are disabled.

Form-building instruction for agents:

"Build starter forms from columns payloads, place the primary field plus payload fields, use display labels from payload metadata, patch existing Starter Main Form on reruns, skip non-starter Main forms, publish customizations, and print created/updated/skipped/failure counts."

## Solution Lifecycle

```powershell
# Export unmanaged
pac solution export --name "<SolutionName>" --path "./out/<SolutionName>_unmanaged.zip" --managed false

# Unpack to source files (Git-friendly)
pac solution unpack --zipfile "./out/<SolutionName>_unmanaged.zip" --folder "./solutions/<SolutionName>" --packagetype Unmanaged

# Pack back to zip for normal ALM workflows only, not Framework Acceptance
pac solution pack --zipfile "./out/<SolutionName>_unmanaged_new.zip" --folder "./solutions/<SolutionName>" --packagetype Unmanaged

# Import to target environment for normal ALM workflows only, never Framework Acceptance
pac solution import --path "./out/<SolutionName>_unmanaged_new.zip"
```

## VS Code Chat Entry Points

```
/power-platform-wizard-init
/power-platform-demo-wizard Create a Dynamics 365 Customer Service demo for case triage
Walk me through this repo like a beginner wizard
Ask me the discovery questions one at a time and help me write spec.md, plan.md, and tasks.md
```

The shared Copilot skill is the primary entry point. It selects chat or terminal intake, enforces the planning gate, and can monitor progress from existing telemetry. Direct chat and terminal wizard paths remain supported.

Source control follows the generated scenario, not just maintenance of this starter repository. Use coherent planning, metadata, experience, validation, and final unpacked-solution checkpoints. Before each commit, inspect status/diff, run applicable discovered validation and stage explicit files. Commit and push each require explicit permission; reuse valid scoped permission already provided and ask only for missing scope under the authorization and execution policy. Verify the remote commit after push.

Available entry points:
- `.github/skills/power-platform-wizard-init/SKILL.md` — primary shared Copilot skill
- `.github/copilot-instructions.md` — repo-wide chat behavior
- `.github/prompts/power-platform-demo-wizard.prompt.md` — slash prompt
- `pwsh ./scripts/bootstrap/05-start-wizard.ps1` — terminal wizard
- `docs/wizard-walkthrough.html` — visual, end-to-end walkthrough

Post-wizard demo helpers:
- `pwsh ./scripts/bootstrap/06-demo-script-wizard.ps1 -ScenarioSlug <scenario-slug>` — generate a single reviewable demo script
- `pwsh ./scripts/bootstrap/07-demo-dry-run.ps1 -ScenarioSlug <scenario-slug>` — rehearse the script and capture edits

Note:
- `01-install-skills.ps1` installs this skill to your local Claude skills folder.
- It does not install a missing wizard runtime into another repository.
- Skill availability depends on Claude session behavior and invocation context.

## Auth Flags

```powershell
# No browser / remote machine
pwsh ./scripts/bootstrap/10-auth-connect.ps1 -UseDeviceCode

# Service principal / CI
pwsh ./scripts/bootstrap/10-auth-connect.ps1 -ServicePrincipal
```

## Standard vs Custom Tables

**See**: `docs/standard-dataverse-tables.md` for full reference (70+ standard tables across all modules).

### Why separate them?

**Standard (out-of-box) tables** like Contact, Account, Case, Incident, Product, etc. exist in every environment:
- ✅ Reuse them—they're already there with standard fields
- ✅ Dynamics workflows expect them
- ✅ Activities, notes, and connections work automatically
- ❌ Can't delete or heavily modify in managed solutions

**Custom tables** are app-specific:
- ✅ Full control over schema
- ✅ Isolated from standard CRM data
- ✅ Packagable in managed solutions
- ❌ Require your publisher prefix

### Planning-driven standard/custom handling

1. **Question 6**: "What data tables or entities are needed?" — list all (e.g., "Contact, Case, Inspection")
2. **Question 6b**: "Use standard tables, custom tables, or both?" — choose strategy
3. **Explicit mapping block** in planning artifacts: standard reused tables, custom tables to create, standard fields reused, custom fields to add, relationships
4. **Payload gate**: do not generate payloads until the explicit mapping block is complete and approved
5. **Script 20** (`20-build-tables.ps1`): creates only entities present in table payloads; standard entities must not be in table payloads

**Example**: If you list "Contact, Case, Incident, Product, Inspection" and choose "both":
- ✅ Contact -> `contact` (reused, not in table payloads)
- ✅ Case/Incident -> `incident` (reused, not in table payloads)
- ✅ Product -> `product` (reused, not in table payloads)
- ✅ Inspection -> `<prefix>_inspection` (custom, included in table payloads)

## Common Mistakes

| Symptom | Cause | Fix |
|---------|-------|-----|
| Build scripts run before Spec Kit | Skipped the gate | Complete `spec.md`, `plan.md`, `tasks.md` first |
| 401 on every API call | Token resource URL mismatch | Rerun `10-auth-connect.ps1` — no trailing slash on env URL |
| Token works then stops mid-run | Token expired (60–90 min) | Rerun `10-auth-connect.ps1` to refresh |
| `pac` not found | CLI not installed | `winget install Microsoft.PowerPlatformCLI`, restart terminal |
| Solution not found in script 50 | Solution doesn't exist yet | Create solution in Maker portal first, then rerun |
| Wrong tenant at login | Multiple tenants | Pass `-tenantId` or rerun auth with explicit tenant |
| Script fails midway | Any error | Scripts are idempotent — fix issue and rerun same script |
| `.env.ps1` accidentally committed | `.gitignore` bypassed | Keep `.gitignore` unchanged; verify with `git status` before commit |
| Script 50 fails: solution not found | Solution was never created or wrong name entered | Wizard now asks new-vs-existing at question 12; `10-auth-connect.ps1` validates via API before writing `.env.ps1` |
| Wrong or missing publisher prefix | Prefix not confirmed at setup; reused prefix from a different project | Wizard now asks new-vs-existing at question 13; `10-auth-connect.ps1` validates prefix via `publishers` API before saving `.env.ps1` |
| Script 20 tries to create Contact or Case | Misidentified tables; assumed custom when they're standard | Before running script 20, verify `tasks.md` lists which tables are standard (skip) vs custom (create); use `docs/standard-dataverse-tables.md` as reference |

## Required Tools

```powershell
winget install Microsoft.PowerShell
winget install Microsoft.AzureCLI
winget install Microsoft.PowerPlatformCLI
winget install Git.Git
# Verify all installed:
pwsh --version; az --version; pac --version; git --version; code --version
```
