# Coworker Quick Start

This is the single consumer entry point for new applications, existing-app
repairs, and returning installations. Follow [onboarding](onboarding.md) for
the authoritative bootstrap order. Dataverse is the application's data platform;
PAC CLI is the Power Platform command-line tool. A solution groups components.

## Release status and version selection

**No official installable framework release is currently available.** The
proposed Starter `0.1.0-rc.2` is a source-evaluation candidate, paired with the
separately versioned Automation `0.2.2rc2` candidate. The release descriptor
still says development/unknown and has no approved publisher policy.
Do not treat `main`, an old review branch, a copied skill, or an Automation
package version as an authenticated Starter release.

Use the reviewed full commit supplied in the
[current consolidation handoff](release-consolidation.md#canonical-consumer-readiness-consolidation).
You do not need historical branch names or internal workstream IDs. If you
need a stable installation into an application repository now, stop: the
official installer/update and publisher gates are not implemented/approved.
The following is explicit source evaluation, not a bypass of those gates.

### Obtain the reviewed source without changing an old installation

Choose a new, unused folder. Substitute the approved full 40-character commit
from the review handoff, not a moving branch name:

```powershell
$approvedStarterCommit = 'REPLACE_WITH_APPROVED_FULL_STARTER_SHA'
if ($approvedStarterCommit -notmatch '^[0-9a-f]{40}$') {
    throw 'Select the reviewed full Starter commit before cloning.'
}
git clone --no-checkout https://github.com/bradlaw76/power-platform-vscode-starter.git C:\Wizard\starter-candidate
if ($LASTEXITCODE -ne 0) { throw 'Clone failed; do not continue.' }
git -C C:\Wizard\starter-candidate checkout --detach $approvedStarterCommit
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
and wait for the supported installation path.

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
| PAC CLI | Current Microsoft-supported release | `pac --version` |
| Azure CLI | Current supported release | `az --version` |
| Git | Current supported release | `git --version` |

The prerequisite check is authoritative for the local workstation. Dataverse integration remains environment-specific and must be verified in an authorized disposable development environment.
