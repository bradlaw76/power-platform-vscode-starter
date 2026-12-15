<#
=============================================================================
COMPONENT:    Dedicated Demo Delivery Regression
FILE:         scripts/ci/DemoDelivery.Tests.ps1
VERSION:      1.0.0
ENVIRONMENT:  PowerShell 7 | Pester 5 | Credential-free fictional fixtures
OVERVIEW:     Exercises actual intake routing without executing intake or writes;
              checks portable instruction contracts, not agent/native acceptance.
NON-NEGOTIABLES: No operator-home installs, external publication or tenant calls.
=============================================================================
#>
BeforeDiscovery {
    $root = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
    $fixtures = Get-Content (Join-Path $root 'scripts\ci\fixtures\demo-delivery-scenarios.json') -Raw | ConvertFrom-Json
    $cases = @($fixtures.scenarios | ForEach-Object { @{ Case = $_; Name = $_.name } })
}

BeforeAll {
    $repoRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
    $skillRoot = Join-Path $repoRoot '.github\skills\power-platform-demo-delivery'
    $profile = Get-Content (Join-Path $repoRoot 'wizard.profile.json') -Raw | ConvertFrom-Json
    $ast = [System.Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $repoRoot 'scripts\bootstrap\05-start-wizard.ps1'), [ref]$null, [ref]$null)
    $route = $ast.Find({
        param($node)
        $node -is [System.Management.Automation.Language.IfStatementAst] -and
        $node.Extent.Text.Contains('$demoDeliverySkill =')
    }, $true)
    if ($null -eq $route) { throw 'Actual terminal demo routing block is missing.' }
    $routeBlock = [scriptblock]::Create($route.Extent.Text)
}

Describe 'Fictional demo delivery routing and instruction regression' {
    It '<Name> selects actual routing without reinitialization or optional automation' -ForEach $cases {
        $project = Join-Path $TestDrive $Case.name
        $null = New-Item -ItemType Directory -Path $project
        if ($Case.existing) {
            foreach ($file in @('spec.md', 'plan.md', 'tasks.md', 'demo-script.md', 'demo-dry-run.md')) {
                [IO.File]::WriteAllText((Join-Path $project $file), "Accepted fictional DEMO-CEDAR-001 $file")
            }
        }
        $before = @(Get-ChildItem $project -Recurse -File | Get-FileHash | ForEach-Object { "$($_.Path):$($_.Hash)" })
        $deliveryGoalResolved = $Case.goal
        $demoDeliveryGuidance = ''
        . $routeBlock
        if ($Case.route) {
            $demoDeliveryGuidance | Should -Match '/power-platform-demo-delivery'
            $demoDeliveryGuidance | Should -Match 'reuse accepted planning'
        } else {
            $demoDeliveryGuidance | Should -BeExactly ''
        }
        ($profile.demoDelivery.deliveryGoals -contains $Case.goal) | Should -Be $Case.route
        $after = @(Get-ChildItem $project -Recurse -File | Get-FileHash | ForEach-Object { "$($_.Path):$($_.Hash)" })
        ($after -join "`n") | Should -BeExactly ($before -join "`n")

        $relative = if ($Case.reference -eq 'SKILL.md') { 'SKILL.md' } else { "references\$($Case.reference)" }
        $guidance = (Get-Content (Join-Path $skillRoot $relative) -Raw) -replace '\s+', ' '
        foreach ($required in $Case.required) {
            $guidance | Should -Match ([regex]::Escape($required))
        }
    }

    It 'ships exactly aligned portable families through managed ownership and migration' {
        $claudeRoot = Join-Path $repoRoot '.claude\skills\power-platform-demo-delivery'
        $copilot = @(Get-ChildItem $skillRoot -Recurse -File | ForEach-Object { [IO.Path]::GetRelativePath($skillRoot, $_.FullName) } | Sort-Object)
        $claude = @(Get-ChildItem $claudeRoot -Recurse -File | ForEach-Object { [IO.Path]::GetRelativePath($claudeRoot, $_.FullName) } | Sort-Object)
        ($copilot -join "`n") | Should -BeExactly ($claude -join "`n")
        $copilot.Count | Should -Be 6
        $catalog = Get-Content (Join-Path $repoRoot 'distribution\ownership-policy.json') -Raw | ConvertFrom-Json
        $migration = Get-Content (Join-Path $repoRoot 'scripts\bootstrap\helpers\wizard_update.py') -Raw
        foreach ($file in $copilot) {
            (Get-FileHash (Join-Path $skillRoot $file)).Hash | Should -Be (Get-FileHash (Join-Path $claudeRoot $file)).Hash
            foreach ($family in @('.github', '.claude')) {
                $relative = "$family/skills/power-platform-demo-delivery/" + ($file -replace '\\', '/')
                @($catalog.groups | ForEach-Object { $_.paths }) | Should -Contain $relative
                $migration | Should -Match ([regex]::Escape('"' + $relative + '"'))
            }
        }
        $catalog.automaticApply | Should -BeFalse
        $profile.demoDelivery.changesVerificationProfile | Should -BeFalse
        $profile.demoDelivery.requiresReinitialization | Should -BeFalse
    }

    It 'routes from chat entrypoints without changing discovery or verification defaults' {
        foreach ($path in @(
            '.github\copilot-instructions.md',
            '.github\prompts\power-platform-demo-wizard.prompt.md',
            '.github\skills\power-platform-wizard-init\SKILL.md',
            '.claude\skills\power-platform-vscode-wizard\SKILL.md'
        )) {
            $entry = Get-Content (Join-Path $repoRoot $path) -Raw
            $entry | Should -Match 'power-platform-demo-delivery/SKILL.md'
            $entry | Should -Match 'presentation-demo'
            $entry | Should -Match 'connected-demo'
        }
        $profile.discovery.defaultMode | Should -Be 'demo-builder'
        @($profile.discovery.modes.PSObject.Properties).Count | Should -Be 3
    }

    It 'requires all fidelity and evidence-gated completion states, never source-only readiness' {
        $method = Get-Content (Join-Path $skillRoot 'references\delivery-method.md') -Raw
        foreach ($fidelity in @('Live', 'Connected', 'Prepared', 'Simulated', 'Narrated', 'Deferred')) {
            $method | Should -Match "(?m)^\| $fidelity \|"
        }
        $readiness = Get-Content (Join-Path $skillRoot 'references\validation-readiness.md') -Raw
        foreach ($state in @('Planned', 'Implemented', 'Deployed', 'Verified', 'Rehearsed', 'Demo Ready', 'Blocked', 'Deferred')) {
            $readiness | Should -Match "(?m)^\| $state \|"
        }
        ($readiness -replace '\s+', ' ') | Should -Match 'unmet accepted live requirement does block Demo Ready'
        ($readiness -replace '\s+', ' ') | Should -Match 'changed critical input, version, actor/role, target or fixture invalidates affected proof'
    }

    It 'preserves actual authority, synthetic-only reset and separate publication decisions' {
        $entry = (Get-Content (Join-Path $skillRoot 'SKILL.md') -Raw) -replace '\s+', ' '
        $entry | Should -Match 'authorization-and-execution\.md'
        $entry | Should -Match 'block mutating work'
        $entry | Should -Match 'Do not grant authorization, fabricate approvals or silently downgrade an accepted live requirement'
        $reset = (Get-Content (Join-Path $skillRoot 'references\rehearsal-reset.md') -Raw) -replace '\s+', ' '
        $reset | Should -Match 'exact demo-owned synthetic records/values and effects'
        $reset | Should -Match 'Do not infer destructive cleanup consent'
        $presenter = (Get-Content (Join-Path $skillRoot 'references\presenter-integration.md') -Raw) -replace '\s+', ' '
        $presenter | Should -Match 'does not authorize public presenter publication'
        $presenter | Should -Match 'do not establish native or operational acceptance'
    }
}
