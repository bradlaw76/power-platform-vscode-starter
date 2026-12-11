# Coworker Quick Start

This is the single consumer entry point for new applications, existing-app
repairs, and returning installations. Follow [onboarding](onboarding.md) for
the authoritative bootstrap order. Dataverse is the application's data platform;
PAC CLI is the Power Platform command-line tool. A solution groups components.

## Resume an existing demo now: source evaluation

**Supported for local discovery and planning; not an installation or upgrade.**
You do not need the unfinished official updater or optional Automation package
for this path. Keep your demo and its older framework files unchanged. Use a
separate full source checkout for the newer planning tools.

### Start with one Copilot conversation

1. Open your **existing application folder** in VS Code.
2. Open GitHub Copilot in an agent-capable mode. Review any native workspace
   trust or external-folder permission yourself; never disable those controls.
3. Paste the [complete onboarding prompt](#copy-ready-copilot-prompt) below.
4. Answer only the material business, technical and authorization questions.

Copilot can prepare the external backup, obtain the pinned canonical source,
check prerequisites, inspect your existing work and prepare a prioritized plan.
You do not need to clone the framework manually or know its maintenance history.
Supported tool access and your local permissions are still required; an agent
must report a blocked step rather than claim it completed.

**Reproducible canonical source baseline:** Starter main commit
`d0b20f5f18aa36e6005f45022fd4dea4d5ddd8d1`, paired when needed with optional
Automation main `4cfadd3b10f31910d1d0d1e855f745af7a08c85f`. The Starter source
evaluation passed 34 assertions at this exact main commit. Resulting-main
[Starter validation](https://github.com/bradlaw76/power-platform-vscode-starter/actions/runs/48810325611)
and [optional Automation validation](https://github.com/bradlaw76/Power-Platform-vs-code-starter-automation-pipeline/actions/runs/48810312408)
are separate from native Copilot or stable-release acceptance. Later
documentation-only commits may reference this tested baseline without changing
its executable capabilities. A moving main tip is not automatically verified.

**Backup disclaimer:** backup preparation reduces risk; it is not a guarantee of
complete recovery. A Git bundle omits dirty, untracked and ignored files and may
retain historical secrets. Selected-file copies omit anything not selected.
Record exclusions, unresolved sensitivity and the actual recovery rehearsal.
Do not upload backups or copy credentials. Ask before making a history bundle
if its sensitive-content/storage scope is uncertain. Never rehearse recovery
over the working application.

### What the agent will do

The following details explain the same conversation, not additional mandatory
manual setup steps:

1. **Access and select:** the agent uses the canonical repository URL and tested
   main source pin above. The equivalent manual clone/pin commands are in
   [obtain the source](#obtain-the-selected-source-without-changing-an-old-installation).
   Source selection is not publisher verification or a release.
2. **Open your demo:** open your existing application folder in VS Code, not
   the framework folder. Keep its custom instructions and working changes.
   The natural-language prompt below explicitly points Copilot at the separate
   runtime; an external skill is not automatically installed as a slash command.
   A newly opened folder may be in **Restricted Mode**, which disables Copilot.
   Respect that boundary: the operator must review native workspace trust for
   the intended folder and any external-file permissions. Do not automatically
   trust a parent directory or disable trust/security settings. If Copilot
   remains disabled, native chat acceptance is blocked; terminal source planning
   is separate, not evidence that the chat restriction was resolved.
3. **Record the baseline:** inspect local instructions, Git branch/HEAD/status,
   any actual prior source receipt or saved startup source SHA, and existing
   profile/contract versions. Your application's Git HEAD and a profile version
   do not establish its framework source SHA. If that baseline cannot be proven,
   report **unknown**; read-only evaluation can continue, but an in-place upgrade
   cannot be inferred. Compare known old/new framework commits and owned files
   when available; retain customized/unknown files as conflicts, never overwrite.
4. **Preserve and inspect:** make a verified local backup outside the app:
   committed Git history plus selected current instructions, configuration,
   planning, solution source and untracked work. Record hashes and exclusions;
   verify recovery into a new directory, never restore over the working app.
   Do not copy credentials or upload this backup. A Git bundle alone omits dirty,
   untracked and ignored files; report incomplete backup coverage explicitly.
   Inspect local solution exports, forms/views/flows, accepted specs and open
   tasks. Local files are not proof of current deployed Dataverse state.
5. **Use the separate source:** run these from any terminal, substituting your
   confirmed runtime path. PowerShell 7 and Python 3.10+ must be available.

   ```powershell
   $runtime = 'C:\Wizard\starter-candidate'
   pwsh "$runtime\scripts\bootstrap\04-check-wizard-update.ps1" -Action Status -AsJson
   pwsh "$runtime\scripts\bootstrap\12-check-wizard-capabilities.ps1" `
       -RepoRoot $runtime -PlanningWorkspaceRoot $runtime -RequireNativeBuild
   # Optional guided terminal intake, after current-state discovery:
   pwsh "$runtime\scripts\bootstrap\05-start-wizard.ps1" -Retrofit -WorkspaceRoot $runtime
   ```

   Both roots in that preflight intentionally select the full source checkout,
   **not the application**. Do not initialize instructions or install runtime
   files in your demo. A missing runtime dependency blocks the affected command,
   not independent read-only examination. No WSL or Automation is required.
6. **Plan only the remaining work:** use a new scenario slug in the runtime.
   Preserve existing solution/publisher/native IDs and accepted application
   requirements. Outputs go to the runtime's `specs/<new-slug>/` and planning
   defaults to its `.env.ps1`, not your application. Use a fresh evaluation
   checkout if it already has credentials/defaults. For local-only intake enter
   `not selected - local planning only` when an environment is requested.
   Its source-control preflight describes the runtime checkout; separately record
   your application's source-control facts and do not confuse the two.
7. **Resume safely:** review the current-state specification, remaining-work
   plan and tasks against your demo. Prioritize a small repair with dependencies
   and acceptance criteria. Propose exact future app changes and their backup/
   recovery scope; do not copy all generated files or start a replacement app.
   This evaluation does not authorize implementation, authentication or live
   Dataverse writes. Keep official Update/Apply disabled.

### Copy-ready Copilot prompt

Paste this unchanged into Copilot Agent in your existing application's folder:

```text
Help me resume this existing Power Platform application, not create a replacement.
Use local discovery and retrofit planning from the canonical framework source:
https://github.com/bradlaw76/power-platform-vscode-starter.git
Validated main source pin: d0b20f5f18aa36e6005f45022fd4dea4d5ddd8d1.

You may inspect this application read-only and create a NEW separate local
evaluation folder, selected-file backup and recovery rehearsal outside it.
Do not change my application, its instructions/configuration, Git branch/index/
working changes, accepted plans, solution/publisher/native IDs, or credentials.
Do not install/update framework files into the app, authenticate, run build/Apply,
commit, push, upload source/backups, or modify any Power Platform environment.
Respect workspace trust, external-file permissions, repository security and
licensing boundaries. Ask me when material uncertainty arises; do not guess,
silently install dependencies, enable optional integrations or bypass controls.

1. Confirm the application root and read its applicable existing instructions.
   Record its Git root/branch/HEAD/status using read-only Git with optional
   locks disabled. Identify any real old framework receipt/source SHA; if not
   provable say unknown, not the app HEAD or profile version. Inspect selected
   existing source/plans and active-writer conflicts without exposing secrets.

2. Prepare and verify an external LOCAL backup before future app changes.
   Explain that backups are not guaranteed complete: Git history alone omits
   dirty/untracked/ignored files; selected copies omit unselected files.
   Select relevant current configuration/instructions/plans/solution source
   and dirty/untracked work; exclude credentials, auth stores and suspected
   secret files. Do not follow symlinks/reparse points or copy nested Git roots.
   A Git bundle retains complete selected history and may include past secrets:
   if sensitivity or storage permission is uncertain, ask before bundling it.
   Record hashes, coverage and exclusions. Verify any bundle and rehearse
   selected-file recovery into another NEW directory, never over this app.
   Report partial coverage honestly; never claim an untested full recovery.

3. Automatically obtain source in a NEW non-overlapping runtime folder outside
   this app, using Git from the URL above, branch main, with no initial checkout.
   Disable hooks for these Git operations; do not run submodules or source code
   before verifying selection. Check every exit code. Verify that the exact pin
   is reachable from fetched origin/main, check it out detached, verify HEAD
   equals the full pin and the clone is clean. Do not overwrite/reuse an old
   installation, reset user work, select a newer unvalidated tip, or fabricate
   publisher verification. Record the runtime path and SHA separately from app
   identity. If the pin is unavailable/not on main, stop the affected path.

4. Read the selected runtime's AGENTS.md, canonical execution policy,
   .github/skills/power-platform-wizard-init/SKILL.md and
   docs/coworker-quickstart.md. Use its separate-source evaluation details;
   manual clone instructions do not need repeating after step 3.
   Validate Git, PowerShell 7 and Python 3.10+ without silently installing them.
   Run the runtime's 05-start-wizard.ps1 -VersionOnly,
   04-check-wizard-update.ps1 -Action Status -AsJson, and
   12-check-wizard-capabilities.ps1 -RepoRoot <runtime>
     -PlanningWorkspaceRoot <runtime> -RequireNativeBuild.
   These paths must select the external full runtime, NEVER this application.
   Basic source planning needs neither optional Automation nor PAC/Azure login.
   Missing dependencies block affected commands, not independent source reading.
   Official installation, executable updates and consumer Apply stay disabled.

5. Discover the current application from local evidence: tables, fields,
   relationships, forms, views, flows, app navigation, existing specs/tasks,
   unfinished work, intended users/outcomes and known defects. Preserve
   native identities and accepted decisions. Local exports/prose are not proof
   of current deployed state. Identify compatible improvements, dependencies,
   customization conflicts and gaps without inferring an in-place upgrade.
   Ask concise clarifying questions only for material missing facts, including
   business direction, architecture and future implementation authorization.

6. Create a NEW evaluation scenario ONLY under the runtime's specs directory:
   current-state spec.md, remaining-work plan.md, prioritized tasks.md and
   required related planning contracts. Do not auto-approve semantic/report
   decisions. If guided intake is useful, run external
   05-start-wizard.ps1 -Retrofit -WorkspaceRoot <runtime>; never target the app.
   Use a fresh credential-free runtime and "not selected - local planning only"
   for an unselected environment. Distinguish runtime Git intake from app Git.

7. Verify my application files and Git state remain unchanged. Summarize backup
   coverage/recovery evidence, app/runtime identities, observed versus unknown
   state, ready improvements and blocked dependencies. Recommend the smallest
   safe next implementation slice with acceptance criteria and recovery scope.
   STOP at the plan: obtain my explicit scoped authorization before app edits,
   build/authentication or live work. Never claim native/deployed acceptance
   from local tests, documentation or an SDK conversation.
```

Acceptance covers an independent full source checkout, greenfield and retrofit
terminal planning, an incompatible legacy consumer profile, preserved custom
instructions/settings/dirty and untracked work, external backup recovery and a
missing-dependency failure followed by source recovery. Actual Copilot acceptance
is recorded separately in the existing release handoff; do not infer it from
these terminal checks.

A real VS Code-hosted Copilot SDK peer chat also inspected the existing app,
explicitly discovered its custom instruction, ran the selected runtime's
offline checks and produced a current-state specification and remaining-work
plan/tasks in the separate runtime. Application bytes/mtimes and Git index/
branch/dirty state remained unchanged. This does **not** prove automatic
instruction loading or a fresh independent first-party Copilot Chat installation:
the separately opened native consumer window was in Restricted Mode with
Copilot disabled. Trust controls were not changed or bypassed.

## Release status and version selection

**No official installable framework release is currently available.** The
proposed Starter `0.1.0-rc.2` is a source-evaluation candidate, paired with the
separately versioned Automation `0.2.2rc2` candidate. The release descriptor
still says development/unknown and has no approved publisher policy.
Do not treat `main`, an old review branch, a copied skill, or an Automation
package version as an authenticated Starter release.

Canonical `main` contains the integrated source improvements. The pinned main
baseline above is reproducible and is not an authenticated stable release.
The [source-integration handoff](release-consolidation.md#canonical-main-integration-and-onboarding)
records exact integration and validation evidence; developers need no historical
branch names or internal workstream IDs. If you
need a stable installation into an application repository now, stop: the
official installer/update and publisher gates are not implemented/approved.
The following is explicit source evaluation, not a bypass of those gates.

### Obtain the selected source without changing an old installation

This is the optional manual equivalent of the Copilot prompt, not a prerequisite
for it. Choose a new, unused folder and retain the exact tested main source pin:

```powershell
$approvedStarterCommit = 'd0b20f5f18aa36e6005f45022fd4dea4d5ddd8d1'
if ($approvedStarterCommit -notmatch '^[0-9a-f]{40}$') {
    throw 'Select the reviewed full Starter commit before cloning.'
}
git -c core.hooksPath=NUL clone --no-checkout --branch main --single-branch https://github.com/bradlaw76/power-platform-vscode-starter.git C:\Wizard\starter-candidate
if ($LASTEXITCODE -ne 0) { throw 'Clone failed; do not continue.' }
git -C C:\Wizard\starter-candidate merge-base --is-ancestor $approvedStarterCommit origin/main
if ($LASTEXITCODE -ne 0) { throw 'Source pin is not on canonical main; do not continue.' }
git -c core.hooksPath=NUL -C C:\Wizard\starter-candidate checkout --detach $approvedStarterCommit
if ($LASTEXITCODE -ne 0) { throw 'Reviewed source unavailable; do not continue.' }
git -C C:\Wizard\starter-candidate rev-parse HEAD
code --new-window C:\Wizard\starter-candidate
```

Compare the printed commit to the approved commit. Retain the old installation
and consumer-specific configuration. Never clone over it, reset its changes,
copy another person's credentials, or enable hooks implicitly.

## Local setup

1. Open the reviewed source root in VS Code. Keep existing application repositories separate.
2. Install the extensions recommended by VS Code.
3. From PowerShell 7, run:

```powershell
pwsh ./scripts/bootstrap/00-prereq-check.ps1
```

The check requires Git, VS Code, PowerShell 7 or later, Azure CLI, and Power Platform CLI (PAC CLI). It may write ignored telemetry under `.wizard-metrics/`; it does not authenticate or mutate Dataverse.
Planning capability validation also requires **Python 3.10 or later**, callable
as `python`. The prerequisite script does not currently check it. Verify
`python --version` before continuing; use the interpreter approved for your
workstation rather than silently installing or substituting one. The separately
versioned Automation package is optional for basic guided planning, not bundled
with Starter. Automation `0.2.2rc2` requires Python 3.11 or later; its optional
browser path additionally requires the separately approved Playwright dependency
and browser installation. Do not infer either from a copied Starter archive.

Check source identity and required runtime assets from that source root:

```powershell
pwsh .\scripts\bootstrap\05-start-wizard.ps1 -VersionOnly
pwsh .\scripts\bootstrap\04-check-wizard-update.ps1 -Action Status -AsJson
pwsh .\scripts\bootstrap\12-check-wizard-capabilities.ps1 -RequireNativeBuild
```

`SOURCE READY` is source validation, not deployment permission or proof of a
released installation. A missing dependency blocks the affected path; do not
silently install or substitute a different runtime.

## Choose new development or existing-app repair

In Copilot Chat, enter:

```text
/power-platform-wizard-init
```

Use the natural-language equivalent `Start the Power Platform wizard in this repository.`
if slash commands are unavailable. Continue that same conversation, not a second
wizard. Confirm the runtime and application workspace separately.

- **New app:** describe the outcome and user tasks. Complete requirements,
  architecture and task planning before implementation. Use a new scenario slug,
  not the included synthetic sample's identity.
- **Existing app:** say: "This is an existing model-driven app. Inventory what
  exists, preserve working functionality and native component IDs, and plan
  only the remaining repairs. Do not create a replacement app or solution."
  Supply the current solution/app identity, existing components/dependencies,
  symptoms, expected outcomes and preserved functionality. Reuse accepted
  planning for routine corrections; reconcile affected contracts for material
  architecture, semantic or scope changes. Do not claim automatic discovery
  from local documents alone or convert a reused component into a new one.
- **Existing framework:** inspect identity/status first. Use the reviewed
  [instruction migration](wizard-updates.md#local-instruction-inheritance-and-migration)
  for instruction-only changes. Preview exact diffs, retain backups, preserve
  custom security text and reject incompatible/unknown ownership. This does not
  update executable runtime files.

Review the scenario's `spec.md`, `plan.md`, `tasks.md`, `report-mappings.md` and
explicit semantic field decisions as applicable. Existing wrong-type columns
require an approved migration; never delete/recreate them as a routine repair.

### Independent application repositories

The existing initializer can install **instructions only**:

```powershell
pwsh C:\Wizard\starter-candidate\scripts\bootstrap\05-start-wizard.ps1 `
    -WorkspaceRoot C:\Projects\my-app -InitializeInstructionsOnly
```

It preserves existing instructions instead of overwriting them. This is not a
complete runtime installation. A bare consumer repository still fails planning
preflight without compatible profile/guides/payload layout and runtime closure.
Do not copy the full framework into an existing app, fabricate installation
receipts, or relax preflight to make this appear successful. An existing complete
reviewed planning/runtime layout can continue; otherwise retain the diagnostics
for an eventual installation. For read-only discovery/planning now, use the
separate-source evaluation path above; do not block it on official distribution.

Candidate maintainers can construct a deterministic archive through the existing
[distribution generator](wizard-release-readiness.md#reproducible-candidate-archives).
Its hashes establish exact source bytes, not an approved publisher. Do not
extract it over an application repository or treat it as the missing installer.

## Preview and select the target

Only from a complete, verified layout with applicable planning gates satisfied:

Run a credential-free preview:

```powershell
pwsh ./scripts/bootstrap/90-run-build.ps1 -ScenarioSlug <scenario-slug> -Mode Preview
```

Preview must complete before authentication. It plans mutating stages and runs only supported read-only/local validation paths.

Before any environment-changing action, select the exact Environment URL,
tenant/environment identity, solution and components. Inspect the selected PAC
authentication profile; an existing login is not target selection or permission.
Keep development, test, demonstration and production distinct. Do not infer the
target from a friendly name, default profile or another project's saved state.

## Apply only within explicit authority

Use an authorized nonproduction environment, preferably a sandbox copy for
existing-app repairs. Preserve a verified recovery point and existing data.
For retrofit, explicitly confirm whether the existing solution is reused; do
not default to a replacement solution. Reuse valid authorization only for its
unchanged approved target, operations, components, effects and validity.

```powershell
pwsh ./scripts/bootstrap/10-auth-connect.ps1
```

Have the wizard present the exact scoped Apply command after the target, repair
plan, required approvals and recovery are verified. No Apply is authorized by
these instructions. Failed membership, semantic, consent or target checks stop
affected operations. A Business Process Flow definition must first be authored
in the Power Apps designer; the script handles the existing supported definition.

Verify the review app opens at the planned entry table/view and inspect `.wizard-metrics/artifacts/solution/solution-membership-report.md`. Export is allowed only when its gate passes. Then follow [onboarding.md](onboarding.md) for export, unpack, validation, explicit staging, review, commit approval, and separate push approval.

For repair acceptance, execute the original broken user task and regression
tasks as the intended user; preserve existing records, relationships and forms.
Report source, tests, deployment and live acceptance separately. Synthetic
fixtures cannot prove a real environment or agent conversation works.

## Repeatable updates and recovery

Preserve the previous source pin, external Automation environment, application
configuration and transaction backups. Evaluate a new reviewed source in a
separate folder and rerun identity/capability and functional checks before
switching. Official runtime/consumer-copy Apply remains blocked. Only the
supported instruction transaction may update its reviewed instruction subset;
changed inputs, customizations or active writers must be reconciled, not forced.
See [update and rollback limits](wizard-updates.md).

## Compatibility

| Tool | Supported baseline | Verification |
| --- | --- | --- |
| VS Code | Current supported release | `code --version` |
| PowerShell | 7 or later | `pwsh --version` |
| Python | 3.10 or later, available as `python` | `python --version` plus capability preflight |
| PAC CLI | Current Microsoft-supported release | `pac --version` |
| Azure CLI | Current supported release | `az --version` |
| Git | Current supported release | `git --version` |

The prerequisite check is authoritative for the local workstation. Dataverse integration remains environment-specific and must be verified in an authorized disposable development environment.
