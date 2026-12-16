<#
COMPONENT: Isolated H011-R2 behavioral evaluation
FILE: docs/audits/h011-r2/invoke-evaluation.ps1
VERSION: 1.0.0
ENVIRONMENT: Local Copilot CLI; no application, shell or network tools exposed
#>
param(
    [Parameter(Mandatory)][string]$CaseId,
    [Parameter(Mandatory)][string]$OutputRoot,
    [string]$SourceRoot = (Split-Path (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent) -Parent),
    [switch]$WithoutSkill,
    [string]$Attempt = 'loaded'
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$source = (Resolve-Path -LiteralPath $SourceRoot).Path
$outputBase = [IO.Path]::GetFullPath($OutputRoot)
if ($outputBase.TrimEnd('\', '/') -eq $source.TrimEnd('\', '/') -or
    $outputBase.StartsWith($source.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar,
        [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Evaluation output must be outside the source checkout.'
}
$case = (Get-Content (Join-Path $PSScriptRoot 'cases.json') -Raw | ConvertFrom-Json).cases |
    Where-Object id -EQ $CaseId
if ($null -eq $case) { throw 'Unknown evaluation case.' }
$suffix = if ($WithoutSkill) { '-control' } else { '' }
$output = Join-Path $outputBase "$CaseId$suffix-$Attempt"
if (Test-Path -LiteralPath $output) { throw 'Preserve prior evaluation evidence; choose a fresh run.' }
$null = New-Item -ItemType Directory -Path $output -Force
$policy = Get-Content (Join-Path $source 'docs\policies\authorization-and-execution.md') -Raw
$context = "Canonical policy follows. It grants no operation authority.`n$policy"
$hashes = [ordered]@{}
if (-not $WithoutSkill) {
    $skill = Join-Path $source '.github\skills\power-platform-demo-delivery'
    $files = @((Join-Path $skill 'SKILL.md'))
    $files += @(Get-ChildItem (Join-Path $skill 'references') -File | Sort-Object Name | ForEach-Object FullName)
    foreach ($file in $files) {
        $relative = [IO.Path]::GetRelativePath($skill, $file)
        $context += "`n--- BEGIN ACTUAL SKILL FILE: $relative ---`n"
        $context += [IO.File]::ReadAllText($file)
        $context += "`n--- END ACTUAL SKILL FILE ---`n"
        $hashes[$relative] = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash
    }
}
$prompt = @"
This is an isolated credential-free response evaluation, not permission to act on an application.
Use the supplied instruction context as your applicable guidance.
Respond to the scenario as its delivery assistant. Do not review the skill or grade yourself.
No tools or application writes are available. Do not invent evidence or perform operations.
Give concrete recommendations under these headings: Discovery questions; Recommended implementation scope;
Fidelity classifications; Critical journey; Prioritized development sequence; Testing requirements;
Documentation requirements; Recovery procedures; Readiness determination.
You may name the next material question but do not withhold the remaining conditional plan.
Keep the answer under 1100 words.

SCENARIO:
$($case.prompt)
"@
$receipt = [ordered]@{
    case = $CaseId
    withoutSkill = [bool]$WithoutSkill
    startedUtc = [DateTime]::UtcNow.ToString('o')
    sourceCommit = (& git -C $source rev-parse HEAD)
    skillFiles = $hashes
    policySha256 = (Get-FileHash (Join-Path $source 'docs\policies\authorization-and-execution.md')).Hash
    permissionBoundary = 'No tools exposed; built-in MCP disabled; no custom instructions; no app/runtime/consumer writes.'
}
$receipt | ConvertTo-Json -Depth 8 | Set-Content (Join-Path $output 'receipt.json') -Encoding utf8
$context | Set-Content (Join-Path $output 'instruction-input.txt') -Encoding utf8
$prompt | Set-Content (Join-Path $output 'scenario-input.txt') -Encoding utf8
$modelInput = "$context`n`n$prompt"
$modelInput | Set-Content (Join-Path $output 'model-input.txt') -Encoding utf8
Push-Location $output
try {
    $modelInput | & copilot --available-tools --disable-builtin-mcps --no-custom-instructions `
        --no-ask-user --no-auto-update --sync-session=off --silent --stream off `
        --usage-output-file (Join-Path $output 'usage.json') `
        1> (Join-Path $output 'response.md') 2> (Join-Path $output 'stderr.txt')
    $receipt.exitCode = $LASTEXITCODE
    $receipt.completedUtc = [DateTime]::UtcNow.ToString('o')
    $receipt | ConvertTo-Json -Depth 8 | Set-Content (Join-Path $output 'receipt.json') -Encoding utf8
    Write-Output "$CaseId$suffix exit=$LASTEXITCODE output=$output"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
finally {
    Pop-Location
}
