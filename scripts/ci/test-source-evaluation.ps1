<#
=============================================================================
COMPONENT:    Separate-Source Consumer Evaluation Acceptance
FILE:         scripts/ci/test-source-evaluation.ps1
VERSION:      1.0.0
AUTHOR:       Power Platform VS Code Starter
ENVIRONMENT:  PowerShell 7 | Git | Python | Isolated synthetic repositories
OVERVIEW:     Exercises complete source planning without consumer installation.
NON-NEGOTIABLES: No consumer intake writes, authentication, build or Apply.
=============================================================================
#>
param([string]$AcceptanceRoot)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$source = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$retain = -not [string]::IsNullOrWhiteSpace($AcceptanceRoot)
$root = if ($retain) { [IO.Path]::GetFullPath($AcceptanceRoot) } else {
    Join-Path ([IO.Path]::GetTempPath()) "source-evaluation-$([guid]::NewGuid().ToString('N'))"
}
if (Test-Path -LiteralPath $root) { throw 'Acceptance directory already exists; preserve its evidence.' }
$null = New-Item -ItemType Directory -Path $root
$runtime = Join-Path $root 'runtime'
$consumer = Join-Path $root 'consumer'
$backup = Join-Path $root 'backup'
$checks = 0
function Assert-Evaluation([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
    $script:checks++
}
function Invoke-EvaluationGit([string]$Directory, [string[]]$Arguments) {
    $result = @(& git -C $Directory @Arguments 2>&1)
    if ($LASTEXITCODE -ne 0) { throw "Git acceptance command failed: $($result -join "`n")" }
    return ($result -join "`n").Trim()
}
function Write-EvaluationFile([string]$Base, [string]$Name, [string]$Text) {
    $path = Join-Path $Base $Name
    $null = New-Item -ItemType Directory -Path (Split-Path $path -Parent) -Force
    [IO.File]::WriteAllText($path, $Text)
}
function Get-EvaluationSnapshot([string]$Base) {
    return @(Get-ChildItem -LiteralPath $Base -File -Force -Recurse |
        Where-Object { $_.FullName -notlike "$(Join-Path $Base '.git')$([IO.Path]::DirectorySeparatorChar)*" } |
        Sort-Object FullName | ForEach-Object {
            [ordered]@{ path = $_.FullName.Substring($Base.Length + 1)
                sha256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
                modified = $_.LastWriteTimeUtc.Ticks }
        })
}
$priorOptout = $env:WIZARD_METRICS_OPTOUT
try {
    $commit = Invoke-EvaluationGit $source @('rev-parse', 'HEAD')
    $null = Invoke-EvaluationGit $source @('clone', '--quiet', '--no-hardlinks', '--no-checkout', '--single-branch', $source, $runtime)
    $null = Invoke-EvaluationGit $runtime @('checkout', '--quiet', '--detach', $commit)
    $null = New-Item -ItemType Directory -Path $consumer, $backup
    Write-EvaluationFile $consumer 'README.md' "# Existing request demo`nSolution: ExistingRequestSolution; publisher: ret.`nLocal exports are not proof of deployed state."
    Write-EvaluationFile $consumer '.github\copilot-instructions.md' 'Local safeguard DEMO-KEEP-42: preserve all existing native identifiers. Read-only evaluation only.'
    Write-EvaluationFile $consumer '.vscode\settings.json' '{"editor.tabSize":2}'
    Write-EvaluationFile $consumer 'wizard.profile.json' '{"profileVersion":"1.0","contractVersion":"1.0.0"}'
    Write-EvaluationFile $consumer 'specs\current\spec.md' 'Existing table ret_request and Request Main form. No replacement solution is permitted.'
    Write-EvaluationFile $consumer 'specs\current\tasks.md' "- [x] Create request table and main form`n- [ ] Finish review notes on the existing form"
    Write-EvaluationFile $consumer 'solutions\ExistingRequestSolution\customizations.xml' '<ImportExportXml><Entities><Entity><Name>ret_request</Name><EntityInfo><entity Name="ret_request" /></EntityInfo></Entity></Entities></ImportExportXml>'
    $null = Invoke-EvaluationGit $consumer @('init', '--quiet', '-b', 'feature/existing-demo')
    $null = Invoke-EvaluationGit $consumer @('add', '--', '.')
    $null = Invoke-EvaluationGit $consumer @('-c', 'user.name=Evaluation fixture', '-c', 'user.email=fixture@example.invalid', 'commit', '--quiet', '-m', 'Synthetic existing application')
    Write-EvaluationFile $consumer 'specs\current\tasks.md' "- [x] Create request table and main form`n- [ ] Finish review notes on the existing form`n- [ ] Verify review form eligibility"
    Write-EvaluationFile $consumer 'local-notes.txt' 'Uncommitted application-specific notes must survive.'
    $before = Get-EvaluationSnapshot $consumer
    $head = Invoke-EvaluationGit $consumer @('rev-parse', 'HEAD')
    $status = Invoke-EvaluationGit $consumer @('status', '--porcelain=v1', '--untracked-files=all')
    $null = Invoke-EvaluationGit $consumer @('bundle', 'create', (Join-Path $backup 'committed-history.bundle'), '--all')
    $null = Invoke-EvaluationGit $consumer @('bundle', 'verify', (Join-Path $backup 'committed-history.bundle'))
    foreach ($entry in $before) {
        $destination = Join-Path $backup (Join-Path 'selected-files' $entry.path)
        $null = New-Item -ItemType Directory -Path (Split-Path $destination -Parent) -Force
        Copy-Item -LiteralPath (Join-Path $consumer $entry.path) -Destination $destination
        Assert-Evaluation ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -eq $entry.sha256) 'Backup differs from current application bytes.'
    }
    $recovery = Join-Path $root 'recovery-check'
    $null = Invoke-EvaluationGit $root @('clone', '--quiet', (Join-Path $backup 'committed-history.bundle'), $recovery)
    foreach ($entry in $before) {
        $destination = Join-Path $recovery $entry.path
        $null = New-Item -ItemType Directory -Path (Split-Path $destination -Parent) -Force
        Copy-Item -LiteralPath (Join-Path $backup (Join-Path 'selected-files' $entry.path)) -Destination $destination -Force
        Assert-Evaluation ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -eq $entry.sha256) 'Recovery rehearsal lost current or untracked bytes.'
    }
    $env:WIZARD_METRICS_OPTOUT = '1'
    $consumerCheck = & pwsh -NoProfile -File (Join-Path $runtime 'scripts\bootstrap\12-check-wizard-capabilities.ps1') -RepoRoot $runtime -PlanningWorkspaceRoot $consumer -RequireNativeBuild | Out-String
    Assert-Evaluation ($LASTEXITCODE -ne 0 -and ($consumerCheck | ConvertFrom-Json).status -eq 'BLOCKED') 'Incomplete consumer planning layout unexpectedly accepted.'
    $preflight = & pwsh -NoProfile -File (Join-Path $runtime 'scripts\bootstrap\12-check-wizard-capabilities.ps1') -RequireNativeBuild | Out-String
    Assert-Evaluation ($LASTEXITCODE -eq 0 -and ($preflight | ConvertFrom-Json).status -eq 'SOURCE READY') 'Separate source closure unavailable.'
    $version = & pwsh -NoProfile -File (Join-Path $runtime 'scripts\bootstrap\04-check-wizard-update.ps1') -Action Status -AsJson | Out-String
    Assert-Evaluation ($LASTEXITCODE -eq 0 -and ($version | ConvertFrom-Json).sourceRevision -eq $commit) 'Runtime identity borrowed the application identity.'
    $answersPath = Join-Path $root 'retrofit-answers.json'
    @(
        'Existing request demo', 'existing-demo-evaluation', 'standalone-model-driven', 'custom-only',
        'ret_request', 'Active Requests', 'existing app only; no replacement', 'Operations',
        'feature/existing-demo', 'specs/current', 'final-only', 'existing app validation', 'no', 'team-default',
        'Existing request app', 'Power Apps', 'Request coordinators', 'Track and review requests',
        'Coordinators', 'ret_request', 'Request Main and Active Requests', 'Preserve requests and finish review notes',
        'not selected - local planning only', 'No', 'Unmanaged', 'ExistingRequestSolution', 'ret',
        'none', 'Finish review notes on Request Main', 'Verify review form eligibility',
        'none', 'none', 'none', 'none', 'none', 'none', 'no',
        'Coordinator | review request | daily | ret_request/Active Requests | request triaged',
        'review request | App owner | existing request opens and review notes can be entered'
    ) | ConvertTo-Json | Set-Content -LiteralPath $answersPath
    $wizard = Join-Path $runtime 'scripts\bootstrap\05-start-wizard.ps1'
    $output = & pwsh -NoProfile -File $wizard -Retrofit -WorkspaceRoot $runtime -AnswersFile $answersPath | Out-String
    Assert-Evaluation ($LASTEXITCODE -eq 0) "Separate-source retrofit failed: $output"
    $scenario = Join-Path $runtime 'specs\existing-demo-evaluation'
    foreach ($name in @('spec.md', 'plan.md', 'tasks.md', 'answers.md', 'report-mappings.md', 'views.json')) {
        Assert-Evaluation (Test-Path -LiteralPath (Join-Path $scenario $name) -PathType Leaf) "Missing evaluation artifact: $name"
    }
    $plan = Get-Content -LiteralPath (Join-Path $scenario 'plan.md') -Raw
    Assert-Evaluation ($plan.Contains('ExistingRequestSolution') -and $plan.Contains('Finish review notes on Request Main')) 'Existing identity or remaining work lost.'
    $view = Get-Content -LiteralPath (Join-Path $scenario 'views.json') -Raw | ConvertFrom-Json
    Assert-Evaluation ($view.Views[0].Disposition -eq 'explicit-decision-required') 'Existing view was silently adopted.'
    $demoAnswers = Join-Path $root 'greenfield-answers.json'
    @('Local equipment request demo', 'Coordinator | review requests', 'Request',
        'Review and complete requests', 'A coordinator completes a request; no sample data',
        'Local planning only; unmanaged output', 'yes') | ConvertTo-Json | Set-Content -LiteralPath $demoAnswers
    $demoOutput = & pwsh -NoProfile -File $wizard -WorkspaceRoot $runtime -AnswersFile $demoAnswers | Out-String
    Assert-Evaluation ($LASTEXITCODE -eq 0 -and $demoOutput.Contains('Mode: demo-builder')) 'Separate-source greenfield planning unavailable.'
    $dependency = Join-Path $runtime 'scripts\bootstrap\helpers\table-detection.ps1'
    $savedDependency = Join-Path $backup 'runtime-table-detection.ps1'
    Move-Item -LiteralPath $dependency -Destination $savedDependency
    $failure = & pwsh -NoProfile -File (Join-Path $runtime 'scripts\bootstrap\12-check-wizard-capabilities.ps1') -RequireNativeBuild | Out-String
    Assert-Evaluation ($LASTEXITCODE -ne 0 -and ($failure | ConvertFrom-Json).status -eq 'BLOCKED') 'Missing runtime dependency did not block.'
    Copy-Item -LiteralPath $savedDependency -Destination $dependency
    $recovered = & pwsh -NoProfile -File (Join-Path $runtime 'scripts\bootstrap\12-check-wizard-capabilities.ps1') -RequireNativeBuild | Out-String
    Assert-Evaluation ($LASTEXITCODE -eq 0 -and ($recovered | ConvertFrom-Json).status -eq 'SOURCE READY') 'Source recovery did not restore capabilities.'
    Assert-Evaluation (($before | ConvertTo-Json -Compress) -eq ((Get-EvaluationSnapshot $consumer) | ConvertTo-Json -Compress)) 'Consumer bytes, membership or mtimes changed.'
    Assert-Evaluation ((Invoke-EvaluationGit $consumer @('rev-parse', 'HEAD')) -eq $head) 'Consumer Git HEAD changed.'
    Assert-Evaluation ((Invoke-EvaluationGit $consumer @('status', '--porcelain=v1', '--untracked-files=all')) -eq $status) 'Consumer index or dirty state changed.'
    [ordered]@{ status = 'SOURCE EVALUATION VERIFIED'; checks = $checks; sourceCommit = $commit
        consumer = $consumer; runtime = $runtime; backup = $backup; consumerHead = $head
        previousFrameworkBaseline = 'unknown - legacy profile is not a source receipt'
        consumerModified = $false; officialInstallation = $false; nativeApproval = $false
        executionAuthorized = $false } | ConvertTo-Json
}
finally {
    $env:WIZARD_METRICS_OPTOUT = $priorOptout
    if (-not $retain -and (Test-Path -LiteralPath $root)) { Remove-Item -LiteralPath $root -Recurse -Force }
}
