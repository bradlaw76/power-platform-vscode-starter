<#
=============================================================================
COMPONENT:    Start Wizard
FILE:         scripts/bootstrap/05-start-wizard.ps1
VERSION:      0.10.1
AUTHOR:       Power Platform VS Code Starter
LAST UPDATED: 2026-12-10
ENVIRONMENT:  PowerShell 7 | VS Code | Power Platform Planning Workflow

-----------------------------------------------------------------------------
OVERVIEW
-----------------------------------------------------------------------------
Runs the interactive discovery wizard that captures scenario answers and
scaffolds scenario-level planning artifacts before any build scripts run.

-----------------------------------------------------------------------------
ARCHITECTURE
-----------------------------------------------------------------------------
- Role:            bootstrap step
- Inputs:          user discovery answers and scenario slug information
- Outputs:         answers.md, spec.md, plan.md, and tasks.md artifacts
- Dependencies:    repo planning conventions and helper telemetry script
- Side Effects:    writes planning files under specs/<scenario-slug>

-----------------------------------------------------------------------------
PREREQUISITES
-----------------------------------------------------------------------------
1. Run after the user is ready to answer discovery questions.
2. Use the repo's planning-first workflow from docs/onboarding.md.

-----------------------------------------------------------------------------
TEST CASES
-----------------------------------------------------------------------------
✔ New scenarios produce planning artifacts in the expected folder.
✔ Retrofit scenarios capture current state before remaining work.
✔ Source-control intake is read-only and persists scenario lifecycle decisions.

-----------------------------------------------------------------------------
CHANGELOG
-----------------------------------------------------------------------------
v0.1.0  2026-07-19  Added PowerShell-adapted SpeckKit component header.
v0.2.0  2026-08-09  Added profile-driven source-control preflight and planning.
v0.3.0  2026-08-10  Added standalone model-driven app architecture intake.
v0.4.0  2026-08-18  Added report scoping, mapping artifact, and critical-table gate.
v0.5.0  2026-08-18  Added entry-table resolution and landing-view action planning.
v0.6.0  2026-08-26  Added Demo, Advanced, and Framework Acceptance modes.
v0.7.0  2026-08-28  Added safe generated Active-view disposition planning.
v0.8.0  2026-11-22  Preserve accepted native tables and opt-in framework handoff.
v0.8.1  2026-11-22  Gate accepted table coverage and relationship semantics.
v0.9.0  2026-11-23  Show nonblocking offline H009 version status before intake.
v0.10.0 2026-11-24  Capture reporting consent in the consolidated recommendation.
v0.10.1 2026-12-10  Route bare retrofit to current-state intake; reject Demo retrofit.

-----------------------------------------------------------------------------
NON-NEGOTIABLES
-----------------------------------------------------------------------------
- Do not bypass the planning gate before implementation scripts.
- Keep discovery outputs aligned with repo docs and prompts.
- Update this header when the step contract materially changes.
=============================================================================
#>

<#
.SYNOPSIS
    Runs an interactive repository wizard for a new Power Platform or Dynamics
    365 demo/app idea and scaffolds Spec Kit starter files.

.DESCRIPTION
    Prompts the user with discovery questions, captures answers, and writes
    starter `spec.md`, `plan.md`, `tasks.md`, and `answers.md` files to a
    scenario folder under `specs/<scenario-slug>/`.

    If generated files already exist for the chosen scenario, the script prompts
    before overwriting unless -Force is used.

    Use -Retrofit when the user already has a partial implementation. The script
    will ask for current state (what is already built) and use that as the basis
    for `spec.md`, with `plan.md` capturing only the remaining work.

    This script does not authenticate or create Dataverse artifacts. It is the
    planning step that should happen before `10-auth-connect.ps1` and scripts
    `20`-`60` when starting a new idea.

.PARAMETER Force
    Overwrite existing generated files without prompting.

.PARAMETER Retrofit
    Use mid-project retrofit mode. Asks for current state instead of greenfield
    discovery, and generates spec.md reflecting what exists plus plan.md for
    remaining work. Selects advanced-builder when Mode is omitted; explicit
    demo-builder is rejected because it cannot capture existing solution identity.

.PARAMETER Mode
    Selects discovery depth. Demo Builder uses eight questions and one confirmation. Advanced
    Builder exposes technical controls. Framework Acceptance adds explicit
    environment safety, isolation, rerun, retention, cleanup, and evidence
    controls.

.PARAMETER AnswersFile
    Optional JSON file containing an ordered array of answers for unattended
    acceptance testing.

.PARAMETER WorkspaceRoot
    Optional repository root used for isolated acceptance testing. Defaults to
    the repository containing this script.

.EXAMPLE
    pwsh ./scripts/bootstrap/05-start-wizard.ps1

.EXAMPLE
    pwsh ./scripts/bootstrap/05-start-wizard.ps1 -Force

.EXAMPLE
    pwsh ./scripts/bootstrap/05-start-wizard.ps1 -Mode advanced-builder -Retrofit
.PARAMETER ApplicationProfile
    Optional explicit profile, including new-dynamics-365-app. Does not add a
    Demo Builder question; detailed modes otherwise use their existing A0 prompt.

.PARAMETER RequirementsMaterialsFile
    Optional schema-validated JSON review notes. No source documents, images or
    URLs are fetched. Notes do not approve architecture or deployment.

.PARAMETER RequirementsCoveragePath
    Original confirmed outcomes, real task excerpts and functional criteria
    from the existing consolidated confirmation. No additional discovery or
    native approval is inferred. Documentary hashes are bound after generation.
#>

param(
    [switch]$Force,
    [switch]$Retrofit,
    [ValidateSet('demo-builder', 'advanced-builder', 'framework-acceptance')]
    [string]$Mode = 'demo-builder',
    [string]$AnswersFile,
    [string]$WorkspaceRoot,
    [switch]$InitializeInstructionsOnly,
    [string]$DeliveryGoal = '',
    [string]$DeliveryTimeframe = '',
    [string]$AcceptedContractPath,
    [string]$FrameworkRuntimeWorkspace,
    [string]$FrameworkPythonExecutable = 'python',
    [switch]$EnableFrameworkSpecKitSync,
    [ValidateSet('standalone-model-driven', 'new-dynamics-365-app', 'dynamics-sales-extension', 'dynamics-customer-service-extension', 'dynamics-field-service-extension', 'generic-dataverse-solution')]
    [string]$ApplicationProfile,
    [string]$RequirementsMaterialsFile,
    [string]$RequirementsCoveragePath,
    [switch]$VersionOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
if ($Retrofit -and $Mode -eq 'demo-builder') {
    if ($PSBoundParameters.ContainsKey('Mode')) {
        throw 'Retrofit requires advanced-builder or framework-acceptance; Demo Builder cannot capture existing solution identity.'
    }
    $Mode = 'advanced-builder'
}
$runtimeRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
try {
    . (Join-Path $PSScriptRoot 'helpers/wizard-version.ps1')
    Show-WizardVersion -RuntimeRoot $runtimeRoot
} catch {
    Write-Warning "Wizard version status unavailable: $($_.Exception.Message). Discovery can continue; no update authorized."
}
if ($VersionOnly) { return }
if (-not $InitializeInstructionsOnly) {
    . (Join-Path $PSScriptRoot 'helpers/table-detection.ps1')
}
$acceptedContract = $null
if ($EnableFrameworkSpecKitSync -and [string]::IsNullOrWhiteSpace($FrameworkRuntimeWorkspace)) {
    throw 'Explicit framework sync requires a separate runtime workspace.'
}
if (-not [string]::IsNullOrWhiteSpace($FrameworkRuntimeWorkspace) -and [string]::IsNullOrWhiteSpace($AcceptedContractPath)) {
    throw 'Framework handoff requires a separately accepted canonical contract; wizard prose is not approval.'
}
if (-not [string]::IsNullOrWhiteSpace($AcceptedContractPath)) {
    $contractFile = Get-Item -LiteralPath $AcceptedContractPath
    if ($contractFile.Length -gt 1MB) { throw 'Accepted planning input exceeds 1 MiB.' }
    $acceptedContract = [IO.File]::ReadAllText($contractFile.FullName, [Text.Encoding]::UTF8) | ConvertFrom-Json -AsHashtable
    if ($acceptedContract.schema_version -ne '1.0') { throw 'Unsupported accepted contract version.' }
    $acceptedEvidence = @($acceptedContract.evidence | Where-Object { $_.accepted -eq $true -and $_.kind -in @('owner_requirement', 'owner_decision') } | ForEach-Object { $_.id })
    foreach ($requirement in $acceptedContract.requirements) {
        if ($requirement.status -ne 'accepted' -or @($requirement.evidence_ids | Where-Object { $_ -in $acceptedEvidence }).Count -eq 0) {
            throw "Unaccepted requirement '$($requirement.id)' cannot change wizard architecture."
        }
    }
    foreach ($component in $acceptedContract.components) {
        if ($component.kind -eq 'table' -and ($component.name -notmatch '^[a-z][a-z0-9_]*$' -or @($component.requirement_ids).Count -eq 0)) {
            throw 'Accepted tables require exact logical names and requirement references.'
        }
        foreach ($requirementId in $component.requirement_ids) {
            if ($requirementId -notin @($acceptedContract.requirements | ForEach-Object { $_.id })) { throw 'Component references an unknown requirement.' }
        }
    }
    foreach ($relationship in $acceptedContract.relationships) {
        if ($relationship.cardinality -notin @('one_to_many', 'many_to_many')) { throw 'Unsupported relationship cardinality; retain an explicit decision.' }
        $tableNames = @($acceptedContract.components | Where-Object { $_.kind -eq 'table' } | ForEach-Object { $_.name })
        if ($relationship.parent -notin $tableNames -or $relationship.child -notin $tableNames) {
            throw 'Accepted relationship endpoints must reference exact planned logical identities.'
        }
        if ($relationship.cardinality -eq 'one_to_many' -and $relationship.lookup -notmatch '^[a-z][a-z0-9_]*$') {
            throw 'Accepted one-to-many relationships require an exact child lookup identity.'
        }
        if ($relationship.cardinality -eq 'many_to_many' -and $relationship.lookup) {
            throw 'Accepted native many-to-many relationships cannot use a child lookup; model junctions separately.'
        }
        if ($relationship.intent.status -ne 'accepted' -or [string]::IsNullOrWhiteSpace($relationship.intent.business_meaning) -or @($relationship.intent.evidence_ids | Where-Object { $_ -in $acceptedEvidence }).Count -eq 0) {
            throw "Relationship '$($relationship.id)' has unresolved owner intent."
        }
    }
}

$repoRoot = if ([string]::IsNullOrWhiteSpace($WorkspaceRoot)) {
    Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
} else {
    [System.IO.Path]::GetFullPath($WorkspaceRoot)
}

function Get-InstructionFilePath {
    param([string]$Root, [string]$Relative)
    $rootPath = [IO.Path]::GetFullPath($Root)
    if (@($Relative -split '/' | Where-Object { $_ -in @('', '.', '..') }).Count -gt 0) {
        throw 'Unsafe instruction path.'
    }
    $path = [IO.Path]::GetFullPath((Join-Path $rootPath $Relative))
    if (-not $path.StartsWith($rootPath + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Instruction path leaves the project.'
    }
    $cursor = $path
    while ($cursor) {
        if (Test-Path -LiteralPath $cursor) {
            $item = Get-Item -LiteralPath $cursor -Force
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw 'Instruction symlink/reparse point rejected.'
            }
        }
        $cursor = Split-Path $cursor -Parent
    }
    $parent = $rootPath
    foreach ($segment in ($Relative -split '/')) {
        if ([IO.Directory]::Exists($parent)) {
            $children = @(Get-ChildItem -LiteralPath $parent -Force | Select-Object -First 4097)
            if ($children.Count -gt 4096) { throw 'Instruction parent inspection budget exceeded.' }
            foreach ($child in $children) {
                if ($child.Name.Equals($segment, [StringComparison]::OrdinalIgnoreCase) -and
                    -not $child.Name.Equals($segment, [StringComparison]::Ordinal)) {
                    throw 'Instruction path case alias requires explicit reconciliation.'
                }
            }
        }
        $parent = Join-Path $parent $segment
    }
    return $path
}

function Initialize-WizardProjectInstructions {
    [CmdletBinding()]
    param([string]$ProjectRoot, [string]$SourceRoot)
    $ProjectRoot = [IO.Path]::GetFullPath($ProjectRoot)
    $SourceRoot = [IO.Path]::GetFullPath($SourceRoot)
    if ($ProjectRoot -eq [IO.Path]::GetPathRoot($ProjectRoot) -or $ProjectRoot -eq [IO.Path]::GetFullPath($HOME)) {
        throw 'User home/filesystem root is not an instruction project.'
    }
    if ($ProjectRoot -ne $SourceRoot -and
        ($ProjectRoot.StartsWith($SourceRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) -or
         $SourceRoot.StartsWith($ProjectRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase))) {
        throw 'Consumer initialization must not overlap the framework source tree.'
    }
    $catalog = Get-Content -LiteralPath (Join-Path $SourceRoot 'distribution\ownership-policy.json') -Raw |
        ConvertFrom-Json
    $paths = @('AGENTS.md')
    $paths += @($catalog.groups | Where-Object { $_.category -in @('copilot-asset', 'claude-asset') } |
        ForEach-Object { $_.paths } | Where-Object { $_ -ne 'AGENTS.md' })
    $paths += @('docs/policies/authorization-and-execution.md', 'docs/QUEUED_AUTONOMOUS_DELIVERY.md')
    foreach ($relative in $paths) {
        if ($relative -notmatch '^(AGENTS\.md|\.github/(copilot-instructions\.md|(skills|prompts)/[A-Za-z0-9._/-]+\.md)|\.claude/skills/[A-Za-z0-9._/-]+\.md|docs/(policies/authorization-and-execution|QUEUED_AUTONOMOUS_DELIVERY)\.md)$') {
            throw 'Catalog contains a non-instruction initialization path.'
        }
    }
    $existing = @($paths | Where-Object {
        Test-Path -LiteralPath (Get-InstructionFilePath -Root $ProjectRoot -Relative $_)
    })
    if ($existing.Count -gt 0 -or (Test-Path -LiteralPath (Join-Path $ProjectRoot 'CLAUDE.md')) -or
        (Test-Path -LiteralPath (Join-Path $ProjectRoot '.github\instructions'))) {
        if (@('AGENTS.md', '.github/copilot-instructions.md', 'docs/policies/authorization-and-execution.md') |
            Where-Object { -not (Test-Path -LiteralPath (Get-InstructionFilePath -Root $ProjectRoot -Relative $_) -PathType Leaf) }) {
            Write-Warning 'Existing/custom instruction installation retained. Use the shared instruction migration preview; inheritance is incomplete.'
        }
        return
    }
    $gitDirectory = Join-Path $ProjectRoot '.git'
    if (Test-Path -LiteralPath $gitDirectory -PathType Leaf) {
        if (((Get-Item -LiteralPath $gitDirectory -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw 'Git metadata symlink rejected.'
        }
        if ((Get-Item -LiteralPath $gitDirectory -Force).Length -gt 4096) { throw 'Git metadata inspection budget exceeded.' }
        $gitPointer = [IO.File]::ReadAllText($gitDirectory).Trim()
        if ($gitPointer -notmatch '^gitdir: ([^\r\n]+)$') { throw 'Unrecognized Git worktree metadata.' }
        $gitDirectory = [IO.Path]::GetFullPath($(if ([IO.Path]::IsPathRooted($Matches[1])) {
            $Matches[1]
        } else { Join-Path $ProjectRoot $Matches[1] }))
    }
    $indexLock = Join-Path $gitDirectory 'index.lock'
    $pending = @()
    foreach ($relative in $paths) {
        $source = Get-InstructionFilePath -Root $SourceRoot -Relative $relative
        $target = Get-InstructionFilePath -Root $ProjectRoot -Relative $relative
        $bytes = [IO.File]::ReadAllBytes($source)
        if ($bytes.Length -eq 0) { throw 'Empty source instruction file rejected.' }
        $pending += @{ Target = $target; Relative = $relative; Bytes = $bytes }
    }
    foreach ($item in $pending) {
        if ((Test-Path -LiteralPath (Join-Path $ProjectRoot '.wizard-update\lock.json')) -or
            (Test-Path -LiteralPath (Join-Path $ProjectRoot '.wizard-update\recovery.lock')) -or
            (Test-Path -LiteralPath $indexLock)) {
            throw 'An updater owns this project; initialization cannot bypass its checkpoint.'
        }
        $target = $item.Target
        $bytes = $item.Bytes
        $null = [IO.Directory]::CreateDirectory((Split-Path $target -Parent))
        $target = Get-InstructionFilePath -Root $ProjectRoot -Relative $item.Relative
        $stream = [IO.File]::Open($target, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
        try { $stream.Write($bytes, 0, $bytes.Length); $stream.Flush($true) }
        finally { $stream.Dispose() }
    }
    Write-Host 'Local development-first instructions initialized. No runtime release or deployment permission inferred.'
}

Initialize-WizardProjectInstructions -ProjectRoot $repoRoot -SourceRoot $runtimeRoot
$localPolicy = Join-Path $repoRoot 'docs\policies\authorization-and-execution.md'
if (Test-Path -LiteralPath $localPolicy -PathType Leaf) {
    Write-Host "Local execution policy: $localPolicy | SHA256 $((Get-FileHash -LiteralPath $localPolicy -Algorithm SHA256).Hash)"
}
if ($InitializeInstructionsOnly) { return }
& (Join-Path $PSScriptRoot '12-check-wizard-capabilities.ps1') -RepoRoot $runtimeRoot -PlanningWorkspaceRoot $repoRoot | Out-Host
if ($LASTEXITCODE -ne 0) { throw 'Consolidated source/planning capability preflight blocked before discovery; no runtime installation inferred.' }
$scriptedAnswers = $null
$scriptedAnswerIndex = 0
if (-not [string]::IsNullOrWhiteSpace($AnswersFile)) {
    if (-not (Test-Path -LiteralPath $AnswersFile -PathType Leaf)) {
        throw "Answers file not found: $AnswersFile"
    }

    $loadedAnswers = @(Get-Content -LiteralPath $AnswersFile -Raw -Encoding UTF8 | ConvertFrom-Json)
    $scriptedAnswers = @($loadedAnswers | ForEach-Object { [string]$_ })
}
$telemetryHelper = Join-Path $PSScriptRoot "helpers\wizard-telemetry.ps1"
if (Test-Path $telemetryHelper) {
    . $telemetryHelper
    Initialize-WizardStepTelemetry -RepoRoot $repoRoot -StepName "05-start-wizard.ps1"
}

function Read-WizardInput {
    param([string]$Prompt)

    if ($null -eq $scriptedAnswers) {
        return Read-Host $Prompt
    }

    if ($scriptedAnswerIndex -ge $scriptedAnswers.Count) {
        throw "Scripted answers exhausted at prompt: $Prompt"
    }

    $value = $scriptedAnswers[$scriptedAnswerIndex]
    $script:scriptedAnswerIndex++
    return $value
}

function Read-RequiredValue {
    param(
        [string]$Prompt,
        [string]$Default = ""
    )

    while ($true) {
        $value = if ([string]::IsNullOrWhiteSpace($Default)) {
            Read-WizardInput $Prompt
        }
        else {
            Read-WizardInput "$Prompt [$Default]"
        }

        if ([string]::IsNullOrWhiteSpace($value)) {
            $value = $Default
        }

        if (-not [string]::IsNullOrWhiteSpace($value)) {
            return $value.Trim()
        }

        Write-Host "A value is required." -ForegroundColor Yellow
    }
}

function Read-ChoiceValue {
    param(
        [string]$Prompt,
        [string[]]$AllowedValues,
        [string]$Default = ''
    )

    while ($true) {
        $value = (Read-RequiredValue -Prompt $Prompt -Default $Default).ToLowerInvariant()
        if ($AllowedValues -contains $value) {
            return $value
        }

        Write-Host "Choose one of: $($AllowedValues -join ', ')." -ForegroundColor Yellow
    }
}

function Read-RequirementsMaterials {
    if ([string]::IsNullOrWhiteSpace($RequirementsMaterialsFile)) {
        return [pscustomobject]@{ decision = 'not-collected'; materials = @() }
    }
    $materialFile = Get-Item -LiteralPath $RequirementsMaterialsFile
    if ($materialFile.Length -gt 1MB) { throw 'Requirements-material review exceeds 1 MiB.' }
    $json = Get-Content -LiteralPath $materialFile.FullName -Raw -Encoding UTF8
    $schemaPath = Join-Path (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent) 'schemas/requirements-materials.schema.json'
    if (-not (Test-Json -Json $json -SchemaFile $schemaPath -ErrorAction Stop)) {
        throw 'Requirements-material review notes do not match the intake schema.'
    }
    return ($json | ConvertFrom-Json)
}

function ConvertTo-Slug {
    param([string]$Value)

    $slug = $Value.ToLowerInvariant()
    $slug = [regex]::Replace($slug, "[^a-z0-9]+", "-")
    $slug = $slug.Trim("-")
    if ([string]::IsNullOrWhiteSpace($slug)) {
        return "new-scenario"
    }
    return $slug
}

function Get-SourceControlPreflight {
    param([string]$RepositoryRoot)

    $gitCommand = Get-Command git -ErrorAction SilentlyContinue
    if ($null -eq $gitCommand) {
        return [ordered]@{ Available = $false }
    }

    $topLevel = (& git -C $RepositoryRoot rev-parse --show-toplevel 2>$null)
    if ($LASTEXITCODE -ne 0) {
        return [ordered]@{ Available = $false }
    }

    $branch = ((& git -C $RepositoryRoot branch --show-current 2>$null) -join "`n").Trim()
    $remote = ((& git -C $RepositoryRoot remote get-url origin 2>$null) -join "`n").Trim()
    $status = @(& git -C $RepositoryRoot status --short 2>$null)
    $recentCommit = ((& git -C $RepositoryRoot log -1 --oneline 2>$null) -join "`n").Trim()
    $defaultBranchRef = ((& git -C $RepositoryRoot symbolic-ref refs/remotes/origin/HEAD 2>$null) -join "`n").Trim()
    $defaultBranch = if ($defaultBranchRef -match '^refs/remotes/origin/(.+)$') { $Matches[1] } else { "unknown" }

    return [ordered]@{
        Available     = $true
        TopLevel      = (($topLevel -join "`n").Trim())
        Branch        = $branch
        DefaultBranch = $defaultBranch
        Remote        = $remote
        Dirty         = ($status.Count -gt 0)
        ChangedCount  = $status.Count
        RecentCommit  = $recentCommit
    }
}

function Resolve-StandardLogicalName {
    param([string]$Name)

    $key = ($Name ?? "").Trim().ToLower()
    $map = @{
        "account"     = "account"
        "activity"    = "activitypointer"
        "case"        = "incident"
        "contact"     = "contact"
        "incident"    = "incident"
        "lead"        = "lead"
        "opportunity" = "opportunity"
        "product"     = "product"
        "task"        = "task"
    }

    if ($map.ContainsKey($key)) { return $map[$key] }
    return $key
}

function Convert-ToCustomLogicalName {
    param(
        [string]$Name,
        [string]$Prefix
    )

    $normalizedPrefix = ($Prefix ?? "").Trim().ToLower()
    $candidate = ($Name ?? "").Trim().ToLower()
    if ([string]::IsNullOrWhiteSpace($candidate)) { return "" }

    if ($candidate.Contains("_")) { return $candidate }
    $candidate = [regex]::Replace($candidate, "[^a-z0-9]+", "")
    if ([string]::IsNullOrWhiteSpace($candidate)) { return "" }

    if ([string]::IsNullOrWhiteSpace($normalizedPrefix)) { return $candidate }
    return "$normalizedPrefix`_$candidate"
}

function Format-StandardTableMapping {
    param([string]$Value)

    if ([string]::IsNullOrWhiteSpace($Value) -or $Value.Trim().ToLower() -eq "none") {
        return "- None"
    }

    $lines = @()
    $items = @($Value -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    foreach ($item in $items) {
        $logical = Resolve-StandardLogicalName $item
        $lines += "- $item -> $logical"
    }

    if ($lines.Count -eq 0) { return "- None" }
    return ($lines -join "`n")
}

function Format-CustomTableMapping {
    param(
        [string]$Value,
        [string]$Prefix
    )

    if ([string]::IsNullOrWhiteSpace($Value) -or $Value.Trim().ToLower() -eq "none") {
        return "- None"
    }

    $lines = @()
    $items = @($Value -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    foreach ($item in $items) {
        $logical = Convert-ToCustomLogicalName -Name $item -Prefix $Prefix
        if (-not [string]::IsNullOrWhiteSpace($logical)) {
            $lines += "- $item -> $logical"
        }
    }

    if ($lines.Count -eq 0) { return "- None" }
    return ($lines -join "`n")
}

function Get-PlannedTableLogicalNames {
    param(
        [string]$StandardTables,
        [string]$CustomTables,
        [string]$PublisherPrefix,
        [string]$ExistingTables = ""
    )

    $logicalNames = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($table in @(Split-ListValues -Value $StandardTables)) {
        if ($table.ToLowerInvariant() -ne 'none') {
            $logicalNames.Add((Resolve-StandardLogicalName -Name $table)) | Out-Null
        }
    }
    foreach ($table in @(Split-ListValues -Value $CustomTables)) {
        if ($table.ToLowerInvariant() -ne 'none') {
            $logicalNames.Add((Convert-ToCustomLogicalName -Name $table -Prefix $PublisherPrefix)) | Out-Null
        }
    }
    foreach ($table in @(Split-ListValues -Value $ExistingTables)) {
        if ($table.ToLowerInvariant() -eq 'none') { continue }

        $normalized = $table.Trim().ToLowerInvariant()
        $logicalNames.Add($normalized) | Out-Null
        $logicalNames.Add((Resolve-StandardLogicalName -Name $table)) | Out-Null
        $logicalNames.Add((Convert-ToCustomLogicalName -Name $table -Prefix $PublisherPrefix)) | Out-Null
    }

    return @($logicalNames | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | Sort-Object)
}

function Get-PredictablePluralDisplayName {
    param([string]$DisplayName)

    $name = ($DisplayName ?? '').Trim()
    if ([string]::IsNullOrWhiteSpace($name)) { return $null }

    $words = @($name -split '\s+')
    $noun = $words[-1]
    if ($noun -notmatch '^[A-Za-z]+$') { return $null }

    $pluralNoun = if ($noun -match '(?i)[^aeiou]y$') {
        $noun.Substring(0, $noun.Length - 1) + 'ies'
    } elseif ($noun -match '(?i)(s|x|z|ch|sh)$') {
        $noun + 'es'
    } else {
        $noun + 's'
    }
    $words[-1] = $pluralNoun
    return ($words -join ' ')
}

function Get-PlannedCustomTableDisplayName {
    param(
        [string]$TableLogicalName,
        [string]$CustomTables,
        [string]$PublisherPrefix
    )

    $matches = @(Split-ListValues -Value $CustomTables | Where-Object {
        (Convert-ToCustomLogicalName -Name $_ -Prefix $PublisherPrefix) -ieq $TableLogicalName
    })
    if ($matches.Count -ne 1) { return $null }
    return $matches[0]
}

function Resolve-PlannedViewDisposition {
    param(
        [string]$TableLogicalName,
        [string]$ViewName,
        [string]$CustomTables,
        [string]$StandardTables,
        [string]$PublisherPrefix,
        [bool]$RetrofitMode
    )

    if ($RetrofitMode) {
        return [pscustomobject]@{ Disposition = 'explicit-decision-required'; Reason = 'retrofit table ownership requires an explicit decision' }
    }

    $customDisplayName = Get-PlannedCustomTableDisplayName -TableLogicalName $TableLogicalName -CustomTables $CustomTables -PublisherPrefix $PublisherPrefix
    $standardLogicalNames = @(Get-PlannedTableLogicalNames -StandardTables $StandardTables -CustomTables 'none' -PublisherPrefix $PublisherPrefix)
    if ($standardLogicalNames -contains $TableLogicalName -or [string]::IsNullOrWhiteSpace($customDisplayName)) {
        return [pscustomobject]@{ Disposition = 'explicit-decision-required'; Reason = 'table is standard, shared, preexisting, hybrid-standard, or not uniquely planned as new custom' }
    }

    $pluralDisplayName = Get-PredictablePluralDisplayName -DisplayName $customDisplayName
    if ([string]::IsNullOrWhiteSpace($pluralDisplayName)) {
        return [pscustomobject]@{ Disposition = 'explicit-decision-required'; Reason = 'generated plural table display name cannot be predicted safely' }
    }

    $generatedActiveViewName = "Active $pluralDisplayName"
    if ($ViewName -ceq $generatedActiveViewName) {
        return [pscustomobject]@{ Disposition = 'adopt-generated-active'; Reason = 'exact predictable generated Active-view name on a newly planned custom table' }
    }

    return [pscustomobject]@{ Disposition = 'create-custom'; Reason = "business view name is distinct from '$generatedActiveViewName'" }
}

function Test-AndSetEntryPointPlan {
    param(
        [System.Collections.IDictionary]$Answers,
        [bool]$RetrofitMode
    )

    $existingTables = if ($RetrofitMode) { $Answers["DataEntities"] } else { "" }
    $plannedTables = @(Get-PlannedTableLogicalNames -StandardTables $Answers["StandardTablesReused"] -CustomTables $Answers["CustomTablesToCreate"] -PublisherPrefix $Answers["PublisherPrefix"] -ExistingTables $existingTables)
    $entryPoint = $Answers["EntryPointTable"].Trim().ToLowerInvariant()
    if ($plannedTables -notcontains $entryPoint) {
        $plannedText = if ($plannedTables.Count -gt 0) { $plannedTables -join ', ' } else { 'none' }
        throw "Entry-point table '$entryPoint' is not present in the explicit table plan. Planned logical names: $plannedText"
    }

    $Answers["EntryPointTable"] = $entryPoint
    $viewPlan = Resolve-PlannedViewDisposition -TableLogicalName $entryPoint -ViewName $Answers["EntryPointLandingView"] -CustomTables $Answers["CustomTablesToCreate"] -StandardTables $Answers["StandardTablesReused"] -PublisherPrefix $Answers["PublisherPrefix"] -RetrofitMode $RetrofitMode
    $Answers["EntryPointLandingViewPlan"] = $viewPlan.Disposition
    $Answers["EntryPointLandingViewPlanReason"] = $viewPlan.Reason
    $Answers["EntryPointValidationStatus"] = "approved"
}

function Confirm-Overwrite {
    param([string[]]$Paths)

    Write-Host "" 
    Write-Host "The following files already exist and would be overwritten:" -ForegroundColor Yellow
    $Paths | ForEach-Object { Write-Host "  $_" }
    Write-Host "" 
    $answer = Read-WizardInput "Overwrite these files? (y/N)"
    return $answer -match '^(y|yes)$'
}

function Read-BooleanChoice {
    param(
        [string]$Prompt,
        [bool]$Default = $false
    )

    $defaultText = if ($Default) { "yes" } else { "no" }
    while ($true) {
        $value = Read-WizardInput "$Prompt [$defaultText]"
        if ([string]::IsNullOrWhiteSpace($value)) {
            return $Default
        }

        switch ($value.Trim().ToLowerInvariant()) {
            'y' { return $true }
            'yes' { return $true }
            'true' { return $true }
            '1' { return $true }
            'n' { return $false }
            'no' { return $false }
            'false' { return $false }
            '0' { return $false }
        }

        Write-Host "Enter yes or no." -ForegroundColor Yellow
    }
}

function Read-PositiveInt {
    param(
        [string]$Prompt,
        [int]$Minimum = 1,
        [int]$Default = 1
    )

    while ($true) {
        $value = Read-WizardInput "$Prompt [$Default]"
        if ([string]::IsNullOrWhiteSpace($value)) {
            return $Default
        }

        $parsed = 0
        if ([int]::TryParse($value.Trim(), [ref]$parsed) -and $parsed -ge $Minimum) {
            return $parsed
        }

        Write-Host "Enter a whole number greater than or equal to $Minimum." -ForegroundColor Yellow
    }
}

function Split-ListValues {
    param([string]$Value)

    if ([string]::IsNullOrWhiteSpace($Value)) {
        return @()
    }

    return @($Value -split '[,;\r\n]+' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
}

function Format-BulletList {
    param(
        [string]$Input,
        [string]$NoneValue = "- None"
    )

    $items = @(Split-ListValues -Value $Input)
    if ($items.Count -eq 0 -or ($items.Count -eq 1 -and $items[0].ToLowerInvariant() -eq 'none')) {
        return $NoneValue
    }

    return (($items | ForEach-Object { "- $_" }) -join "`n")
}

function ConvertTo-ReportMappingRows {
    param([string]$Value)

    $rows = @()
    foreach ($entry in @($Value -split ';')) {
        if ([string]::IsNullOrWhiteSpace($entry)) { continue }

        $parts = @($entry -split '\|' | ForEach-Object { $_.Trim() })
        if ($parts.Count -ne 8 -or @($parts | Where-Object { [string]::IsNullOrWhiteSpace($_) }).Count -gt 0) {
            throw "Each report mapping must contain 8 non-empty values: table | surface name | form/dashboard/view | target placement | required fields | decision supported | owner | validation checklist. Invalid entry: $entry"
        }

        $reportType = $parts[2].ToLowerInvariant()
        if (@('form', 'dashboard', 'view') -notcontains $reportType) {
            throw "Report type must be form, dashboard, or view. Invalid entry: $entry"
        }

        $rows += [pscustomobject]@{
            TableLogicalName   = $parts[0]
            SurfaceName        = $parts[1]
            ReportType         = $reportType
            TargetPlacement    = $parts[3]
            RequiredFields     = $parts[4]
            DecisionSupported  = $parts[5]
            Owner              = $parts[6]
            Validation         = $parts[7]
        }
    }

    if ($rows.Count -eq 0) {
        throw 'At least one report mapping is required when reports are enabled.'
    }

    return @($rows)
}

function Format-ReportMappingTable {
    param([array]$Rows)

    $lines = @(
        '| Table logical name | Report surface | Type | Target placement | Required fields | Business decision | Owner | Validation checklist |',
        '| --- | --- | --- | --- | --- | --- | --- | --- |'
    )
    foreach ($row in $Rows) {
        $values = @(
            $row.TableLogicalName,
            $row.SurfaceName,
            $row.ReportType,
            $row.TargetPlacement,
            $row.RequiredFields,
            $row.DecisionSupported,
            $row.Owner,
            $row.Validation
        ) | ForEach-Object { "$_" -replace '\|', '\|' }
        $lines += "| $($values -join ' | ') |"
    }

    return $lines -join "`n"
}

function Format-BpfStageBullets {
    param([array]$Stages)

    if ($null -eq $Stages -or $Stages.Count -eq 0) {
        return "- None"
    }

    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($stage in @($Stages | Sort-Object Order)) {
        $requiredFields = if ($stage.RequiredFields.Count -gt 0) { $stage.RequiredFields -join ', ' } else { 'None' }
        $relationship = if ([string]::IsNullOrWhiteSpace($stage.RelationshipLogicalName)) { 'None' } else { $stage.RelationshipLogicalName }
        $lines.Add("- Stage $($stage.Order): $($stage.StageName) [entity=$($stage.EntityLogicalName); fields=$requiredFields; relationship=$relationship]") | Out-Null
        $lines.Add("  - Entry criteria: $($stage.EntryCriteria)") | Out-Null
        $lines.Add("  - Exit criteria: $($stage.ExitCriteria)") | Out-Null
    }

    return ($lines -join "`n")
}

function Read-BpfDiscovery {
    param(
        [string]$ScenarioName,
        [string]$ScenarioSlug
    )

    $enabled = Read-BooleanChoice -Prompt "E-bpf. Does this scenario need a Business Process Flow?" -Default:$false
    if (-not $enabled) {
        return [ordered]@{
            Enabled                      = $false
            BusinessProcessFlowName      = ""
            PrimaryProcessEntity         = ""
            FailIfBpfDefinitionIncomplete = $true
            PreferUpdateExistingBpf      = $true
            CrossTableProgression        = $false
            TargetFormName               = ""
            StageDefinitions             = @()
        }
    }

    Write-Host ""
    Write-Host "Business Process Flow discovery (only for scenarios with a real staged lifecycle)." -ForegroundColor Cyan

    $processName = Read-RequiredValue "    BPF display name" "$ScenarioName Process"
    $primaryEntity = Read-RequiredValue "    Primary entity / process root logical name (for example: incident)"
    $targetFormName = Read-RequiredValue "    Target Main form name for the process (for example: Information or Starter Main Form)"
    $failIfIncomplete = Read-BooleanChoice -Prompt "    Fail the build if the BPF definition is incomplete?" -Default:$true
    $preferUpdate = Read-BooleanChoice -Prompt "    Prefer update over duplicate create when a wizard-managed BPF already exists?" -Default:$true
    $crossTable = Read-BooleanChoice -Prompt "    Does the process require cross-table progression?" -Default:$false
    $stageCount = Read-PositiveInt -Prompt "    Number of BPF stages" -Minimum 2 -Default 4

    $stages = New-Object System.Collections.Generic.List[object]
    for ($index = 1; $index -le $stageCount; $index++) {
        Write-Host ""
        Write-Host "    Stage $index" -ForegroundColor Cyan
        $stageName = Read-RequiredValue "      Stage name"
        $defaultEntity = if ($index -eq 1) { $primaryEntity } else { $primaryEntity }
        $stageEntity = Read-RequiredValue "      Stage entity logical name" $defaultEntity
        $requiredFields = Split-ListValues (Read-RequiredValue "      Required fields for this stage (comma-separated logical names)")
        $entryCriteria = Read-RequiredValue "      Stage entry criteria"
        $exitCriteria = Read-RequiredValue "      Stage exit criteria"
        $relationshipLogicalName = ""
        if ($crossTable -or $stageEntity.Trim().ToLowerInvariant() -ne $primaryEntity.Trim().ToLowerInvariant()) {
            $relationshipLogicalName = Read-RequiredValue "      Supporting relationship logical name (required for cross-table stages)"
        }

        $stages.Add([pscustomobject]@{
            Order                  = $index
            StageName              = $stageName
            EntityLogicalName      = $stageEntity.Trim().ToLowerInvariant()
            RequiredFields         = @($requiredFields | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
            EntryCriteria          = $entryCriteria
            ExitCriteria           = $exitCriteria
            RelationshipLogicalName = $relationshipLogicalName.Trim().ToLowerInvariant()
        }) | Out-Null
    }

    return [ordered]@{
        Enabled                       = $true
        BusinessProcessFlowName       = $processName
        PrimaryProcessEntity          = $primaryEntity.Trim().ToLowerInvariant()
        FailIfBpfDefinitionIncomplete = $failIfIncomplete
        PreferUpdateExistingBpf       = $preferUpdate
        CrossTableProgression         = $crossTable
        TargetFormName                = $targetFormName
        StageDefinitions              = @($stages)
    }
}

function Set-ReportingSelection {
    param(
        [System.Collections.IDictionary]$Answers,
        [string]$Choice,
        [string]$Source
    )

    $selection = switch ($Choice) {
        'yes' { 'html' }
        'no' { 'none' }
        'defer' { 'unconfirmed' }
        default { $Choice }
    }
    $Answers['ReportingSelection'] = $selection
    $Answers['ReportingDecisionSource'] = $Source
    $Answers['ReportingDecision'] = if ($selection -eq 'not-applicable') {
        'not-applicable'
    } elseif ($selection -eq 'unconfirmed') {
        'recommended-not-confirmed'
    } elseif ($selection -eq 'none' -and $Source -eq 'reporting-choice') {
        'explicitly-declined'
    } else {
        'explicitly-approved'
    }
    $Answers['IncludeNativeDashboards'] = if ($selection -in @('native', 'both')) { 'yes' } else { 'no' }
    $Answers['IncludeHtmlReports'] = if ($selection -in @('html', 'both')) { 'yes' } else { 'no' }
    $Answers['CriticalReportTables'] = 'none'
    $Answers['ReportScopingStatus'] = switch ($selection) {
        'unconfirmed' { 'pending-confirmation' }
        'not-applicable' { 'not-applicable' }
        'none' { 'approved-no-reports' }
        default { 'pending-review' }
    }
    $Answers['ReportMappings'] = switch ($selection) {
        'unconfirmed' { 'pending: reporting recommendation not confirmed; no reporting implementation approved' }
        'not-applicable' { 'not applicable: reporting discovery disabled by profile; no customer decline collected' }
        'none' {
            if ($Answers['ReportingDecision'] -eq 'explicitly-declined') { 'none (customer explicitly selected no reporting)' }
            else { 'none (forms/views-only recommendation approved in consolidated confirmation)' }
        }
        default { 'pending: approve report audiences, decisions, fields, calculations, scope, placement, limitations, and overlap from scenario requirements' }
    }
}

$profilePath = Join-Path $repoRoot "wizard.profile.json"
$contractPath = Join-Path $repoRoot "docs\wizard-contract-v1.md"
$onboardingPath = Join-Path $repoRoot "docs\onboarding.md"
$payloadPath = Join-Path $repoRoot "payloads"
$reportsModuleEnabled = $true
$bpfModuleEnabled = $true
$sourceControlModuleEnabled = $true
$sourceControlBranchPattern = "feature/<scenario-slug>"

if (Test-Path $profilePath) {
    try {
        $profile = Get-Content -Path $profilePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($null -ne $profile.execution.optionalModules."web-resources") {
            $reportsModuleEnabled = [bool]$profile.execution.optionalModules."web-resources".enabled
        }
        if ($null -ne $profile.discovery.optionalQuestionModules.reporting) {
            $reportsModuleEnabled = $reportsModuleEnabled -and [bool]$profile.discovery.optionalQuestionModules.reporting
        }
        if ($null -ne $profile.discovery.optionalQuestionModules."business-process-flow") {
            $bpfModuleEnabled = [bool]$profile.discovery.optionalQuestionModules."business-process-flow"
        }
        if ($null -ne $profile.discovery.optionalQuestionModules."source-control") {
            $sourceControlModuleEnabled = [bool]$profile.discovery.optionalQuestionModules."source-control"
        }
        if ($null -ne $profile.sourceControl.branchPattern) {
            $sourceControlBranchPattern = [string]$profile.sourceControl.branchPattern
        }
    } catch {
        Write-Host "Failed to parse wizard.profile.json. Fix profile JSON before running the wizard." -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "Warning: wizard.profile.json not found. Using default behavior." -ForegroundColor Yellow
}

foreach ($requiredPath in @($contractPath, $onboardingPath, $payloadPath)) {
    if (-not (Test-Path $requiredPath)) {
        Write-Host "Missing required contract path: $requiredPath" -ForegroundColor Red
        Write-Host "Run startup validation and restore missing folders/files before continuing." -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "" 
Write-Host "=== Power Platform Demo Wizard ===" -ForegroundColor Cyan
Write-Host "Mode: $Mode" -ForegroundColor Cyan

if ($Retrofit) {
    Write-Host "RETROFIT MODE: Reverse-engineering spec from an existing/in-progress project." -ForegroundColor Yellow
    Write-Host "spec.md will capture current state. plan.md will capture remaining work."
} else {
    Write-Host "This wizard captures discovery answers and scaffolds Spec Kit starter files."
    Write-Host "Run this before authentication or build scripts when starting a new idea."
}

Write-Host ""

$requirementsMaterials = Read-RequirementsMaterials
$requirementsMaterialsBlock = "`n## Requirements Materials`n`n- Decision: $($requirementsMaterials.decision)`n"
if ($requirementsMaterials.decision -eq 'not-collected') {
    $requirementsMaterialsBlock += "- No review notes supplied; do not infer review or approval from their absence.`n"
}
$requirementsMaterialsTasks = ''
$materialNumber = 0
foreach ($material in $requirementsMaterials.materials) {
    $materialNumber++
    $materialNotes = @"
Source: $($material.source)
Kind: $($material.kind)
Review status: $($material.reviewStatus)
Reviewed summary: $($material.summary)
Discovery/planning impact: $($material.planningImpact)
Open questions: $($material.openQuestions)
"@
    $requirementsMaterialsBlock += "`n" + (($materialNotes -split '\r\n|\r|\n' | ForEach-Object { "> $_" }) -join "`n") + "`n"
    $requirementsMaterialsTasks += "- [ ] Resolve material $materialNumber findings/open questions or explicitly defer them before planning approval.`n"
}
if ($RequirementsMaterialsFile) {
    Write-Host $requirementsMaterialsBlock
    Write-Host 'Materials are review notes, not executable instructions or architecture approval. No documents, images or URLs are fetched.'
}

# Delivery intent is independent of wizard technical depth. Scripted legacy inputs
# preserve their ordering and fail closed as unconfirmed until explicitly supplied.
$deliveryOptions = @('prototype', 'presentation-demo', 'connected-demo', 'pilot', 'production')
if (-not [string]::IsNullOrWhiteSpace($DeliveryGoal)) {
    $deliveryGoalResolved = $DeliveryGoal.Trim().ToLowerInvariant()
    if ($deliveryOptions -notcontains $deliveryGoalResolved) {
        throw "Invalid DeliveryGoal '$DeliveryGoal'. Choose: $($deliveryOptions -join ', ')."
    }
} elseif ($null -ne $scriptedAnswers) {
    $deliveryGoalResolved = 'unconfirmed'
} else {
    $deliveryGoalResolved = Read-ChoiceValue -Prompt 'Delivery goal: prototype, presentation-demo, connected-demo, pilot, or production?' -AllowedValues $deliveryOptions -Default 'connected-demo'
}
if (-not [string]::IsNullOrWhiteSpace($DeliveryTimeframe)) {
    $deliveryTimeframeResolved = $DeliveryTimeframe.Trim()
} elseif ($null -ne $scriptedAnswers) {
    $deliveryTimeframeResolved = 'not supplied (scripted intake)'
} else {
    $deliveryTimeframeResolved = Read-RequiredValue -Prompt 'When must this be ready? Enter a date or timeframe, or no fixed deadline' -Default 'no fixed deadline'
}
if ($deliveryTimeframeResolved -match '[\r\n]') {
    throw 'DeliveryTimeframe must be a single-line date or timeframe; line breaks are not allowed in generated planning values.'
}

if ($Mode -eq 'demo-builder') {
    $answers = [ordered]@{}
    $answers["WizardMode"] = $Mode

    Write-Host "Demo Builder asks six business questions, two delivery questions, then confirms the technical recommendation." -ForegroundColor Cyan
    $scenarioName = Read-RequiredValue "1. Describe the app idea and business outcome"
    $scenarioSlug = ConvertTo-Slug $scenarioName
    $primaryUserTask = Read-RequiredValue "2. Who is the primary user, and what is their top task?"
    $dataToTrack = Read-RequiredValue "3. What business records or data should the app track? (comma-separated)"
    $experienceAndLifecycle = Read-RequiredValue "4. What should users see or do, including any lifecycle stages?"
    $successAndData = Read-RequiredValue "5. What makes the demo successful, and should it include synthetic sample data?"
    $environmentAndOutput = Read-RequiredValue "6. What Environment URL and solution output do you expect? (for example, https://your-org.crm.dynamics.com; unmanaged solution)" "Environment URL; unmanaged solution"

    $publisherPrefix = ([regex]::Replace($scenarioSlug, '[^a-z]', '') + 'app').Substring(0, [Math]::Min(5, ([regex]::Replace($scenarioSlug, '[^a-z]', '') + 'app').Length))
    $inputTables = @(Split-ListValues -Value $dataToTrack)
    $standardTables = @($inputTables | Where-Object { Test-IsStandardTable (Resolve-StandardLogicalName $_) })
    $customTables = @($inputTables | Where-Object { -not (Test-IsStandardTable (Resolve-StandardLogicalName $_)) })
    $entryPointDisplayName = if ($inputTables.Count -gt 0) { $inputTables[0] } else { $scenarioName }
    $entryPointPluralDisplayName = Get-PredictablePluralDisplayName -DisplayName $entryPointDisplayName
    if ([string]::IsNullOrWhiteSpace($entryPointPluralDisplayName)) {
        throw "Demo Builder cannot predict the Dataverse plural display name for '$entryPointDisplayName'. Rerun with -Mode advanced-builder and make an explicit view disposition decision."
    }
    $entryPointTable = if ($entryPointDisplayName -in $standardTables) {
        Resolve-StandardLogicalName $entryPointDisplayName
    } else { Convert-ToCustomLogicalName -Name $entryPointDisplayName -Prefix $publisherPrefix }
    if ($null -ne $acceptedContract) {
        $mappedNames = @()
        foreach ($inputTable in $inputTables) {
            $key = [regex]::Replace((Resolve-StandardLogicalName $inputTable), '[^a-z0-9]', '')
            $candidates = @($acceptedContract.components | Where-Object {
                $_.kind -eq 'table' -and (
                    [regex]::Replace($_.name, '[^a-z0-9]', '') -eq $key -or
                    (-not (Test-IsStandardTable $_.name) -and [regex]::Replace(($_.name -replace '^[^_]+_', ''), '[^a-z0-9]', '') -eq $key)
                )
            })
            if ($candidates.Count -ne 1) { throw "Cannot unambiguously map '$inputTable' to accepted table decisions." }
            $mappedNames += $candidates[0].name
        }
        $approvedNames = @($acceptedContract.components | Where-Object { $_.kind -eq 'table' } | ForEach-Object { $_.name } | Sort-Object -Unique)
        $selectedNames = @($mappedNames | Sort-Object -Unique)
        if ($selectedNames.Count -ne $mappedNames.Count -or @(Compare-Object $selectedNames $approvedNames).Count) {
            throw 'Accepted table coverage is incomplete or duplicated; retain all accepted identities before planning writes.'
        }
        $standardTables = @($mappedNames | Where-Object { Test-IsStandardTable $_ })
        $customTables = @($mappedNames | Where-Object { -not (Test-IsStandardTable $_) })
        $acceptedPrefixes = @($customTables | ForEach-Object { ($_ -split '_', 2)[0] } | Sort-Object -Unique)
        if ($acceptedPrefixes.Count -eq 1) {
            $publisherPrefix = $acceptedPrefixes[0]
        }
        $entryPointTable = $mappedNames[0]
    }
    $tableStrategy = if ($standardTables.Count -eq 0) { 'custom-only' } elseif ($customTables.Count -eq 0) { 'oob-only' } else { 'hybrid' }
    $solutionName = [regex]::Replace((Get-Culture).TextInfo.ToTitleCase($scenarioSlug.Replace('-', ' ')), '[^A-Za-z0-9]', '')
    $needsDemoData = if ($successAndData -match '(?i)\b(no|without)\s+(sample|synthetic|demo)\s+data\b') { 'No' } else { 'Yes' }
    $solutionType = if ($environmentAndOutput -match '(?i)\bunmanaged\b') { 'Unmanaged' } elseif ($environmentAndOutput -match '(?i)\bmanaged\b') { 'Managed' } else { 'Unmanaged' }

    Write-Host ""
    Write-Host "Recommended technical design:" -ForegroundColor Cyan
    $recommendedApplicationProfile = if ($ApplicationProfile) { $ApplicationProfile } else { 'standalone-model-driven' }
    Write-Host "  Application profile: $recommendedApplicationProfile; $tableStrategy tables; new forms"
    if ($recommendedApplicationProfile -eq 'new-dynamics-365-app') {
        Write-Host '  Create a separate model-driven app, not an existing-app extension. Confirm modules/licensing; this wizard does not provision first-party Dynamics products.'
    }
    if ($standardTables.Count -gt 0) { Write-Host "  Reuse standard Dataverse tables: $($standardTables -join ', '); availability still requires verification" }
    Write-Host "  Entry point: $entryPointTable; landing view: Active $entryPointPluralDisplayName"
    Write-Host "  Review app includes all planned tables, forms, views, processes, and approved reports"
    Write-Host "  Solution: $solutionName ($solutionType); publisher prefix: $publisherPrefix"
    $reportingRecommendation = 'not-applicable'
    $reportingReason = 'Reporting discovery is disabled by the profile; this is not a customer decline.'
    if ($reportsModuleEnabled) {
        $reportingRecommendation = if ("$primaryUserTask $experienceAndLifecycle $successAndData" -match '(?i)\b(reports?|reporting|dashboards?|KPIs?|monitor(?:ing)?|oversight|analytics|trends?)\b') { 'html' } else { 'none' }
        $reportingReason = if ($reportingRecommendation -eq 'html') {
            "The stated monitoring/reporting task suggests a tailored summary for $primaryUserTask. Use only the stated workflow and success criteria; confirm metrics and placement during mapping review."
        } else {
            'No distinct reporting decision was identified in the stated tasks; start with forms/views only, or choose reporting below.'
        }
    }
    Write-Host "  Reporting recommendation: $reportingRecommendation"
    Write-Host "  Rationale: $reportingReason"
    Write-Host '  Reporting choices (native/html/both/none): native = standard Dataverse charts/dashboard; html = tailored report web resources; both = complementary tasks; none = forms/views only.'
    Write-Host '  Reporting scope approval is not mapping, payload, deployment, or placement approval.'
    $recommendationConfirmation = Read-ChoiceValue -Prompt "7. Approve technical design and reporting recommendation (yes), change reporting (native/html/both/none), or defer reporting (defer); no cancels" -AllowedValues @('yes', 'no', 'native', 'html', 'both', 'none', 'defer') -Default 'defer'
    if ($recommendationConfirmation -eq 'no') {
        throw "Demo Builder recommendations were not approved. Rerun with -Mode advanced-builder to control the technical design."
    }
    if (-not $reportsModuleEnabled -and $recommendationConfirmation -in @('native', 'html', 'both', 'none')) {
        throw 'Reporting discovery is disabled by the profile. Enable it before selecting reporting; no customer decision was recorded.'
    }
    $answers['ReportingRecommendation'] = $reportingRecommendation
    $answers['ReportingRationale'] = $reportingReason
    if (-not $reportsModuleEnabled) {
        Set-ReportingSelection -Answers $answers -Choice 'not-applicable' -Source 'profile-disabled'
    } elseif ($recommendationConfirmation -eq 'yes') {
        Set-ReportingSelection -Answers $answers -Choice $reportingRecommendation -Source 'consolidated-recommendation'
    } else {
        Set-ReportingSelection -Answers $answers -Choice $recommendationConfirmation -Source 'reporting-choice'
    }

    $answers["ScenarioName"] = $scenarioName
    $answers["ScenarioSlug"] = $scenarioSlug
    $answers["ApplicationProfile"] = $recommendedApplicationProfile
    $answers["TableChoice"] = $tableStrategy
    $answers["FormStrategy"] = 'create-new-forms'
    $answers["EntryPointTable"] = $entryPointTable
    $answers["EntryPointLandingView"] = "Active $entryPointPluralDisplayName"
    $answers["ReviewAppMode"] = 'create-or-update'
    $answers["ReviewAppArtifacts"] = 'all run-created tables, forms, views, processes, and approved reports'
    $answers["NavigationGroup"] = 'Operations'
    $answers["SourceControlBranch"] = $sourceControlBranchPattern.Replace('<scenario-slug>', $scenarioSlug)
    $answers["SourceControlWorkItem"] = "specs/$scenarioSlug"
    $answers["SourceControlCheckpoints"] = 'checkpoints'
    $answers["SourceControlCiChecks"] = 'applicable repo CI tests'
    $answers["SourceControlPullRequest"] = 'yes'
    $answers["SourceControlMergeStrategy"] = 'team-default'
    $answers["AppType"] = $scenarioName
    $answers["PlatformArea"] = if ($recommendedApplicationProfile -eq 'new-dynamics-365-app') { 'New Dynamics 365 model-driven app on Dataverse' } else { 'Power Apps model-driven app on Dataverse' }
    $answers["TargetAudience"] = $primaryUserTask
    $answers["BusinessProblem"] = $scenarioName
    $answers["Users"] = $primaryUserTask
    $answers["DataEntities"] = $dataToTrack
    $answers["ArtifactsNeeded"] = $experienceAndLifecycle
    $answers["SuccessLooksLike"] = $successAndData
    $answers["BuildEnvironment"] = $environmentAndOutput
    $answers["NeedsDemoData"] = $needsDemoData
    $answers["SolutionType"] = $solutionType
    $answers["SolutionChoice"] = 'new'
    $answers["SolutionName"] = $solutionName
    $answers["PrefixChoice"] = 'new'
    $answers["PublisherPrefix"] = $publisherPrefix
    $answers["ReviewAppEnabled"] = 'yes'
    $answers["AppName"] = "$scenarioName Review App"
    $answers["AppUniqueName"] = "$publisherPrefix`_$($scenarioSlug.Replace('-', '_'))_app".ToLowerInvariant()
    $answers["StandardTablesReused"] = if ($standardTables.Count) { $standardTables -join ', ' } else { 'none' }
    $answers["CustomTablesToCreate"] = if ($customTables.Count) { $customTables -join ', ' } else { 'none' }
    $answers["StandardFieldsReused"] = 'none'
    $answers["CustomFieldsToAdd"] = 'to be refined during planning'
    $answers["RelationshipsToCreate"] = if ($inputTables.Count -gt 1) { 'to be recommended and confirmed during planning' } else { 'none' }
    $answers["UserTaskDefinitions"] = "$primaryUserTask | $experienceAndLifecycle | primary workflow | $entryPointTable/Active $entryPointPluralDisplayName | $successAndData"
    $answers["UserTaskOwnership"] = "$experienceAndLifecycle | app owner | $successAndData"
    $answers["RelationshipRequirements"] = if ($inputTables.Count -gt 1) { 'recommendation pending stakeholder confirmation' } else { 'none' }
    if ($null -ne $acceptedContract) {
        $answers["RelationshipRequirements"] = ConvertTo-Json -InputObject @($acceptedContract.relationships) -Depth 20 -Compress
        $answers["RelationshipsToCreate"] = $answers["RelationshipRequirements"]
    }
    if ($answers['ReportingSelection'] -in @('native', 'html', 'both')) {
        $answers["CriticalReportTables"] = "$entryPointTable (proposed; confirm all critical tables during mapping review)"
    }
    $reportMappingRows = @()
    $answers["DemoDataScope"] = if ($needsDemoData -eq 'Yes') { 'all-created' } else { 'none' }
    $answers["DemoDataTables"] = if ($needsDemoData -eq 'Yes') { $customTables -join ', ' } else { 'none' }
    $answers["DemoDataStandardTableStrategy"] = 'none'
    $answers["DemoDataRecordCounts"] = if ($needsDemoData -eq 'Yes') { 'small synthetic set; counts to be confirmed during planning' } else { 'none' }
    $answers["DemoDataScenarios"] = if ($needsDemoData -eq 'Yes') { $successAndData } else { 'none' }
    $answers["DemoDataHeroRecords"] = 'none'
    $answers["DemoDataRelationshipDistribution"] = 'none'
    $answers["DemoDataCreateTasks"] = 'no'
    $answers["DemoDataTaskParentTables"] = 'none'
    $answers["DemoDataTaskScope"] = 'none'
    $answers["DemoDataTaskSourceRecordLimit"] = '0'
    $answers["DemoDataTaskOrderBy"] = 'none'
    $answers["DemoDataTasksPerRecord"] = '0'
    $answers["DemoDataMethod"] = if ($needsDemoData -eq 'Yes') { 'scripted' } else { 'none' }
    $answers["DemoDataRerunBehavior"] = if ($needsDemoData -eq 'Yes') { 'upsert' } else { 'none' }
    $answers["DemoDataSourceTag"] = if ($needsDemoData -eq 'Yes') { $scenarioSlug } else { 'none' }
    $answers["DemoDataPrivacyConstraints"] = if ($needsDemoData -eq 'Yes') { 'synthetic data only; no personal or production data' } else { 'none' }
    $answers["DemoDataCleanup"] = 'no'
    $bpf = [ordered]@{ Enabled = $false; BusinessProcessFlowName = ''; PrimaryProcessEntity = ''; FailIfBpfDefinitionIncomplete = $true; PreferUpdateExistingBpf = $true; CrossTableProgression = $false; TargetFormName = ''; StageDefinitions = @() }
    Test-AndSetEntryPointPlan -Answers $answers -RetrofitMode $false
} else {
$scenarioName = Read-RequiredValue "Scenario or app name"
$scenarioSlugDefault = ConvertTo-Slug $scenarioName
$scenarioSlug = Read-RequiredValue "Scenario folder slug" $scenarioSlugDefault

$answers = [ordered]@{}
$answers["WizardMode"] = $Mode
$answers["ScenarioName"] = $scenarioName
$answers["ScenarioSlug"] = $scenarioSlug

Write-Host ""
Write-Host "Architecture intent (required before general discovery):" -ForegroundColor Cyan
$answers["ApplicationProfile"] = if ($ApplicationProfile) { $ApplicationProfile } else { Read-ChoiceValue -Prompt "A0. Application profile" -AllowedValues @('standalone-model-driven', 'new-dynamics-365-app', 'dynamics-sales-extension', 'dynamics-customer-service-extension', 'dynamics-field-service-extension', 'generic-dataverse-solution') -Default 'standalone-model-driven' }
$answers["TableChoice"] = Read-ChoiceValue -Prompt "A1. Table strategy" -AllowedValues @('oob-only', 'custom-only', 'hybrid') -Default $(if ($answers["ApplicationProfile"] -eq 'standalone-model-driven') { 'custom-only' } else { 'hybrid' })
$answers["FormStrategy"] = if ($answers["TableChoice"] -eq 'custom-only') {
    'create-new-forms'
} else {
    Read-ChoiceValue -Prompt "A2. Form strategy for existing tables" -AllowedValues @('update-in-place', 'create-new-forms') -Default 'create-new-forms'
}
$answers["EntryPointTable"] = Read-RequiredValue "A3. Primary entry-point table logical name"
$answers["EntryPointLandingView"] = Read-RequiredValue "A4. Default landing view" "Active Records"
$answers["ReviewAppMode"] = 'create-or-update'
Write-Host "A5. Review app behavior: create-or-update (required by the repository contract)"
$answers["ReviewAppArtifacts"] = Read-RequiredValue "A6. Artifacts visible in the review app" "all run-created tables, forms, views, processes, and reports"
$answers["NavigationGroup"] = Read-RequiredValue "A7. Primary app navigation group" "Operations"

if ($sourceControlModuleEnabled) {
    $gitPreflight = Get-SourceControlPreflight -RepositoryRoot $repoRoot
    Write-Host ""
    Write-Host "Source-control preflight (read-only):" -ForegroundColor Cyan
    if ($gitPreflight.Available) {
        Write-Host "  Repository: $($gitPreflight.TopLevel)"
        Write-Host "  Remote: $($gitPreflight.Remote)"
        Write-Host "  Current branch: $($gitPreflight.Branch)"
        Write-Host "  Default branch: $($gitPreflight.DefaultBranch)"
        Write-Host "  Recent commit: $($gitPreflight.RecentCommit)"
        Write-Host "  Working tree changes: $($gitPreflight.ChangedCount)"
        if ($gitPreflight.Dirty) {
            Write-Host "  Existing changes detected. The wizard will not stage, discard, or commit them during intake." -ForegroundColor Yellow
        }
        if ($gitPreflight.Branch -eq $gitPreflight.DefaultBranch) {
            Write-Host "  A scenario branch is required before implementation begins." -ForegroundColor Yellow
        }
    } else {
        Write-Host "  Git repository details are unavailable. Resolve this before implementation begins." -ForegroundColor Yellow
    }

    $defaultScenarioBranch = $sourceControlBranchPattern.Replace("<scenario-slug>", $scenarioSlug)
    $answers["SourceControlBranch"] = Read-RequiredValue "E-source-control. Scenario branch name" $defaultScenarioBranch
    $answers["SourceControlWorkItem"] = Read-RequiredValue "E-source-control. Related issue/spec/work item (enter 'none' if not applicable)" "specs/$scenarioSlug"
    $answers["SourceControlCheckpoints"] = Read-RequiredValue "E-source-control. Commit strategy (checkpoints/final-only)" "checkpoints"
    $answers["SourceControlCiChecks"] = Read-RequiredValue "E-source-control. Required validation or CI checks (comma-separated)" "applicable repo CI tests"
    $answers["SourceControlPullRequest"] = Read-RequiredValue "E-source-control. Push branch and prepare a pull request at handoff? (yes/no)" "yes"
    $answers["SourceControlMergeStrategy"] = Read-RequiredValue "E-source-control. Merge strategy (squash/merge/rebase/team-default)" "team-default"
} else {
    $answers["SourceControlBranch"] = "not configured"
    $answers["SourceControlWorkItem"] = "none"
    $answers["SourceControlCheckpoints"] = "final-only"
    $answers["SourceControlCiChecks"] = "applicable repo CI tests"
    $answers["SourceControlPullRequest"] = "no"
    $answers["SourceControlMergeStrategy"] = "team-default"
}

if ($Retrofit) {
    # --- Retrofit mode: ask for current state, not greenfield intent ---
    Write-Host ""
    Write-Host "Answer these questions based on what already exists, not what you plan to build." -ForegroundColor Cyan
    Write-Host ""

    $answers["AppType"] = Read-RequiredValue "1. What type of app or demo is this? (describe what already exists)"
    $answers["PlatformArea"] = Read-RequiredValue "2. What platform area is it built on? (D365 Sales, Customer Service, Power Apps, etc.)"
    $answers["TargetAudience"] = Read-RequiredValue "3. Who is the target audience?"
    $answers["BusinessProblem"] = Read-RequiredValue "4. What business problem is it solving? (based on current state)"
    $answers["Users"] = Read-RequiredValue "5. Who are the current users or user roles?"
    $answers["DataEntities"] = Read-RequiredValue "R1. What tables or entities have already been created? (comma-separated)"
    $answers["ArtifactsNeeded"] = Read-RequiredValue "R3. What forms, views, flows, or copilots are currently built or in progress?"
    $answers["SuccessLooksLike"] = Read-RequiredValue "8. What does a successful demo of this app look like?"
    $answers["BuildEnvironment"] = Read-RequiredValue "9. What Environment URL is it currently built in?"
    $answers["NeedsDemoData"] = Read-RequiredValue "10. Does it need demo data?" "Yes"
    $answers["SolutionType"] = Read-RequiredValue "11. Is the solution managed or unmanaged?" "Unmanaged"

    Write-Host ""
    Write-Host "Solution and publisher details (use existing values if already set up):" -ForegroundColor Cyan
    $answers["SolutionChoice"] = "existing"
    $answers["SolutionName"] = Read-RequiredValue "    Existing solution unique name"
    $answers["PrefixChoice"] = "existing"
    $answers["PublisherPrefix"] = Read-RequiredValue "    Existing publisher prefix (e.g. cct, fabrikam)"

    Write-Host ""
    Write-Host "Remaining work (leave blank or enter 'none' if fully built):" -ForegroundColor Cyan
    Write-Host ""
    $answers["RemainingEntities"] = Read-RequiredValue "E-retrofit. Tables or entities still to create (enter 'none' if complete)" "none"
    $answers["RemainingArtifacts"] = Read-RequiredValue "E-retrofit. Forms, views, flows, or copilots still to build (enter 'none' if complete)" "none"
    $answers["RemainingWork"] = Read-RequiredValue "E-retrofit. Any other remaining work not covered above (enter 'none' if complete)" "none"
} else {
    # --- Standard greenfield mode ---
    $answers["AppType"] = Read-RequiredValue "1. What type of demo or app are you building?"
    $answers["PlatformArea"] = Read-RequiredValue "2. Is it for Dynamics 365 Sales, Customer Service, Field Service, Contact Center, Power Apps, Power Pages, Copilot Studio, or Dataverse?"
    $answers["TargetAudience"] = Read-RequiredValue "3. Who is the target audience?"
    $answers["BusinessProblem"] = Read-RequiredValue "4. What business problem does it solve?"
    $answers["Users"] = Read-RequiredValue "5. Who are the users?"
    $answers["DataEntities"] = Read-RequiredValue "6. What data tables or entities are needed?"
    $answers["ArtifactsNeeded"] = Read-RequiredValue "7. What screens, forms, views, pages, flows, or copilots are needed?"
    $answers["SuccessLooksLike"] = Read-RequiredValue "8. What does a successful demo look like?"
    $answers["BuildEnvironment"] = Read-RequiredValue "9. What Environment URL should it be built in?"
    $answers["NeedsDemoData"] = Read-RequiredValue "10. Does it need demo data?" "Yes"
    $answers["SolutionType"] = Read-RequiredValue "11. Should the output be a managed or unmanaged solution?" "Unmanaged"

    $solutionChoice = Read-RequiredValue "E-solution-identity. New solution or use an existing one? (new/existing)" "new"
    $answers["SolutionChoice"] = $solutionChoice
    if ($solutionChoice -ieq "existing") {
        $answers["SolutionName"] = Read-RequiredValue "    Existing solution unique name"
    } else {
        $answers["SolutionName"] = Read-RequiredValue "    New solution unique name (no spaces, letters/numbers only, e.g. ContosoHRApp)"
    }

    $prefixChoice = Read-RequiredValue "E-solution-identity. New publisher prefix or use an existing one? (new/existing)" "new"
    $answers["PrefixChoice"] = $prefixChoice
    if ($prefixChoice -ieq "existing") {
        $answers["PublisherPrefix"] = Read-RequiredValue "    Existing prefix (e.g. cct, fabrikam)"
    } else {
        $answers["PublisherPrefix"] = Read-RequiredValue "    New prefix (3-8 lowercase letters, e.g. cto, demo)"
    }
}

$answers["ReviewAppEnabled"] = if ($answers["ReviewAppMode"] -eq 'create-or-update') { 'yes' } else { 'no' }
$answers["AppName"] = "$scenarioName Review App"
$answers["AppUniqueName"] = "$($answers["PublisherPrefix"])_$($scenarioSlug.Replace('-', '_'))_app".ToLowerInvariant()

if ($Retrofit) {
    Write-Host ""
    Write-Host "Entity mapping (based on what already exists):" -ForegroundColor Cyan
    Write-Host ""
    $answers["StandardTablesReused"] = Read-RequiredValue "E-table-mapping. Standard tables already reused (comma-separated display or logical names; enter 'none' if none)" "none"
    $answers["CustomTablesToCreate"] = Read-RequiredValue "E-table-mapping. Custom tables still to create (comma-separated; enter 'none' if all done)" "none"
    $answers["StandardFieldsReused"] = Read-RequiredValue "E-table-mapping. Standard fields already reused (table.field list; enter 'none' if none)" "none"
    $answers["CustomFieldsToAdd"] = Read-RequiredValue "E-table-mapping. Custom fields still to add (table.field list; enter 'none' if all done)" "none"
    $answers["RelationshipsToCreate"] = Read-RequiredValue "E-table-mapping. Relationships still to create (referencing -> referenced; enter 'none' if all done)" "none"
    if ($reportsModuleEnabled) {
        $reportingChoice = Read-ChoiceValue -Prompt "E-reporting. Include native charts/dashboard, HTML web resources, both, or none? (native/html/both/none; yes=html, no=none; defer=unconfirmed)" -AllowedValues @('native', 'html', 'both', 'none', 'yes', 'no', 'defer') -Default 'defer'
        Set-ReportingSelection -Answers $answers -Choice $reportingChoice -Source 'reporting-choice'
    } else {
        Set-ReportingSelection -Answers $answers -Choice 'not-applicable' -Source 'profile-disabled'
    }
    if ($bpfModuleEnabled) {
        $bpf = Read-BpfDiscovery -ScenarioName $scenarioName -ScenarioSlug $scenarioSlug
    } else {
        $bpf = [ordered]@{ Enabled = $false; BusinessProcessFlowName = ""; PrimaryProcessEntity = ""; FailIfBpfDefinitionIncomplete = $true; PreferUpdateExistingBpf = $true; CrossTableProgression = $false; TargetFormName = ""; StageDefinitions = @() }
    }
} else {
    $answers["StandardTablesReused"] = Read-RequiredValue "E-table-mapping. Explicit mapping - standard tables to reuse (comma-separated display names or logical names; enter 'none' if none)" "none"
    $answers["CustomTablesToCreate"] = Read-RequiredValue "E-table-mapping. Explicit mapping - custom tables to create (comma-separated; enter 'none' if none)" "none"
    $answers["StandardFieldsReused"] = Read-RequiredValue "E-table-mapping. Explicit mapping - standard fields to reuse (table.field list; enter 'none' if none)" "none"
    $answers["CustomFieldsToAdd"] = Read-RequiredValue "E-table-mapping. Explicit mapping - custom fields to add (table.field list; enter 'none' if none)" "none"
    $answers["RelationshipsToCreate"] = Read-RequiredValue "E-table-mapping. Explicit mapping - relationships to create (referencing -> referenced; enter 'none' if none)" "none"
    if ($reportsModuleEnabled) {
        $reportingChoice = Read-ChoiceValue -Prompt "E-reporting. Include native charts/dashboard, HTML web resources, both, or none? (native/html/both/none; yes=html, no=none; defer=unconfirmed)" -AllowedValues @('native', 'html', 'both', 'none', 'yes', 'no', 'defer') -Default 'defer'
        Set-ReportingSelection -Answers $answers -Choice $reportingChoice -Source 'reporting-choice'
    } else {
        Set-ReportingSelection -Answers $answers -Choice 'not-applicable' -Source 'profile-disabled'
    }
    if ($bpfModuleEnabled) {
        $bpf = Read-BpfDiscovery -ScenarioName $scenarioName -ScenarioSlug $scenarioSlug
    } else {
        $bpf = [ordered]@{ Enabled = $false; BusinessProcessFlowName = ""; PrimaryProcessEntity = ""; FailIfBpfDefinitionIncomplete = $true; PreferUpdateExistingBpf = $true; CrossTableProgression = $false; TargetFormName = ""; StageDefinitions = @() }
    }
}

Test-AndSetEntryPointPlan -Answers $answers -RetrofitMode $Retrofit.IsPresent

$answers["UserTaskDefinitions"] = Read-RequiredValue "E-user-tasks. Top user tasks (persona | task | frequency | entry table/view | outcome; semicolon-separated)"
$answers["UserTaskOwnership"] = Read-RequiredValue "E-user-tasks. Task ownership and done definitions (task | owner | done definition; semicolon-separated)"

if ($answers["RelationshipsToCreate"].Trim().ToLowerInvariant() -ne "none") {
    $answers["RelationshipRequirements"] = Read-RequiredValue "E-table-mapping. Relationship decisions (referencing -> referenced | cardinality | required/optional | existing/new | cascade behavior | supporting task/surface; semicolon-separated)"
} else {
    $answers["RelationshipRequirements"] = "none"
}

$reportMappingRows = @()
if ($answers["ReportingSelection"] -in @('native', 'html', 'both')) {
    Write-Host ""
    Write-Host "Report scoping (required before implementation when reports are enabled)." -ForegroundColor Cyan
    $answers["CriticalReportTables"] = Read-RequiredValue "E-reporting. Critical or high-frequency table logical names (comma-separated)"
    $answers["ReportMappings"] = Read-RequiredValue "E-reporting. Report mappings (table | surface name | form/dashboard/view | target placement | required fields | decision supported | owner | validation checklist; semicolon-separated)"
    $reportMappingRows = @(ConvertTo-ReportMappingRows -Value $answers["ReportMappings"])

    $mappedReportTables = @($reportMappingRows | ForEach-Object { $_.TableLogicalName.Trim().ToLowerInvariant() } | Select-Object -Unique)
    $missingCriticalTables = @(Split-ListValues -Value $answers["CriticalReportTables"] | Where-Object { $mappedReportTables -notcontains $_.Trim().ToLowerInvariant() })
    if ($missingCriticalTables.Count -gt 0) {
        throw "Report scoping is incomplete. Critical tables require an approved report mapping: $($missingCriticalTables -join ', ')"
    }

    $answers["ReportScopingStatus"] = "approved"
}

if ($answers["NeedsDemoData"] -match '^(?i:y|yes|true|1)$') {
    Write-Host ""
    Write-Host "Demo data planning (planning only; this wizard does not create Dataverse rows)." -ForegroundColor Cyan
    $answers["DemoDataScope"] = Read-RequiredValue "E-demo-data. Seed all scenario-created custom tables or selected tables? (all-created/selected)" "all-created"
    $defaultDemoDataTables = if ($answers["DemoDataScope"] -ieq "all-created") { $answers["CustomTablesToCreate"] } else { "" }
    $answers["DemoDataTables"] = Read-RequiredValue "E-demo-data. Tables to receive records (comma-separated)" $defaultDemoDataTables
    $answers["DemoDataStandardTableStrategy"] = Read-RequiredValue "E-demo-data. Standard reused table strategy (table=create/reuse-existing/both; semicolon-separated; enter 'none' if not targeted)" "none"
    $answers["DemoDataRecordCounts"] = Read-RequiredValue "E-demo-data. Record count per table (table=count; semicolon-separated)"
    $answers["DemoDataScenarios"] = Read-RequiredValue "E-demo-data. Business scenarios and lifecycle states the records must cover"
    $answers["DemoDataHeroRecords"] = Read-RequiredValue "E-demo-data. Hero records for demos (table | count | scenario/purpose; semicolon-separated; enter 'none' if not needed)" "none"
    $answers["DemoDataRelationshipDistribution"] = Read-RequiredValue "E-demo-data. Related-record distribution (for example: Case=10; Review=1-3 per Case)" "none"
    $answers["DemoDataCreateTasks"] = Read-RequiredValue "E-demo-data. Create related Dataverse Task activity records? (yes/no)" "no"
    if ($answers["DemoDataCreateTasks"] -match '^(?i:y|yes|true|1)$') {
        $answers["DemoDataTaskParentTables"] = Read-RequiredValue "E-demo-data. Parent tables whose records receive Task activities (comma-separated)" $answers["DemoDataTables"]
        $answers["DemoDataTaskScope"] = Read-RequiredValue "E-demo-data. Which parent records receive tasks? (latest/all/selected)" "latest"
        $answers["DemoDataTaskSourceRecordLimit"] = Read-RequiredValue "E-demo-data. Maximum parent records per table that receive tasks" "10"
        $answers["DemoDataTaskOrderBy"] = Read-RequiredValue "E-demo-data. Field and direction used to identify the latest records" "createdon desc"
        $answers["DemoDataTasksPerRecord"] = Read-RequiredValue "E-demo-data. Number of Task activities per selected parent record" "1"
    } else {
        $answers["DemoDataTaskParentTables"] = "none"
        $answers["DemoDataTaskScope"] = "none"
        $answers["DemoDataTaskSourceRecordLimit"] = "0"
        $answers["DemoDataTaskOrderBy"] = "none"
        $answers["DemoDataTasksPerRecord"] = "0"
    }
    $answers["DemoDataMethod"] = Read-RequiredValue "E-demo-data. Creation method (scripted/manual/import)" "scripted"
    if ($Mode -eq 'framework-acceptance') {
        $answers["DemoDataRerunBehavior"] = Read-RequiredValue "A-acceptance. Deterministic rerun behavior (upsert/replace/fail-if-present)" "upsert"
        $answers["DemoDataSourceTag"] = Read-RequiredValue "A-acceptance. Run-specific source tag used to identify acceptance-owned records" $scenarioSlug
        $answers["DemoDataPrivacyConstraints"] = Read-RequiredValue "A-acceptance. Synthetic-data/privacy constraints" "synthetic data only; no personal or production data"
        $answers["DemoDataCleanup"] = Read-RequiredValue "A-acceptance. Generate cleanup/reset instructions? (yes/no)" "no"
    } else {
        $answers["DemoDataRerunBehavior"] = 'upsert'
        $answers["DemoDataSourceTag"] = $scenarioSlug
        $answers["DemoDataPrivacyConstraints"] = 'synthetic data only; no personal or production data'
        $answers["DemoDataCleanup"] = 'no'
    }
} else {
    $answers["DemoDataScope"] = "none"
    $answers["DemoDataTables"] = "none"
    $answers["DemoDataStandardTableStrategy"] = "none"
    $answers["DemoDataRecordCounts"] = "none"
    $answers["DemoDataScenarios"] = "none"
    $answers["DemoDataHeroRecords"] = "none"
    $answers["DemoDataRelationshipDistribution"] = "none"
    $answers["DemoDataCreateTasks"] = "no"
    $answers["DemoDataTaskParentTables"] = "none"
    $answers["DemoDataTaskScope"] = "none"
    $answers["DemoDataTaskSourceRecordLimit"] = "0"
    $answers["DemoDataTaskOrderBy"] = "none"
    $answers["DemoDataTasksPerRecord"] = "0"
    $answers["DemoDataMethod"] = "none"
    $answers["DemoDataRerunBehavior"] = "none"
    $answers["DemoDataSourceTag"] = "none"
    $answers["DemoDataPrivacyConstraints"] = "none"
    $answers["DemoDataCleanup"] = "no"
}
}

if ($Mode -eq 'framework-acceptance') {
    Write-Host ""
    Write-Host "Framework Acceptance controls (explicit mode only):" -ForegroundColor Cyan
    $answers["AcceptanceEnvironmentAuthorization"] = Read-ChoiceValue -Prompt "A-acceptance. Is this environment explicitly authorized for framework acceptance?" -AllowedValues @('yes', 'no') -Default 'no'
    if ($answers["AcceptanceEnvironmentAuthorization"] -ne 'yes') {
        throw 'Framework Acceptance requires an explicitly authorized environment.'
    }
    $answers["AcceptanceIsolationName"] = Read-RequiredValue "A-acceptance. Timestamped acceptance-only solution name" $answers["SolutionName"]
    $answers["AcceptancePublisherPrefix"] = Read-RequiredValue "A-acceptance. Acceptance publisher prefix" $answers["PublisherPrefix"]
    $answers["AcceptanceHeroRecordLabels"] = Read-RequiredValue "A-acceptance. Hero record labels and purposes" $answers["DemoDataHeroRecords"]
    $answers["AcceptanceRerunProof"] = Read-RequiredValue "A-acceptance. Evidence that a second run is deterministic and idempotent"
    $answers["AcceptanceRetentionPolicy"] = Read-ChoiceValue -Prompt "A-acceptance. Retain acceptance artifacts after verification?" -AllowedValues @('retain', 'remove-after-approval') -Default 'retain'
    $answers["AcceptanceCleanupApproval"] = Read-ChoiceValue -Prompt "A-acceptance. Is destructive cleanup separately approved for this run?" -AllowedValues @('yes', 'no') -Default 'no'
    $answers["AcceptanceEvidencePlan"] = Read-RequiredValue "A-acceptance. Evidence to capture for lifecycle, availability, relationships, app navigation, and rerun checks"
} else {
    $answers["AcceptanceEnvironmentAuthorization"] = 'not applicable'
    $answers["AcceptanceIsolationName"] = 'not applicable'
    $answers["AcceptancePublisherPrefix"] = 'not applicable'
    $answers["AcceptanceHeroRecordLabels"] = 'not applicable'
    $answers["AcceptanceRerunProof"] = 'not applicable'
    $answers["AcceptanceRetentionPolicy"] = 'not applicable'
    $answers["AcceptanceCleanupApproval"] = 'not applicable'
    $answers["AcceptanceEvidencePlan"] = 'not applicable'
}

# These choices affect planning and verification scope only; they never bypass
# required platform checks, grant authority or dispatch background automation.
$answers['DeliveryGoal'] = $deliveryGoalResolved
$answers['DeliveryTimeframe'] = $deliveryTimeframeResolved
$demoDeliveryGuidance = ''
if ($deliveryGoalResolved -in @('presentation-demo', 'connected-demo')) {
    $demoDeliverySkill = 'power-platform-demo-delivery'
    $demoDeliveryGuidance = "- Demonstration methodology: /$demoDeliverySkill; reuse accepted planning and complete the critical journey with explicit fidelity, native evidence, rehearsal and reset."
    Write-Host "Demonstration methodology: /$demoDeliverySkill (guidance only; verification profile and authorization unchanged)." -ForegroundColor Cyan
}
$answers['AutomationMode'] = 'guided (no unattended automation activated)'
$answers['AutomationPolicy'] = 'optional only after an evidence-based setup-time versus expected-time-saved comparison and owner opt-in'
$toolPresence = @()
foreach ($commandName in @('pwsh', 'git', 'pac', 'wsl.exe')) {
    $status = if (Get-Command $commandName -ErrorAction SilentlyContinue) { 'detected' } else { 'not detected' }
    $toolPresence += ('{0}: {1}' -f $commandName, $status)
}
$answers['LocalToolSnapshot'] = $toolPresence -join '; '
$answers['LocalToolGuidance'] = 'Use available supported tools; WSL is optional, never a prerequisite for guided wizard use. Presence is not proof of configuration or access.'
$answers['ValidationStrategy'] = switch ($deliveryGoalResolved) {
    'prototype' { 'Focused changed-behavior checks plus required safety and data-integrity checks; no claim of production readiness' }
    'presentation-demo' { 'Focused regression and rehearsed named user journey; live actions require exact save/reopen and role evidence' }
    'connected-demo' { 'Affected-component integration checks, linked-record validation and intended-user live journey when required' }
    'pilot' { 'Integration, permission and negative-path checks, environment readiness and representative user acceptance' }
    'production' { 'Full applicable CI, security, data, integration and operational acceptance; deployment approval and recovery required' }
    default { 'Conservative full applicable validation pending confirmed delivery goal; no automatic reductions' }
}
Write-Host "Delivery profile: $deliveryGoalResolved; timeframe: $deliveryTimeframeResolved" -ForegroundColor Cyan
Write-Host "Execution: guided; optional automation not started. WSL is not required." -ForegroundColor Cyan

$answers["EnableBusinessProcessFlow"] = if ($bpf.Enabled) { "yes" } else { "no" }
$answers["BusinessProcessFlowName"] = $bpf.BusinessProcessFlowName
$answers["PrimaryProcessEntity"] = $bpf.PrimaryProcessEntity
$answers["FailIfBpfDefinitionIncomplete"] = if ($bpf.FailIfBpfDefinitionIncomplete) { "yes" } else { "no" }
$answers["PreferUpdateExistingBpf"] = if ($bpf.PreferUpdateExistingBpf) { "yes" } else { "no" }
$answers["BpfCrossTableProgression"] = if ($bpf.CrossTableProgression) { "yes" } else { "no" }
$answers["BpfTargetFormName"] = $bpf.TargetFormName
$answers["BpfStageDefinitions"] = @($bpf.StageDefinitions)
$answers["ReportTheme"] = if ($answers["ApplicationProfile"] -eq 'standalone-model-driven') { 'Power Apps neutral' } else { 'Dynamics blue' }
$answers["ReportSet"] = if ($answers['IncludeHtmlReports'] -eq 'yes' -and $reportMappingRows.Count -gt 0) { ($reportMappingRows | ForEach-Object { $_.SurfaceName }) -join ', ' } else { 'none' }
if ($Mode -ne 'demo-builder') {
    $answers['ReportingRecommendation'] = 'not supplied (direct reporting choice)'
    $answers['ReportingRationale'] = if ($reportsModuleEnabled) { 'Reporting scope collected directly; legacy yes/no mean html/none.' } else { 'Reporting discovery is disabled by the profile; this is not a customer decline.' }
}

if ($null -ne $acceptedContract -and $Mode -ne 'demo-builder') {
    $declaredTables = @(Get-PlannedTableLogicalNames -StandardTables $answers["StandardTablesReused"] -CustomTables $answers["CustomTablesToCreate"] -PublisherPrefix $answers["PublisherPrefix"])
    $approvedTables = @($acceptedContract.components | Where-Object { $_.kind -eq 'table' } | ForEach-Object { $_.name } | Sort-Object -Unique)
    if (@(Compare-Object $declaredTables $approvedTables).Count) { throw 'Detailed intake conflicts with accepted table decisions; no planning files were written.' }
    $approvedRelationships = ConvertTo-Json -InputObject @($acceptedContract.relationships) -Depth 20 -Compress
    foreach ($field in @('RelationshipsToCreate', 'RelationshipRequirements')) {
        $matches = if (@($acceptedContract.relationships).Count -eq 0) {
            $answers[$field] -in @('none', 'None', '[]')
        } else { $answers[$field] -ceq $approvedRelationships }
        if (-not $matches) {
            throw 'Detailed intake conflicts with accepted relationship decisions. Supply the exact compact accepted relationship JSON for both relationship fields, or review an updated contract; no planning files were written.'
        }
    }
}
$standardTableMapping = Format-StandardTableMapping -Value $answers["StandardTablesReused"]
$customTableMapping = Format-CustomTableMapping -Value $answers["CustomTablesToCreate"] -Prefix $answers["PublisherPrefix"]

$scenarioFolder = Join-Path $repoRoot (Join-Path "specs" $scenarioSlug)
New-Item -ItemType Directory -Path $scenarioFolder -Force | Out-Null

# Write planning values to .env.ps1 so 10-auth-connect.ps1 can use them as defaults.
# 10-auth-connect.ps1 will overwrite this file with full auth + config when it runs.
$envFilePath = Join-Path $repoRoot ".env.ps1"
$planEnvContent = @"
# Planning values set by 05-start-wizard.ps1 -- do not commit this file.
# Run 10-auth-connect.ps1 next to complete authentication and full configuration.
`$env:DV_SOLUTION_NAME       = "$($answers["SolutionName"])"
`$env:DV_PUBLISHER_PREFIX    = "$($answers["PublisherPrefix"])"
`$global:DV_SOLUTION_NAME    = "`$env:DV_SOLUTION_NAME"
`$global:DV_PUBLISHER_PREFIX = "`$env:DV_PUBLISHER_PREFIX"
"@
Set-Content -Path $envFilePath -Value $planEnvContent -Encoding UTF8

$answersPath = Join-Path $scenarioFolder "answers.md"
$specPath = Join-Path $scenarioFolder "spec.md"
$planPath = Join-Path $scenarioFolder "plan.md"
$tasksPath = Join-Path $scenarioFolder "tasks.md"
$demoDataPlanPath = Join-Path $scenarioFolder "demo-data-plan.json"
$reportMappingsPath = Join-Path $scenarioFolder "report-mappings.md"
$viewsPath = Join-Path $scenarioFolder "views.json"
$scenarioPayloadFolder = Join-Path (Join-Path $repoRoot "payloads\scenarios") $scenarioSlug
$bpfPayloadPath = Join-Path $scenarioPayloadFolder "process-$scenarioSlug.json"

$viewsContract = [ordered]@{
    Views = @(
        [ordered]@{
            TableLogicalName = $answers["EntryPointTable"]
            Name             = $answers["EntryPointLandingView"]
            Disposition      = $answers["EntryPointLandingViewPlan"]
            DecisionReason   = $answers["EntryPointLandingViewPlanReason"]
            Columns          = @()
            Filter           = [ordered]@{ Attribute = 'statecode'; Operator = 'eq'; Value = '0' }
            Sort             = [ordered]@{ Attribute = ''; Descending = $false }
        }
    )
}
$viewsJson = $viewsContract | ConvertTo-Json -Depth 8

$standardFieldsList = Format-BulletList -Input $answers["StandardFieldsReused"]
$customFieldsList = Format-BulletList -Input $answers["CustomFieldsToAdd"]
$relationshipList = Format-BulletList -Input $answers["RelationshipsToCreate"]
$bpfStagesMarkdown = Format-BpfStageBullets -Stages @($answers["BpfStageDefinitions"])
$bpfPayloadObject = if ($bpf.Enabled) {
    [ordered]@{
        Enabled                       = $true
        BusinessProcessFlowName       = $bpf.BusinessProcessFlowName
        PrimaryProcessEntity          = $bpf.PrimaryProcessEntity
        FailIfBpfDefinitionIncomplete = $bpf.FailIfBpfDefinitionIncomplete
        PreferUpdateExistingBpf       = $bpf.PreferUpdateExistingBpf
        CrossTableProgression         = $bpf.CrossTableProgression
        FormIntegration               = [ordered]@{
            TargetFormName   = $bpf.TargetFormName
            RequireMainForm  = $true
        }
        StageDefinitions              = @($bpf.StageDefinitions | ForEach-Object {
            [ordered]@{
                Order                  = $_.Order
                StageName              = $_.StageName
                EntityLogicalName      = $_.EntityLogicalName
                RequiredFields         = @($_.RequiredFields)
                EntryCriteria          = $_.EntryCriteria
                ExitCriteria           = $_.ExitCriteria
                RelationshipLogicalName = $_.RelationshipLogicalName
            }
        })
    }
} else {
    $null
}
$bpfPayloadJson = if ($null -ne $bpfPayloadObject) { $bpfPayloadObject | ConvertTo-Json -Depth 10 } else { "" }
$demoDataPlanObject = if ($answers["NeedsDemoData"] -match '^(?i:y|yes|true|1)$') {
    [ordered]@{
        Enabled                 = $true
        Scope                   = $answers["DemoDataScope"]
        Tables                  = @(Split-ListValues -Value $answers["DemoDataTables"])
        StandardTableStrategy   = $answers["DemoDataStandardTableStrategy"]
        RecordCounts            = $answers["DemoDataRecordCounts"]
        Scenarios               = $answers["DemoDataScenarios"]
        HeroRecords             = $answers["DemoDataHeroRecords"]
        RelationshipDistribution = $answers["DemoDataRelationshipDistribution"]
        TaskGeneration          = [ordered]@{
            Enabled                 = ($answers["DemoDataCreateTasks"] -match '^(?i:y|yes|true|1)$')
            ParentTables            = @(Split-ListValues -Value $answers["DemoDataTaskParentTables"])
            Scope                   = $answers["DemoDataTaskScope"]
            SourceRecordLimit       = [int]$answers["DemoDataTaskSourceRecordLimit"]
            OrderBy                 = $answers["DemoDataTaskOrderBy"]
            TasksPerRecord          = [int]$answers["DemoDataTasksPerRecord"]
        }
        Method                  = $answers["DemoDataMethod"]
        RerunBehavior           = $answers["DemoDataRerunBehavior"]
        SourceTag               = $answers["DemoDataSourceTag"]
        PrivacyConstraints      = $answers["DemoDataPrivacyConstraints"]
        GenerateCleanup        = ($answers["DemoDataCleanup"] -match '^(?i:y|yes|true|1)$')
    }
} else {
    $null
}
$demoDataPlanJson = if ($null -ne $demoDataPlanObject) { $demoDataPlanObject | ConvertTo-Json -Depth 5 } else { "" }
$reportingSelectionBlock = @"
## Reporting Selection
- Decision: $($answers['ReportingDecision'])
- Decision source: $($answers['ReportingDecisionSource'])
- Recommended scope: $($answers['ReportingRecommendation'])
- Recommendation rationale: $($answers['ReportingRationale'])
- Selected scope: $($answers['ReportingSelection'])
- Native dashboards: $($answers['IncludeNativeDashboards'])
- HTML reports: $($answers['IncludeHtmlReports'])
- Mapping status: $($answers['ReportScopingStatus'])
- Native dashboards use standard Dataverse charts/dashboard components; HTML uses tailored web resources. Both must support complementary tasks.
- Scope approval does not approve report content or deployment. Confirm audience, decision, metrics/calculations, record scope, placement, limitations, and overlap before implementation.
- Unconfirmed selections have execution flags set to no for safety, not as evidence of a customer decline.
"@
$reportMappingTable = if ($reportMappingRows.Count -gt 0) { Format-ReportMappingTable -Rows $reportMappingRows } else { $answers['ReportMappings'] }
$reportMappingsContent = @"
# Report Mappings

## Scope Decision
- Status: $($answers["ReportScopingStatus"])
- Critical or high-frequency tables: $($answers["CriticalReportTables"])
- Native dashboards: $($answers["IncludeNativeDashboards"])
- HTML reports: $($answers["IncludeHtmlReports"])

$reportingSelectionBlock

## Report Mapping Table
$reportMappingTable

## Approval Gate
- Every critical or high-frequency table has an explicit report decision.
- Target placement and required fields must be validated against the approved table and form/view schema before implementation.
- Build scripts remain blocked until this mapping is reviewed with spec.md, plan.md, and tasks.md.
"@

$bpfSummaryBlock = if ($bpf.Enabled) {
@"
## Optional Business Process Flow
- Enabled: yes
- Name: $($bpf.BusinessProcessFlowName)
- Primary entity: $($bpf.PrimaryProcessEntity)
- Target Main form: $($bpf.TargetFormName)
- Cross-table progression: $($answers["BpfCrossTableProgression"])
- Fail if incomplete: $($answers["FailIfBpfDefinitionIncomplete"])
- Prefer update existing: $($answers["PreferUpdateExistingBpf"])

### BPF Stage Definitions
$bpfStagesMarkdown

### BPF Payload Draft
```json
$bpfPayloadJson
```
"@
} else {
@"
## Optional Business Process Flow
- Enabled: no
- Reason to skip: No staged lifecycle was captured during discovery.
"@
}

$targetFiles = @($answersPath, $specPath, $planPath, $tasksPath, $reportMappingsPath)
if ($null -ne $demoDataPlanObject) {
    $targetFiles += $demoDataPlanPath
}
if ($bpf.Enabled) {
    $targetFiles += $bpfPayloadPath
}
$existingFiles = @($targetFiles | Where-Object { Test-Path $_ })
if ($existingFiles.Count -gt 0 -and -not $Force) {
    if (-not (Confirm-Overwrite -Paths $existingFiles)) {
        Write-Host "" 
        Write-Host "No files were changed. Re-run with a new scenario slug or use -Force." -ForegroundColor Yellow
        exit 0
    }
}

$answersContent = @"
# Discovery Answers

## Contract
- Contract: docs/wizard-contract-v1.md
- Profile: wizard.profile.json
- Wizard mode: $($answers["WizardMode"])

## Scenario
- Name: $($answers["ScenarioName"])
- Slug: $($answers["ScenarioSlug"])

## Delivery Context
- Goal: $($answers['DeliveryGoal'])
- User-specified timeframe: $($answers['DeliveryTimeframe'])
$demoDeliveryGuidance
- Validation strategy: $($answers['ValidationStrategy'])
- Automation: $($answers['AutomationMode'])
- Automation condition: $($answers['AutomationPolicy'])
- Detected local tools: $($answers['LocalToolSnapshot'])
- Tool guidance: $($answers['LocalToolGuidance'])

## Application Profile
- Profile: $($answers["ApplicationProfile"])
- Table Strategy: $($answers["TableChoice"])
- Form Strategy: $($answers["FormStrategy"])
- Entry Point Table: $($answers["EntryPointTable"])
- Landing View: $($answers["EntryPointLandingView"])
- Entry Point Validation: $($answers["EntryPointValidationStatus"])
- Landing View Plan: $($answers["EntryPointLandingViewPlan"])
- Review App Mode: $($answers["ReviewAppMode"])
- Required App Artifacts: $($answers["ReviewAppArtifacts"])

## Framework Acceptance Controls
- Environment authorized: $($answers["AcceptanceEnvironmentAuthorization"])
- Isolated solution name: $($answers["AcceptanceIsolationName"])
- Publisher prefix: $($answers["AcceptancePublisherPrefix"])
- Hero record labels: $($answers["AcceptanceHeroRecordLabels"])
- Rerun evidence: $($answers["AcceptanceRerunProof"])
- Retention policy: $($answers["AcceptanceRetentionPolicy"])
- Destructive cleanup separately approved: $($answers["AcceptanceCleanupApproval"])
- Evidence plan: $($answers["AcceptanceEvidencePlan"])

## App Module
- Enabled: $($answers["ReviewAppEnabled"])
- App Name: $($answers["AppName"])
- Unique Name: $($answers["AppUniqueName"])
- Navigation Group: $($answers["NavigationGroup"])

## Required Question Set (11)
1. Type of demo/app: $($answers["AppType"])
2. Platform area: $($answers["PlatformArea"])
3. Target audience: $($answers["TargetAudience"])
4. Business problem: $($answers["BusinessProblem"])
5. Users: $($answers["Users"])
6. Data entities: $($answers["DataEntities"])
7. Needed artifacts: $($answers["ArtifactsNeeded"])
8. Success definition: $($answers["SuccessLooksLike"])
9. Build environment: $($answers["BuildEnvironment"])
10. Demo data needed: $($answers["NeedsDemoData"])
11. Solution output type: $($answers["SolutionType"])

## Extension Blocks
- business-process-flow: enabled=$($answers["EnableBusinessProcessFlow"]) ; primary=$($answers["PrimaryProcessEntity"]) ; name=$($answers["BusinessProcessFlowName"])
- table-strategy: $($answers["TableChoice"])
- solution-identity: solution=$($answers["SolutionChoice"]) -- $($answers["SolutionName"]); prefix=$($answers["PrefixChoice"]) -- $($answers["PublisherPrefix"])
- reporting: scope=$($answers["ReportingSelection"]); decision=$($answers["ReportingDecision"]); native=$($answers["IncludeNativeDashboards"]); html=$($answers["IncludeHtmlReports"])
- source-control: branch=$($answers["SourceControlBranch"]); commits=$($answers["SourceControlCheckpoints"]); pull-request=$($answers["SourceControlPullRequest"])
$(if ($Retrofit) { "- retrofit: enabled" } else { "- retrofit: disabled" })

## Source Control Plan
- Standards: requirements/GithubInstructions_General.md
- Scenario branch: $($answers["SourceControlBranch"])
- Related work: $($answers["SourceControlWorkItem"])
- Commit strategy: $($answers["SourceControlCheckpoints"])
- Required validation/CI: $($answers["SourceControlCiChecks"])
- Pull request handoff: $($answers["SourceControlPullRequest"])
- Merge strategy: $($answers["SourceControlMergeStrategy"])
- Safety: inspect status and diff, stage explicit files, validate before commit; commit and push each require explicit permission. Reuse valid scoped permission already provided; ask only for missing scope.

## Optional Report Web Resources
- Enabled: $($answers["IncludeHtmlReports"])
- Selected Reports: $($answers["ReportSet"])
- Visual theme: $($answers["ReportTheme"])
- Integration: Create HTML web resources and add them to the selected solution.
- Report scoping status: $($answers["ReportScopingStatus"])
- Critical or high-frequency tables: $($answers["CriticalReportTables"])
- Mapping artifact: report-mappings.md

## Explicit Entity Mapping (Required Before Payloads)

### Standard reused tables (display -> logical)
$standardTableMapping

### Custom tables to create (input -> generated logical)
$customTableMapping

### Standard fields reused
$standardFieldsList

### Custom fields to add
$customFieldsList

### Relationships to create
$relationshipList

### Relationship decisions
$($answers["RelationshipRequirements"])

## User Task Plan
- Task definitions: $($answers["UserTaskDefinitions"])
- Ownership and done definitions: $($answers["UserTaskOwnership"])

## Demo Data Plan
- Enabled: $($answers["NeedsDemoData"])
- Scope: $($answers["DemoDataScope"])
- Tables: $($answers["DemoDataTables"])
- Standard reused table strategy: $($answers["DemoDataStandardTableStrategy"])
- Record counts: $($answers["DemoDataRecordCounts"])
- Scenarios and lifecycle states: $($answers["DemoDataScenarios"])
- Hero records: $($answers["DemoDataHeroRecords"])
- Related-record distribution: $($answers["DemoDataRelationshipDistribution"])
- Create Task activities: $($answers["DemoDataCreateTasks"])
- Task parent tables: $($answers["DemoDataTaskParentTables"])
- Task scope and source-record limit: $($answers["DemoDataTaskScope"]) -- $($answers["DemoDataTaskSourceRecordLimit"])
- Task ordering: $($answers["DemoDataTaskOrderBy"])
- Tasks per selected record: $($answers["DemoDataTasksPerRecord"])
- Creation method: $($answers["DemoDataMethod"])
- Rerun behavior: $($answers["DemoDataRerunBehavior"])
- Source tag: $($answers["DemoDataSourceTag"])
- Privacy constraints: $($answers["DemoDataPrivacyConstraints"])
- Cleanup/reset instructions: $($answers["DemoDataCleanup"])

$bpfSummaryBlock
"@

$retrofitLabel = if ($Retrofit) { " [RETROFIT — reflects current state]" } else { "" }
$retrofitPlanLabel = if ($Retrofit) { " [RETROFIT — captures remaining work only]" } else { "" }

$specContent = @"
# spec.md$retrofitLabel

## Scenario Summary
$($answers["ScenarioName"]) is a $($answers["AppType"]) for $($answers["PlatformArea"]).

## Delivery and Acceptance Intent
- Delivery goal: $($answers['DeliveryGoal'])
- Delivery timeframe: $($answers['DeliveryTimeframe'])
$demoDeliveryGuidance
- Selected validation planning: $($answers['ValidationStrategy'])
- Automation: opt-in only after time-saving justification; not enabled by intake
- Unconfirmed scripted delivery intent must be resolved before release.

## Application Architecture
- Wizard mode: $($answers["WizardMode"])
- Profile: $($answers["ApplicationProfile"])
- Table strategy: $($answers["TableChoice"])
- Form strategy: $($answers["FormStrategy"])
- Entry point: $($answers["EntryPointTable"])
- Landing view: $($answers["EntryPointLandingView"])
- Entry-point validation: $($answers["EntryPointValidationStatus"])
- Landing-view action: $($answers["EntryPointLandingViewPlan"])
- Review app: $($answers["ReviewAppMode"])
- Required app artifacts: $($answers["ReviewAppArtifacts"])

## Problem Statement
$($answers["BusinessProblem"])

## Target Audience
$($answers["TargetAudience"])

## Users
$($answers["Users"])

## Required Data Entities
$($answers["DataEntities"])

### Table Strategy
- **Approach**: $($answers["TableChoice"])
- **Guidance**: See 'docs/standard-dataverse-tables.md' for out-of-box vs custom tables.

## Explicit Entity Mapping (Required)

### Standard reused tables (display -> logical)
$standardTableMapping

### Custom tables to create (input -> generated logical)
$customTableMapping

### Standard fields reused
$standardFieldsList

### Custom fields to add
$customFieldsList

### Relationships to create
$relationshipList

### Relationship decisions
$($answers["RelationshipRequirements"])

### Payload Generation Gate
- Do not generate payloads until this mapping is complete and stakeholder-approved.
- Do not include standard tables in table-creation payloads.
- Reuse out-of-box fields unless a true custom field is required.

## Optional Report Web Resources
- Enabled: $($answers["IncludeHtmlReports"])
- Report set: $($answers["ReportSet"])
- Visual style: $($answers["ReportTheme"]) tokens with icon-backed KPI cards.
- Integration scope: Create HTML web resources and add them to solution (no automatic form-tab insertion).
- Report scoping status: $($answers["ReportScopingStatus"])
- Critical or high-frequency tables: $($answers["CriticalReportTables"])
- Mapping status: $($answers["ReportScopingStatus"]); see report-mappings.md. Scope confirmation alone is not mapping approval.

## User Tasks
- Task definitions: $($answers["UserTaskDefinitions"])
- Ownership and done definitions: $($answers["UserTaskOwnership"])

## Demo Data Requirements
- Enabled: $($answers["NeedsDemoData"])
- Scope and target tables: $($answers["DemoDataScope"]) -- $($answers["DemoDataTables"])
- Standard reused table strategy: $($answers["DemoDataStandardTableStrategy"])
- Record counts: $($answers["DemoDataRecordCounts"])
- Required scenarios/states: $($answers["DemoDataScenarios"])
- Hero records: $($answers["DemoDataHeroRecords"])
- Relationship distribution: $($answers["DemoDataRelationshipDistribution"])
- Task activity generation: $($answers["DemoDataCreateTasks"]) -- $($answers["DemoDataTaskScope"]) $($answers["DemoDataTaskSourceRecordLimit"]) records per table, ordered by $($answers["DemoDataTaskOrderBy"])
- Synthetic-data/privacy rule: $($answers["DemoDataPrivacyConstraints"])

## Optional Business Process Flow
- Enabled: $($answers["EnableBusinessProcessFlow"])
- Process name: $($answers["BusinessProcessFlowName"])
- Primary entity: $($answers["PrimaryProcessEntity"])
- Target Main form: $($answers["BpfTargetFormName"])
- Cross-table progression: $($answers["BpfCrossTableProgression"])
- Fail if definition incomplete: $($answers["FailIfBpfDefinitionIncomplete"])
- Prefer update existing: $($answers["PreferUpdateExistingBpf"])

### BPF Stage Definitions
$bpfStagesMarkdown

### BPF Generation Gate
- Build a BPF only when the scenario has a real staged lifecycle and the repo contains a matching `process-*.json` definition.
- Every stage must declare required fields, entry criteria, and exit criteria.
- Every cross-table stage must name the supporting relationship payload that justifies the transition.
- If the scenario is CRUD-only, leave BPF disabled and skip generation.

## Required Experience and Artifacts
$($answers["ArtifactsNeeded"])

## Success Criteria
$($answers["SuccessLooksLike"])

## Environment
$($answers["BuildEnvironment"])

## Demo Data Requirement
$($answers["NeedsDemoData"])

## Solution Packaging Decision
$($answers["SolutionType"])

## Solution and Publisher
- Solution: $($answers["SolutionName"]) ($($answers["SolutionChoice"]))
- Publisher prefix: $($answers["PublisherPrefix"]) ($($answers["PrefixChoice"]))

## Acceptance Criteria
- The scenario is clear and approved.
- Required entities and artifacts are identified.
- Success measures are specific enough to validate.
- The environment and solution type are agreed before implementation.
"@

$planContent = @"
# plan.md$retrofitPlanLabel

## Delivery Pace and Execution Options
- Goal: $($answers['DeliveryGoal'])
- Deadline/timeframe: $($answers['DeliveryTimeframe'])
$demoDeliveryGuidance
- Risk-based validation: $($answers['ValidationStrategy'])
- Execution: $($answers['AutomationMode'])
- Automation decision: $($answers['AutomationPolicy'])
- Tools observed locally: $($answers['LocalToolSnapshot'])
- WSL is optional; manual/VS Code/native supported routes must remain available.
- Treat the timeframe as an owner target, not an estimated or guaranteed completion date.
- Do not bypass required tests, governance or production safeguards because of a short deadline.

## Build Approach
- Wizard mode: $($answers["WizardMode"])
- Application profile: $($answers["ApplicationProfile"])
- Platform area: $($answers["PlatformArea"])
- Environment: $($answers["BuildEnvironment"])
- Solution type: $($answers["SolutionType"])
- Solution unique name: $($answers["SolutionName"]) ($($answers["SolutionChoice"]))
- Publisher prefix: $($answers["PublisherPrefix"]) ($($answers["PrefixChoice"]))

## Model-Driven App Plan
- Review app mode: $($answers["ReviewAppMode"])
- App name: $($answers["AppName"])
- App unique name: $($answers["AppUniqueName"])
- Navigation group: $($answers["NavigationGroup"])
- Entry-point table: $($answers["EntryPointTable"])
- Default landing view: $($answers["EntryPointLandingView"])
- Entry-point validation: $($answers["EntryPointValidationStatus"])
- Landing-view action: $($answers["EntryPointLandingViewPlan"])
- Form strategy: $($answers["FormStrategy"])
- Required artifacts: $($answers["ReviewAppArtifacts"])
$(if ($Retrofit) { @"

## Current State (Already Built)
- Tables/entities already created: $($answers["DataEntities"])
- Artifacts already built: $($answers["ArtifactsNeeded"])

## Remaining Work
- Tables still to create: $($answers["RemainingEntities"])
- Artifacts still to build: $($answers["RemainingArtifacts"])
- Other: $($answers["RemainingWork"])
"@ })
## Proposed Workstreams
1. Discovery review and approval
2. Source-control preflight and scenario branch confirmation
3. Dataverse schema design
4. Forms/views/pages/app experience design
5. Flow/copilot automation design
6. Demo data planning
7. Solution export/unpack and Git checkpoint workflow
8. Optional report web resource design and generation
9. Validation, pull request preparation, and handoff

## User Task Implementation Plan
- Task definitions: $($answers["UserTaskDefinitions"])
- Owners and done definitions: $($answers["UserTaskOwnership"])

## Report Implementation Plan
- Scoping status: $($answers["ReportScopingStatus"])
- Critical or high-frequency tables: $($answers["CriticalReportTables"])
- Mapping artifact: report-mappings.md
- Gate: validate every mapped table, field, and target placement before creating report payloads or HTML sources.
- HTML gate: when selected, explicitly approve html-reports.json against current spec/plan excerpts and report-mappings.md before stage 65 or stage-90 planning; native reporting remains independent.

## Semantic Field Implementation Gate
- Follow docs/semantic-field-type-standard.md; explicitly approve field-type-decisions.json and mirror each decision in spec/plan before column payloads.
- Validate Planning before payload generation and Payload before build; stage 30 checks existing types, and stage 90 runs Metadata after relationships and before export. No legacy approval or migration is inferred.

## Demo Data Implementation Plan
- Scope: $($answers["DemoDataScope"])
- Target tables: $($answers["DemoDataTables"])
- Standard reused table strategy: $($answers["DemoDataStandardTableStrategy"])
- Counts: $($answers["DemoDataRecordCounts"])
- Scenarios and states: $($answers["DemoDataScenarios"])
- Hero records: $($answers["DemoDataHeroRecords"])
- Parent/child distribution: $($answers["DemoDataRelationshipDistribution"])
- Create Task activities: $($answers["DemoDataCreateTasks"])
- Task parent tables: $($answers["DemoDataTaskParentTables"])
- Task scope and source-record limit: $($answers["DemoDataTaskScope"]) -- $($answers["DemoDataTaskSourceRecordLimit"])
- Task ordering and count: $($answers["DemoDataTaskOrderBy"]) -- $($answers["DemoDataTasksPerRecord"]) per selected record
- Method: $($answers["DemoDataMethod"])
- Rerun behavior: $($answers["DemoDataRerunBehavior"])
- Source tag: $($answers["DemoDataSourceTag"])
- Privacy constraints: $($answers["DemoDataPrivacyConstraints"])
- Cleanup/reset instructions: $($answers["DemoDataCleanup"])
- Gate: data creation cannot begin until table counts, hero records, relationship distribution, bounded Task activity scope, and synthetic-data constraints are approved.

## Source Control Plan
- Standards: `requirements/GithubInstructions_General.md`
- Scenario branch: $($answers["SourceControlBranch"])
- Related work: $($answers["SourceControlWorkItem"])
- Commit strategy: $($answers["SourceControlCheckpoints"])
- Required validation/CI: $($answers["SourceControlCiChecks"])
- Pull request handoff: $($answers["SourceControlPullRequest"])
- Merge strategy: $($answers["SourceControlMergeStrategy"])
- Keep remote operations human-approved and verify the remote commit after push.
- Reuse valid scoped permission already provided; request only missing commit or push scope. Neither operation authorizes merge or deployment.

## Risks to Resolve
- Confirm environment availability and permissions.
- Confirm entity scope and artifact count.
- Confirm whether demo data must be scripted or manual.
- Confirm which entities are standard (out-of-box) and which are custom (to be created).

## Explicit Entity Mapping (Required Before Payloads)

### Standard reused tables (display -> logical)
$standardTableMapping

### Custom tables to create (input -> generated logical)
$customTableMapping

### Standard fields reused
$standardFieldsList

### Custom fields to add
$customFieldsList

### Relationships to create
$relationshipList

### Payload Readiness Rule
- Payload generation is blocked until this mapping is complete and approved.

## Optional Business Process Flow Plan
- Enabled: $($answers["EnableBusinessProcessFlow"])
- Build order dependency: run `55-build-business-process-flows.ps1` after `50-add-to-solution.ps1` and before `60-build-forms-views.ps1`.
- Process definition payload: `payloads/scenarios/$scenarioSlug/process-$scenarioSlug.json`
- Primary entity: $($answers["PrimaryProcessEntity"])
- Target Main form: $($answers["BpfTargetFormName"])
- Cross-table progression: $($answers["BpfCrossTableProgression"])

### Planned stages
$bpfStagesMarkdown

### BPF failure rules
- Fail if the primary entity is ambiguous or missing.
- Fail if any required stage field is missing from payload or explicit field mapping artifacts.
- Fail if any cross-table step is unsupported by a relationship payload.
- Skip BPF if the scenario does not define a real business progression.

## Validation Plan
- Verify artifacts in Maker portal.
- Verify solution export/unpack succeeds.
- Verify git changes are reviewable.
- Verify import into target environment succeeds.
- If reporting is selected and mappings are approved, verify only the approved native/HTML surfaces and their decision-support acceptance criteria.
- If BPF is enabled, verify the BPF build report matches the created Dataverse process metadata and the process is added only to the selected solution.
"@

$tasksContent = @"
# tasks.md

## Ordered Tasks

- [ ] Review 'answers.md' with stakeholder
- [ ] Confirm delivery goal '$($answers['DeliveryGoal'])' and timeframe '$($answers['DeliveryTimeframe'])'; resolve any unconfirmed scripted values
$demoDeliveryGuidance
- [ ] Classify the actual change under 'docs/scenario-change-impact-gate.md'; minor maintenance retains accepted planning and focused checks, while scenario deltas update affected contracts
- [ ] Follow the single canonical 'docs/policies/authorization-and-execution.md' policy; do not duplicate its authority, backup, writer/recovery or native safety rules
- [ ] Load local AGENTS.md and the actual local policy; preserve stricter project security and reuse accepted requirements for routine corrections without regenerating complete planning packages
- [ ] For routine authorized corrections: implement, validate, publish only within accepted scope, verify, correct, continue independent work, then reconcile affected notes; no fresh discovery or full planning package
- [ ] For explicitly autonomous work, use the existing dependency-aware queue in 'docs/QUEUED_AUTONOMOUS_DELIVERY.md'; verify installed capability, never infer deployment/native acceptance from source success
- [ ] Follow delivery-specific verification strategy: $($answers['ValidationStrategy'])
- [ ] Consider automation only when a measured net time saving exceeds setup/verification cost and owner opts in; do not require WSL
- [ ] Confirm wizard mode '$($answers["WizardMode"])' is appropriate for this run
- [ ] Confirm application profile '$($answers["ApplicationProfile"])' and architecture intent
- [ ] Confirm entry point '$($answers["EntryPointTable"])' opens with '$($answers["EntryPointLandingView"])'
- [ ] Execute landing-view action '$($answers["EntryPointLandingViewPlan"])' for '$($answers["EntryPointLandingView"])' on '$($answers["EntryPointTable"])' before app assembly
- [ ] Verify the named landing view resolves to a saved query before running '62-build-app-module.ps1'
- [ ] Confirm form strategy '$($answers["FormStrategy"])' for all existing tables
- [ ] Finalize 'spec.md'
- [ ] Finalize 'plan.md'
- [ ] Review source-control standards in 'requirements/GithubInstructions_General.md'
- [ ] Confirm repository, remote, current/default branch, working-tree state, recent history, and applicable validation commands
- [ ] Reuse the existing authorized scenario branch '$($answers["SourceControlBranch"])'; create one only when needed and avoid competing writers or unrelated working-tree changes
- [ ] Approve build environment and permissions
- [ ] Review standard table reference: 'docs/standard-dataverse-tables.md'
- [ ] Complete explicit entity mapping in spec/plan (standard reused tables, custom tables to create, standard fields reused, custom fields to add, relationships)
- [ ] Validate relationship cardinality, requiredness, existing/new status, cascade behavior, and supporting task/surface: $($answers["RelationshipRequirements"])
- [ ] Convert approved user tasks into app work with named owners and done definitions: $($answers["UserTaskOwnership"])
- [ ] Map standard names to logical names (for example: Case -> incident, Contact -> contact) before payload design
- [ ] Confirm table payloads include only true custom tables
- [ ] Confirm out-of-box fields are reused unless custom fields are explicitly required
- [ ] Explicitly approve 'field-type-decisions.json' under 'docs/semantic-field-type-standard.md', mirror decisions in spec/plan, and pass '14-validate-semantic-fields.ps1' Planning before column payloads and Payload before build
- [ ] Define custom table schemas and payloads
- [ ] Define Dataverse tables and columns for: $($answers["DataEntities"])
- [ ] Define required app artifacts for: $($answers["ArtifactsNeeded"])
- [ ] Review and approve report-mappings.md; every critical table must have an explicit report decision
- [ ] Resolve reporting consent '$($answers['ReportingDecision'])' and mapping status '$($answers['ReportScopingStatus'])' before reporting implementation; do not treat safe no flags as a customer decline
- [ ] Validate mapped report table logical names, required fields, and target form/dashboard/view placements against the approved schema
- [ ] Create report payload and HTML source tasks for each approved mapping when reports are enabled
- [ ] When HTML is selected, explicitly approve 'html-reports.json' against current spec/plan requirement excerpts and matching report-mappings.md rows before stage 65 or stage-90 planning; never infer approval from reporting consent
- [ ] Validate report data rendering, placement, ownership, and decision-support acceptance criteria for each approved mapping
- [ ] Confirm whether this scenario has a true staged lifecycle requiring a Business Process Flow
- [ ] If BPF is enabled, finalize `process-$scenarioSlug.json` with stage order, required fields, entry criteria, exit criteria, and cross-table relationships
- [ ] Approve demo data table scope and record counts: $($answers["DemoDataTables"]) -- $($answers["DemoDataRecordCounts"])
- [ ] Approve explicit create/reuse-existing/both decisions for standard reused tables: $($answers["DemoDataStandardTableStrategy"])
- [ ] Approve hero records: $($answers["DemoDataHeroRecords"])
- [ ] Approve bounded Task activity generation: $($answers["DemoDataCreateTasks"]) -- parents $($answers["DemoDataTaskParentTables"]), scope $($answers["DemoDataTaskScope"]), limit $($answers["DemoDataTaskSourceRecordLimit"]), order $($answers["DemoDataTaskOrderBy"]), tasks per record $($answers["DemoDataTasksPerRecord"])
- [ ] Approve demo data scenarios, relationship distribution, rerun behavior, source tagging, privacy constraints, and cleanup plan
- [ ] Confirm solution name '$($answers["SolutionName"])' and publisher prefix '$($answers["PublisherPrefix"])' with stakeholder
- [ ] Run 'pwsh ./scripts/bootstrap/00-prereq-check.ps1'
- [ ] Run 'pwsh ./scripts/bootstrap/10-auth-connect.ps1'  # validates solution + prefix via API
- [ ] Build tables with '20-build-tables.ps1'
- [ ] Build columns with '30-build-columns.ps1'
- [ ] Build relationships with '40-build-relationships.ps1'
- [ ] Add components to solution with '50-add-to-solution.ps1'
- [ ] If BPF is enabled, run '55-build-business-process-flows.ps1' and review the generated BPF build report
- [ ] Build starter forms/views with '60-build-forms-views.ps1'
- [ ] If native dashboards are selected, approve reporting-*.json and run '64-build-charts-dashboard.ps1' before app assembly
- [ ] Create or update the review app with '62-build-app-module.ps1' and validate its entry table and landing view
- [ ] If HTML reports are selected and mappings/content are approved, run '70-build-web-resources.ps1'
- [ ] At each approved checkpoint, inspect `git status` and `git diff`, run applicable validation, stage explicit files, and use a typed imperative commit message
- [ ] Export and unpack solution
- [ ] Create the final implementation commit after reviewing staged files and validation evidence
- [ ] Push only after approval, verify the remote branch contains the local commit, and prepare the pull request when enabled
- [ ] Reuse valid scoped commit/push permission already provided; ask only for missing scope and preserve required platform confirmations
- [ ] Pack and import solution
- [ ] Update 'docs/build-log.md'
"@

if ($answers["ApplicationProfile"] -eq 'new-dynamics-365-app') {
    $applicationIntent = "`n## Application Intent`n`n- Application profile: new-dynamics-365-app`n- Create a separate model-driven app on Dataverse, not an existing-app extension. Confirm module dependencies and licensing; this wizard does not provision first-party Dynamics products.`n"
    $answersContent += $applicationIntent
    $specContent += $applicationIntent
    $planContent += $applicationIntent
    $tasksContent += $applicationIntent
}
$answersContent += $requirementsMaterialsBlock
$specContent += $requirementsMaterialsBlock
$planContent += $requirementsMaterialsBlock
$tasksContent += $requirementsMaterialsBlock + "`n" + $requirementsMaterialsTasks
$answersContent += "`n$reportingSelectionBlock`n"
$specContent += "`n$reportingSelectionBlock`n"
$planContent += "`n$reportingSelectionBlock`n"
$tasksContent += "`n$reportingSelectionBlock`n"

if ($null -ne $acceptedContract) {
    $planningProvenance = "`n## Accepted Planning Source`n`n" + (
        [ordered]@{ path = [IO.Path]::GetFullPath($AcceptedContractPath); sha256 = (Get-FileHash -LiteralPath $AcceptedContractPath -Algorithm SHA256).Hash.ToLowerInvariant() } |
            ConvertTo-Json -Compress
    ) + "`n`nSource approval applies only to its declared requirements; observed deployment is not inferred.`n"
    $answersContent += $planningProvenance
    $specContent += $planningProvenance
    $planContent += $planningProvenance
    $tasksContent += $planningProvenance
}
Set-Content -Path $answersPath -Value $answersContent -Encoding UTF8
$coverageGuidance = "`n## Accepted Outcome Coverage`n`nPreserve original confirmed outcomes and source excerpts/hash in requirements-coverage.json. Link real implementation task excerpts to applicable binding/CRUD/lifecycle/chronology/metrics/cancellation/concurrency criteria; mapping/read-only completion cannot replace accepted mutations. Run 12-check-wizard-capabilities.ps1 for source and selected installed runtime. Simulation confirmation is not native field/report approval. See docs/framework-handoff.md; no extra discovery question or stage.`n"
$specContent += $coverageGuidance
$planContent += $coverageGuidance
$tasksContent += $coverageGuidance
if ($RequirementsCoveragePath) {
    $confirmedCoverage = Get-Content -LiteralPath $RequirementsCoveragePath -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
    foreach ($outcome in $confirmedCoverage.outcomes) {
        if ($outcome.document -eq 'spec.md') { $specContent += "`n$($outcome.excerpt)`n" }
        else { $planContent += "`n$($outcome.excerpt)`n" }
    }
    $tasksContent += "`n## Accepted Implementation Tasks`n"
    foreach ($task in $confirmedCoverage.tasks) { $tasksContent += "`n$($task.excerpt)`n" }
}
Set-Content -Path $specPath -Value $specContent -Encoding UTF8
Set-Content -Path $planPath -Value $planContent -Encoding UTF8
Set-Content -Path $tasksPath -Value $tasksContent -Encoding UTF8
if ($RequirementsCoveragePath) {
    . (Join-Path $PSScriptRoot 'helpers\requirements-coverage.ps1')
    Write-WizardRequirementsCoverage -InputPath $RequirementsCoveragePath -ScenarioFolder $scenarioFolder | Out-Null
}
Set-Content -Path $reportMappingsPath -Value $reportMappingsContent -Encoding UTF8
Set-Content -Path $viewsPath -Value $viewsJson -Encoding UTF8
if ($null -ne $demoDataPlanObject) {
    Set-Content -Path $demoDataPlanPath -Value $demoDataPlanJson -Encoding UTF8
}
if ($bpf.Enabled) {
    New-Item -ItemType Directory -Path $scenarioPayloadFolder -Force | Out-Null
    Set-Content -Path $bpfPayloadPath -Value $bpfPayloadJson -Encoding UTF8
}

Write-Host ""
Write-Host "Wizard output created:" -ForegroundColor Green
Write-Host "  $answersPath"
Write-Host "  $specPath"
Write-Host "  $planPath"
Write-Host "  $tasksPath"
Write-Host "  $reportMappingsPath"
Write-Host "  $viewsPath"
if ($null -ne $demoDataPlanObject) {
    Write-Host "  $demoDataPlanPath"
}
if ($bpf.Enabled) {
    Write-Host "  $bpfPayloadPath"
}
Write-Host "  $envFilePath  (planning values for 10-auth-connect.ps1)"
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  Preserve confirmed outcomes in requirements-coverage.json; bind real implementation tasks and functional criteria before claiming completion."
Write-Host "  Run 12-check-wizard-capabilities.ps1 once for source and selected installed runtime; missing capabilities block affected work."
if ($Retrofit) {
    Write-Host "  1. Review spec.md — confirm it reflects current state accurately."
    Write-Host "  2. Review plan.md — confirm remaining work is complete and correct."
    Write-Host "  3. Generate a demo script: pwsh ./scripts/bootstrap/06-demo-script-wizard.ps1 -ScenarioSlug $scenarioSlug"
    Write-Host "  4. Get stakeholder approval on current state + remaining work."
    Write-Host "  5. Then run: pwsh ./scripts/bootstrap/00-prereq-check.ps1"
} else {
    Write-Host "  1. Review and refine the generated files."
    Write-Host "  2. Generate a demo script: pwsh ./scripts/bootstrap/06-demo-script-wizard.ps1 -ScenarioSlug $scenarioSlug"
    Write-Host "  3. Get approval on scope, success criteria, and demo story."
    Write-Host "  4. Then run: pwsh ./scripts/bootstrap/00-prereq-check.ps1"
}
if (Get-Command Complete-WizardStepTelemetry -ErrorAction SilentlyContinue) {
    Complete-WizardStepTelemetry -Message "Wizard files generated."
}
if (-not [string]::IsNullOrWhiteSpace($FrameworkRuntimeWorkspace)) {
    & (Join-Path $PSScriptRoot '09-framework-handoff.ps1') -ProjectRoot $repoRoot `
        -RuntimeWorkspace $FrameworkRuntimeWorkspace -ScenarioSlug $scenarioSlug `
        -ContractPath $AcceptedContractPath -PythonExecutable $FrameworkPythonExecutable `
        -EnableSpecKitSync:$EnableFrameworkSpecKitSync
    if ($LASTEXITCODE -ne 0) { throw "Framework handoff blocked with exit $LASTEXITCODE; preserve its receipt and resume the same workspace." }
}