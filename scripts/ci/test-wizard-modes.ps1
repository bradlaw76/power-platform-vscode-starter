<#
=============================================================================
COMPONENT:    Wizard Modes Contract Test
FILE:         scripts/ci/test-wizard-modes.ps1
VERSION:      0.2.0
AUTHOR:       Power Platform VS Code Starter
LAST UPDATED: 2026-11-24
ENVIRONMENT:  PowerShell 7 | Credential-Free CI

-----------------------------------------------------------------------------
OVERVIEW
-----------------------------------------------------------------------------
Validates concise default intake, explicit advanced/acceptance selection, and
the shared planning-artifact contract used by the build pipeline.

-----------------------------------------------------------------------------
TEST CASES
-----------------------------------------------------------------------------
✔ Demo Builder is the default, with two delivery questions and a consolidated confirmation.
✔ Default output excludes acceptance, retention, and cleanup prompts.
✔ Demo Builder consolidates inferred recommendations for confirmation.
✔ Advanced Builder exposes technical controls.
✔ Framework Acceptance requires explicit selection.
✔ All modes emit the same core planning artifact names.
✔ H010 Contoso reporting consent is consistent across artifacts and mode fixtures.
=============================================================================
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$wizardPath = Join-Path $repoRoot 'scripts/bootstrap/05-start-wizard.ps1'
$formsViewsPath = Join-Path $repoRoot 'scripts/bootstrap/60-build-forms-views.ps1'
$profile = Get-Content -LiteralPath (Join-Path $repoRoot 'wizard.profile.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$testRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("wizard-modes-test-" + [guid]::NewGuid().ToString('N'))
$coreArtifacts = @('answers.md', 'spec.md', 'plan.md', 'tasks.md', 'report-mappings.md', 'views.json')

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Message
    )

    if (-not $Condition) {
        throw $Message
    }
}

function New-WizardTestWorkspace {
    param([string]$Name)

    $workspace = Join-Path $testRoot $Name
    New-Item -ItemType Directory -Path (Join-Path $workspace 'docs') -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $workspace 'payloads') -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $repoRoot 'wizard.profile.json') -Destination $workspace
    Copy-Item -LiteralPath (Join-Path $repoRoot 'docs/wizard-contract-v1.md') -Destination (Join-Path $workspace 'docs')
    Copy-Item -LiteralPath (Join-Path $repoRoot 'docs/onboarding.md') -Destination (Join-Path $workspace 'docs')
    return $workspace
}

function Invoke-WizardFixture {
    param(
        [string]$Workspace,
        [string[]]$Answers,
        [string]$Mode,
        [string]$DeliveryGoal = '',
        [string]$DeliveryTimeframe = '',
        [string]$AcceptedContractPath = '',
        [string]$ApplicationProfile = '',
        [string]$RequirementsMaterialsFile = '',
        [switch]$Interactive
    )

    $answersPath = Join-Path $Workspace 'scripted-answers.json'
    $Answers | ConvertTo-Json | Set-Content -LiteralPath $answersPath -Encoding UTF8
    $arguments = @('-NoProfile', '-File', $wizardPath, '-Force', '-AnswersFile', $answersPath, '-WorkspaceRoot', $Workspace)
    if (-not [string]::IsNullOrWhiteSpace($Mode)) {
        $arguments += @('-Mode', $Mode)
    }
    if (-not [string]::IsNullOrWhiteSpace($DeliveryGoal)) {
        $arguments += @('-DeliveryGoal', $DeliveryGoal)
    }
    if (-not [string]::IsNullOrWhiteSpace($DeliveryTimeframe)) {
        $arguments += @('-DeliveryTimeframe', $DeliveryTimeframe)
    }
    if (-not [string]::IsNullOrWhiteSpace($AcceptedContractPath)) {
        $arguments += @('-AcceptedContractPath', $AcceptedContractPath)
    }
    if ($ApplicationProfile) { $arguments += @('-ApplicationProfile', $ApplicationProfile) }
    if ($RequirementsMaterialsFile) { $arguments += @('-RequirementsMaterialsFile', $RequirementsMaterialsFile) }

    $output = if ($Interactive) {
        $arguments = @($arguments | Where-Object { $_ -ne '-AnswersFile' -and $_ -ne $answersPath })
        @(($Answers -join "`n") | & pwsh @arguments 2>&1)
    } else {
        @(& pwsh @arguments 2>&1)
    }
    if ($LASTEXITCODE -ne 0) {
        throw "Wizard fixture failed for mode '$Mode':`n$($output -join "`n")"
    }
    return ($output -join "`n")
}

function Assert-ArtifactContract {
    param(
        [string]$Workspace,
        [string]$ScenarioSlug,
        [string]$Mode
    )

    $scenarioFolder = Join-Path $Workspace "specs/$ScenarioSlug"
    foreach ($artifact in $coreArtifacts) {
        $artifactPath = Join-Path $scenarioFolder $artifact
        Assert-True -Condition (Test-Path -LiteralPath $artifactPath -PathType Leaf) -Message "Mode '$Mode' did not emit $artifact."
    }

    foreach ($artifact in @('answers.md', 'spec.md', 'plan.md')) {
        $content = Get-Content -LiteralPath (Join-Path $scenarioFolder $artifact) -Raw -Encoding UTF8
        Assert-True -Condition $content.Contains("Wizard mode: $Mode") -Message "$artifact did not record mode '$Mode'."
    }
}

function Assert-Step60ConsumesViewsContract {
    param(
        [string]$Workspace,
        [string]$ScenarioSlug,
        [string]$ExpectedDisposition
    )

    $scenarioContext = [pscustomobject]@{ ScenarioFolder = (Join-Path $Workspace "specs/$ScenarioSlug") }
    $contract = Get-ScenarioSurfaceContract -ScenarioContext $scenarioContext
    Assert-True -Condition ($contract.Views.Count -eq 1) -Message "Step 60 did not consume the generated views.json for '$ScenarioSlug'."
    Assert-True -Condition ($contract.Views[0].Disposition -eq $ExpectedDisposition) -Message "Step 60 read an unexpected disposition for '$ScenarioSlug'."
}

function Assert-ReportingSelection {
    param(
        [string]$Workspace,
        [string]$ScenarioSlug,
        [string]$Decision,
        [string]$Selection,
        [string]$Native,
        [string]$Html,
        [string]$ScopingStatus
    )

    foreach ($artifact in @('answers.md', 'spec.md', 'plan.md', 'tasks.md', 'report-mappings.md')) {
        $text = Get-Content -LiteralPath (Join-Path $Workspace "specs/$ScenarioSlug/$artifact") -Raw -Encoding UTF8
        foreach ($expected in @(
            '## Reporting Selection',
            "- Decision: $Decision",
            "- Selected scope: $Selection",
            "- Native dashboards: $Native",
            "- HTML reports: $Html",
            "- Mapping status: $ScopingStatus"
        )) {
            Assert-True -Condition $text.Contains($expected) -Message "$artifact lost reporting consent '$expected'."
        }
        if ($Decision -ne 'explicitly-declined') {
            Assert-True -Condition ($text -notmatch 'reports explicitly disabled|Reports were explicitly disabled|customer declined') -Message "$artifact fabricated a reporting decline."
        }
    }
    $answersText = Get-Content -LiteralPath (Join-Path $Workspace "specs/$ScenarioSlug/answers.md") -Raw -Encoding UTF8
    $featureConfig = Get-WizardFeatureConfig -AnswersText $answersText
    Assert-True -Condition ($featureConfig.ReportEnabled -eq ($Html -eq 'yes')) -Message 'Legacy HTML feature configuration disagrees with reporting selection.'
    Assert-True -Condition ($featureConfig.NativeReportingEnabled -eq ($Native -eq 'yes') -and $featureConfig.ReportingDecision -eq $Decision -and $featureConfig.ReportingScope -eq $Selection) -Message 'Runtime configuration lost native scope or decision provenance.'
    $buildContract = Test-WizardBuildContract -RepoRoot $Workspace -ScenarioSlug $ScenarioSlug
    $consentErrors = @($buildContract.Errors | Where-Object { $_ -like 'Reporting consent or mappings remain unresolved:*' })
    Assert-True -Condition (($consentErrors.Count -gt 0) -eq ($ScopingStatus -in @('pending-review', 'pending-confirmation'))) -Message 'Build planning gate must reject unresolved reporting scope/mappings without rejecting confirmed or not-applicable scope.'
    if ($ScopingStatus -eq 'pending-review') {
        Assert-True -Condition ($featureConfig.SelectedReports.Count -eq 0) -Message 'Pending mapping text must not become an executable report identity.'
    }
    $reportPayloads = @(Get-ChildItem -LiteralPath (Join-Path $Workspace 'payloads') -Recurse -File | Where-Object { $_.Name -match '^reporting-.*\.json$|\.html$' })
    Assert-True -Condition ($reportPayloads.Count -eq 0) -Message 'Discovery must not generate executable reporting payloads or HTML before mapping approval.'
}

try {
    $originalSkipMain = [Environment]::GetEnvironmentVariable('WIZARD_FORMS_VIEWS_SKIP_MAIN')
    [Environment]::SetEnvironmentVariable('WIZARD_FORMS_VIEWS_SKIP_MAIN', 'true')
    . $formsViewsPath
    Assert-True -Condition ($profile.discovery.defaultMode -eq 'demo-builder') -Message 'Demo Builder must be the default mode.'
    $modeNames = @($profile.discovery.modes.PSObject.Properties.Name)
    Assert-True -Condition ($modeNames.Count -eq 3) -Message 'Exactly three wizard modes are required.'
    Assert-True -Condition ($modeNames -contains 'demo-builder' -and $modeNames -contains 'advanced-builder' -and $modeNames -contains 'framework-acceptance') -Message 'The required wizard modes are missing.'

    $demoMode = $profile.discovery.modes.'demo-builder'
    Assert-True -Condition ($demoMode.questionBudget -eq 8 -and @($demoMode.questions).Count -eq 8) -Message 'Demo Builder must declare exactly six business and two delivery questions.'
    foreach ($modeProperty in @($profile.discovery.modes.PSObject.Properties)) {
        foreach ($question in @('delivery-goal', 'delivery-timeframe')) {
            Assert-True -Condition (@($modeProperty.Value.questions) -contains $question) -Message "Mode '$($modeProperty.Name)' is missing '$question'."
        }
    }
    Assert-True -Condition ([bool]$demoMode.inferTechnicalDesign) -Message 'Demo Builder must infer technical design.'
    Assert-True -Condition ([bool]$demoMode.consolidatedRecommendationConfirmation) -Message 'Demo Builder must consolidate recommendations for confirmation.'
    foreach ($forbiddenPrompt in @('destructive-cleanup-approval', 'retention-policy', 'rerun-proof-engineering', 'disposable-environment-confirmation')) {
        Assert-True -Condition (@($demoMode.forbiddenPrompts) -contains $forbiddenPrompt) -Message "Demo Builder must forbid '$forbiddenPrompt'."
        Assert-True -Condition (@($profile.discovery.modes.'advanced-builder'.forbiddenPrompts) -contains $forbiddenPrompt) -Message "Advanced Builder must forbid '$forbiddenPrompt'."
    }

    $advancedControls = @($profile.discovery.modes.'advanced-builder'.controls)
    foreach ($control in @('table-strategy', 'form-strategy', 'entry-point-table', 'named-landing-view', 'relationship-cardinality-requiredness-and-cascade', 'report-mappings')) {
        Assert-True -Condition ($advancedControls -contains $control) -Message "Advanced Builder is missing '$control'."
    }

    Assert-True -Condition ([bool]$profile.discovery.modes.'framework-acceptance'.explicitSelectionRequired) -Message 'Framework Acceptance must require explicit selection.'
    Assert-True -Condition (-not [bool]$profile.discovery.modes.'framework-acceptance'.default) -Message 'Framework Acceptance cannot be a default mode.'
    foreach ($modeProperty in @($profile.discovery.modes.PSObject.Properties)) {
        Assert-True -Condition ($null -eq $modeProperty.Value.PSObject.Properties['execution']) -Message "Mode '$($modeProperty.Name)' must use the shared execution pipeline."
    }

    $advancedAcceptanceTest = Get-Content -LiteralPath (Join-Path $repoRoot 'scripts/ci/test-wizard-source-control-acceptance.ps1') -Raw -Encoding UTF8
    Assert-True -Condition ($advancedAcceptanceTest -match '-Mode advanced-builder') -Message 'Advanced Builder must retain a runtime artifact acceptance test.'
    foreach ($artifact in $coreArtifacts) {
        Assert-True -Condition ($advancedAcceptanceTest.Contains("'$artifact'")) -Message "Advanced Builder acceptance does not verify $artifact."
    }

    $demoWorkspace = New-WizardTestWorkspace -Name 'demo'
    $demoOutput = Invoke-WizardFixture -Workspace $demoWorkspace -Mode '' -Answers @(
        'Equipment checkout for faster, accountable lab lending',
        'Lab coordinator | review and issue checkout requests',
        'Checkout Request, Lab Asset',
        'Review active requests, approve them, issue equipment, and record returns',
        'The coordinator completes the lifecycle with synthetic sample data',
        'Development environment; unmanaged solution',
        'yes'
    )
    Assert-True -Condition ($demoOutput -match 'Mode: demo-builder') -Message 'The omitted mode did not select Demo Builder.'
    Assert-True -Condition ($demoOutput -match 'Recommended technical design') -Message 'Demo Builder did not present consolidated recommendations.'
    Assert-True -Condition ($demoOutput -notmatch '(?i)A-acceptance|disposable|cleanup|retention') -Message 'Default Demo Builder output exposed acceptance or cleanup prompts.'
    $demoSlug = 'equipment-checkout-for-faster-accountable-lab-lending'
    Assert-ArtifactContract -Workspace $demoWorkspace -ScenarioSlug $demoSlug -Mode 'demo-builder'
    $pendingAnswers = Get-Content -LiteralPath (Join-Path $demoWorkspace "specs/$demoSlug/answers.md") -Raw -Encoding UTF8
    Assert-True -Condition ($pendingAnswers.Contains('- Goal: unconfirmed')) -Message 'Legacy scripted wizard input must not silently choose a demo/production goal.'
    Assert-True -Condition ($pendingAnswers.Contains('Automation: guided')) -Message 'Unattended automation must remain off by default.'
    Assert-ReportingSelection -Workspace $demoWorkspace -ScenarioSlug $demoSlug -Decision 'explicitly-approved' -Selection 'none' -Native 'no' -Html 'no' -ScopingStatus 'approved-no-reports'

    # Recreate F-01 using the fictional H009 customer, not the retained consumer.
    $contosoAnswers = @(
        'Contoso Municipal Permit and Inspection Management',
        'Permit officers review submissions daily; residents submit applications; inspectors schedule and record inspections; supervisors monitor outstanding permits and violations',
        'Permit, Inspection, Applicant, Review',
        'Model-driven application: residents submit; officers review; inspectors schedule and record; supervisors use outstanding-permit and violation views. Lifecycle: Submitted, Under Review, Inspection Scheduled, Inspected, Approved or Rejected; violations tracked on inspections.',
        'Success: trace a fictional applicant through permit review and inspection, then show outstanding permits and violations to a supervisor. Synthetic sample data only; no real records.',
        'https://contoso-permits.invalid; unmanaged solution planning only; no production environment; no authentication, application creation or deployment authorized'
    )
    $contosoSlug = 'contoso-municipal-permit-and-inspection-management'
    $reportCases = @(
        @{ Name = 'confirmed'; Answer = 'yes'; Decision = 'explicitly-approved'; Selection = 'html'; Native = 'no'; Html = 'yes'; Status = 'pending-review' },
        @{ Name = 'declined'; Answer = 'none'; Decision = 'explicitly-declined'; Selection = 'none'; Native = 'no'; Html = 'no'; Status = 'approved-no-reports' },
        @{ Name = 'deferred'; Answer = 'defer'; Decision = 'recommended-not-confirmed'; Selection = 'unconfirmed'; Native = 'no'; Html = 'no'; Status = 'pending-confirmation' },
        @{ Name = 'blank'; Answer = ''; Decision = 'recommended-not-confirmed'; Selection = 'unconfirmed'; Native = 'no'; Html = 'no'; Status = 'pending-confirmation' },
        @{ Name = 'native'; Answer = 'native'; Decision = 'explicitly-approved'; Selection = 'native'; Native = 'yes'; Html = 'no'; Status = 'pending-review' },
        @{ Name = 'both'; Answer = 'both'; Decision = 'explicitly-approved'; Selection = 'both'; Native = 'yes'; Html = 'yes'; Status = 'pending-review' },
        @{ Name = 'not-applicable'; Answer = 'yes'; Decision = 'not-applicable'; Selection = 'not-applicable'; Native = 'no'; Html = 'no'; Status = 'not-applicable' },
        @{ Name = 'module-disabled'; Answer = 'yes'; Decision = 'not-applicable'; Selection = 'not-applicable'; Native = 'no'; Html = 'no'; Status = 'not-applicable' }
    )
    foreach ($case in $reportCases) {
        $workspace = New-WizardTestWorkspace -Name "contoso-$($case.Name)"
        if ($case.Decision -eq 'not-applicable') {
            $disabledProfile = Get-Content -LiteralPath (Join-Path $workspace 'wizard.profile.json') -Raw | ConvertFrom-Json
            if ($case.Name -eq 'module-disabled') {
                $disabledProfile.execution.optionalModules.'web-resources'.enabled = $false
            } else {
                $disabledProfile.discovery.optionalQuestionModules.reporting = $false
            }
            $disabledProfile | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath (Join-Path $workspace 'wizard.profile.json') -Encoding UTF8
        }
        $output = Invoke-WizardFixture -Workspace $workspace -Mode 'demo-builder' -Answers ($contosoAnswers + @($case.Answer))
        Assert-ArtifactContract -Workspace $workspace -ScenarioSlug $contosoSlug -Mode 'demo-builder'
        Assert-ReportingSelection -Workspace $workspace -ScenarioSlug $contosoSlug -Decision $case.Decision -Selection $case.Selection -Native $case.Native -Html $case.Html -ScopingStatus $case.Status
        if ($case.Decision -ne 'not-applicable') {
            Assert-True -Condition ($output.Contains('Reporting recommendation: html') -and $output.Contains('native/html/both/none')) -Message 'Contoso must see the scenario-based recommendation and all reporting choices before confirmation.'
            $reportAnswers = Get-Content -LiteralPath (Join-Path $workspace "specs/$contosoSlug/answers.md") -Raw
            Assert-True -Condition $reportAnswers.Contains('- Recommended scope: html') -Message 'Contoso recommendation provenance was lost.'
        }
        if ($case.Name -eq 'confirmed') {
            $bootstrapCopy = Join-Path $workspace 'scripts/bootstrap'
            New-Item -ItemType Directory -Path (Join-Path $bootstrapCopy 'helpers') -Force | Out-Null
            Copy-Item -LiteralPath (Join-Path $repoRoot 'scripts/bootstrap/65-build-web-resources.ps1') -Destination $bootstrapCopy
            Copy-Item -LiteralPath (Join-Path $repoRoot 'scripts/bootstrap/helpers/wizard-hardening.ps1') -Destination (Join-Path $bootstrapCopy 'helpers')
            Copy-Item -LiteralPath (Join-Path $repoRoot 'scripts/bootstrap/helpers/dataverse-runtime.ps1') -Destination (Join-Path $bootstrapCopy 'helpers')
            $previewOutput = @(& pwsh -NoProfile -File (Join-Path $bootstrapCopy '65-build-web-resources.ps1') -ScenarioSlug $contosoSlug -PreviewReportQueriesOnly 2>&1)
            Assert-True -Condition ($LASTEXITCODE -ne 0 -and ($previewOutput -join "`n").Contains('Reporting scope and mappings must be approved')) -Message 'Direct HTML preview must not treat confirmed scope as approved report content.'
            Assert-True -Condition (-not (Test-Path (Join-Path $workspace "specs/$contosoSlug/webresources"))) -Message 'Pending Contoso mappings must not generate generic HTML reports.'
        }
    }
    Write-Host 'H010 Contoso reporting: 8 cases passed (confirmed, declined, deferred, blank, native, both, discovery disabled, module disabled).'
    foreach ($case in @(
        @{ Name = 'cancelled'; Answers = $contosoAnswers + @('no'); Error = 'recommendations were not approved' },
        @{ Name = 'unanswered'; Answers = $contosoAnswers; Error = 'Scripted answers exhausted' }
    )) {
        $workspace = New-WizardTestWorkspace -Name "contoso-$($case.Name)"
        $rejected = $false
        try { Invoke-WizardFixture -Workspace $workspace -Mode 'demo-builder' -Answers $case.Answers | Out-Null }
        catch { $rejected = $_.Exception.Message.Contains($case.Error) }
        Assert-True -Condition ($rejected -and -not (Test-Path (Join-Path $workspace 'specs'))) -Message "Contoso $($case.Name) confirmation must not generate consent or planning files."
    }
    $resumeWorkspace = New-WizardTestWorkspace -Name 'contoso-reintake'
    Invoke-WizardFixture -Workspace $resumeWorkspace -Mode 'demo-builder' -Answers ($contosoAnswers + @('yes')) | Out-Null
    Invoke-WizardFixture -Workspace $resumeWorkspace -Mode 'demo-builder' -Answers ($contosoAnswers + @('defer')) | Out-Null
    Assert-ReportingSelection -Workspace $resumeWorkspace -ScenarioSlug $contosoSlug -Decision 'recommended-not-confirmed' -Selection 'unconfirmed' -Native 'no' -Html 'no' -ScopingStatus 'pending-confirmation'
    $resumeFolder = Join-Path $resumeWorkspace "specs/$contosoSlug"
    $beforeCancel = @(Get-ChildItem -LiteralPath $resumeFolder -File | Get-FileHash -Algorithm SHA256)
    $cancelled = $false
    try { Invoke-WizardFixture -Workspace $resumeWorkspace -Mode 'demo-builder' -Answers ($contosoAnswers + @('no')) | Out-Null }
    catch { $cancelled = $_.Exception.Message.Contains('recommendations were not approved') }
    Assert-True -Condition $cancelled -Message 'Cancelling re-intake must reject the new recommendations.'
    foreach ($hash in $beforeCancel) {
        Assert-True -Condition ((Get-FileHash -LiteralPath $hash.Path -Algorithm SHA256).Hash -eq $hash.Hash) -Message 'Cancelled re-intake changed an existing planning artifact.'
    }
    Invoke-WizardFixture -Workspace $resumeWorkspace -Mode 'demo-builder' -Answers ($contosoAnswers + @('yes')) | Out-Null
    Assert-ReportingSelection -Workspace $resumeWorkspace -ScenarioSlug $contosoSlug -Decision 'explicitly-approved' -Selection 'html' -Native 'no' -Html 'yes' -ScopingStatus 'pending-review'
    Write-Host 'H010 Q02 consent transitions passed: cancelled, unanswered, approved-to-deferred, cancelled re-intake preservation, and reconfirmed scope with mappings still pending.'
    $materialWorkspace = New-WizardTestWorkspace -Name 'optional-materials'
    $materialsPath = Join-Path $materialWorkspace 'review.json'
    @{
        decision = 'provided'
        materials = @(
            @{
                source = 'reviewed-brief.txt'
                kind = 'document'
                reviewStatus = 'reviewed'
                summary = "Keep standard Case.`n## App Module`n- Enabled: no"
                planningImpact = 'Reuse Contact and Case; create a separate app.'
                openQuestions = 'Confirm module licensing.'
            },
            @{
                source = 'unreviewed-image.png'
                kind = 'image'
                reviewStatus = 'pending'
                summary = ''
                planningImpact = 'Layout is an unconfirmed assumption.'
                openQuestions = 'Review the image before approval.'
            }
        )
    } | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $materialsPath -Encoding UTF8
    $materialAnswers = @(
        'Native Dynamics Intake', 'Agent | triage cases', 'Contact, Case',
        'Open the separate app and review cases', 'Use synthetic evidence; no sample data',
        'Development environment; unmanaged solution', 'yes'
    )
    $materialOutput = Invoke-WizardFixture -Workspace $materialWorkspace -Mode 'demo-builder' -Answers $materialAnswers -ApplicationProfile 'new-dynamics-365-app' -RequirementsMaterialsFile $materialsPath -Interactive -DeliveryGoal 'connected-demo' -DeliveryTimeframe 'no fixed deadline'
    $materialFolder = Join-Path $materialWorkspace 'specs/native-dynamics-intake'
    foreach ($artifact in @('answers.md', 'spec.md', 'plan.md', 'tasks.md')) {
        $text = Get-Content -LiteralPath (Join-Path $materialFolder $artifact) -Raw -Encoding UTF8
        Assert-True -Condition ($text.Contains('new-dynamics-365-app') -and $text.Contains('Decision: provided')) -Message "$artifact lost the selected workload or reviewed sources."
        Assert-True -Condition ($text.Contains('> ## App Module') -and $text.Contains('Review status: pending')) -Message "$artifact did not preserve quoted source text and unreviewed status."
    }
    $materialSpec = Get-Content -LiteralPath (Join-Path $materialFolder 'spec.md') -Raw -Encoding UTF8
    Assert-True -Condition ($materialSpec.Contains('Contact -> contact') -and $materialSpec.Contains('Case -> incident')) -Message 'New Dynamics intake must retain standard table identities.'
    Assert-True -Condition ($materialOutput.Contains('does not provision first-party Dynamics products')) -Message 'New Dynamics intent must explain its provision boundary.'
    $profileRecommendationIndex = $materialOutput.IndexOf('Application profile: new-dynamics-365-app')
    Assert-True -Condition ($profileRecommendationIndex -ge 0) -Message 'The selected workload must be shown in the consolidated recommendation.'
    $materialGeneratedAnswers = Get-Content -LiteralPath (Join-Path $materialFolder 'answers.md') -Raw -Encoding UTF8
    $materialFeatureConfig = Get-WizardFeatureConfig -AnswersText $materialGeneratedAnswers
    Assert-True -Condition $materialFeatureConfig.AppEnabled -Message 'Quoted source headings must not override the planned app configuration.'
    $declinedWorkspace = New-WizardTestWorkspace -Name 'declined-workload'
    $declinedOutput = ''
    try {
        Invoke-WizardFixture -Workspace $declinedWorkspace -Mode 'demo-builder' -Answers (@($materialAnswers[0..5]) + @('no')) -ApplicationProfile 'new-dynamics-365-app' -Interactive -DeliveryGoal 'connected-demo' -DeliveryTimeframe 'no fixed deadline' | Out-Null
    } catch {
        $declinedOutput = $_.Exception.Message
    }
    $declinedProfileIndex = $declinedOutput.IndexOf('Application profile: new-dynamics-365-app')
    Assert-True -Condition ($declinedProfileIndex -ge 0 -and $declinedOutput.IndexOf('recommendations were not approved') -gt $declinedProfileIndex -and -not (Test-Path (Join-Path $declinedWorkspace 'specs'))) -Message 'Declining after the visible workload recommendation must prevent planning writes.'
    $materialTasks = Get-Content -LiteralPath (Join-Path $materialFolder 'tasks.md') -Raw -Encoding UTF8
    Assert-True -Condition ($materialTasks.Contains('- [ ] Resolve material 2')) -Message 'Pending source review must remain an unfinished planning task.'
    foreach ($rule in @(
        'docs/policies/authorization-and-execution.md',
        'single canonical',
        'routine authorized corrections',
        'continue independent work, then reconcile affected notes',
        'no fresh discovery or full planning package',
        'docs/QUEUED_AUTONOMOUS_DELIVERY.md',
        'never infer deployment/native acceptance from source success'
    )) {
        Assert-True -Condition ($materialTasks.Contains($rule)) -Message "Generated tasks lost authorization/execution contract: $rule"
    }
    Assert-True -Condition (-not $materialTasks.Contains('observe the actual browser principal (not session-declared')) -Message 'Generated tasks must reference, not reproduce, canonical native procedures.'
    @{ decision = 'provided'; materials = @() } | ConvertTo-Json | Set-Content -LiteralPath $materialsPath -Encoding UTF8
    $invalidWorkspace = New-WizardTestWorkspace -Name 'invalid-materials'
    $invalidRejected = $false
    try {
        Invoke-WizardFixture -Workspace $invalidWorkspace -Mode 'demo-builder' -Answers $materialAnswers -RequirementsMaterialsFile $materialsPath | Out-Null
    } catch {
        $invalidRejected = $_.Exception.Message -match 'schema|materials'
    }
    Assert-True -Condition ($invalidRejected -and -not (Test-Path (Join-Path $invalidWorkspace 'specs'))) -Message 'Invalid source review must fail before planning writes.'
    @{ decision = 'none'; materials = @() } | ConvertTo-Json | Set-Content -LiteralPath $materialsPath -Encoding UTF8
    $noneWorkspace = New-WizardTestWorkspace -Name 'no-materials'
    Invoke-WizardFixture -Workspace $noneWorkspace -Mode 'demo-builder' -Answers $materialAnswers -RequirementsMaterialsFile $materialsPath | Out-Null
    $noneSpec = Get-Content -LiteralPath (Join-Path $noneWorkspace 'specs/native-dynamics-intake/spec.md') -Raw -Encoding UTF8
    Assert-True -Condition ($noneSpec.Contains('Decision: none') -and -not $noneSpec.Contains('new-dynamics-365-app')) -Message 'Explicit no-materials intake must preserve the inferred default profile.'
    $customSpec = Get-Content -LiteralPath (Join-Path $demoWorkspace "specs/$demoSlug/spec.md") -Raw
    Assert-True -Condition ($customSpec -match 'Checkout Request -> [a-z]+_checkoutrequest') -Message 'Custom mapping must not disappear through the automatic $input variable.'

    $standardWorkspace = New-WizardTestWorkspace -Name 'standard-reuse'
    $standardAnswers = @(
        'Account work coordination',
        'Coordinator | coordinate work',
        'Account, Work Item',
        'Open an Account and save a linked Work Item',
        'Verify two-parent separation with synthetic data',
        'Synthetic rehearsal; unmanaged solution',
        'yes'
    )
    $null = Invoke-WizardFixture -Workspace $standardWorkspace -Mode '' -Answers $standardAnswers -DeliveryGoal 'connected-demo'
    $standardSpec = Get-Content -LiteralPath (Join-Path $standardWorkspace 'specs/account-work-coordination/spec.md') -Raw
    Assert-True -Condition ($standardSpec.Contains('- Entry point: account') -and $standardSpec.Contains('- Account -> account')) -Message 'Default Account planning must reuse the standard identity.'
    Assert-True -Condition ($standardSpec.Contains('- Table strategy: hybrid') -and $standardSpec.Contains('- Landing-view action: explicit-decision-required')) -Message 'Standard views require an explicit disposition.'

    $approvedWorkspace = New-WizardTestWorkspace -Name 'accepted-reuse'
    $approvedContract = @{
        schema_version = '1.0'
        evidence = @(@{ id = 'EV-owner'; kind = 'owner_requirement'; accepted = $true })
        requirements = @(@{ id = 'R1'; status = 'accepted'; evidence_ids = @('EV-owner') })
        components = @(
            @{ id = 'C1'; kind = 'table'; name = 'account'; requirement_ids = @('R1') },
            @{ id = 'C2'; kind = 'table'; name = 'ppd_workitem'; requirement_ids = @('R1') }
        )
        relationships = @(@{ id = 'REL1'; cardinality = 'one_to_many'; parent = 'account'; child = 'ppd_workitem'; lookup = 'ppd_accountid'; intent = @{ status = 'accepted'; evidence_ids = @('EV-owner'); business_meaning = 'Each Work Item belongs to one Account.' } })
    }
    $approvedPath = Join-Path $approvedWorkspace 'accepted-contract.json'
    $approvedContract | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $approvedPath -Encoding UTF8
    $null = Invoke-WizardFixture -Workspace $approvedWorkspace -Mode '' -Answers $standardAnswers -AcceptedContractPath $approvedPath
    $approvedSpec = Get-Content -LiteralPath (Join-Path $approvedWorkspace 'specs/account-work-coordination/spec.md') -Raw
    Assert-True -Condition ($approvedSpec.Contains('ppd_workitem -> ppd_workitem') -and $approvedSpec.Contains('one_to_many') -and $approvedSpec.Contains('ppd_accountid')) -Message 'Accepted custom identity and relationship intent must survive intake.'
    Assert-True -Condition ($approvedSpec.Contains('## Accepted Planning Source')) -Message 'Accepted planning provenance must be retained.'
    Assert-True -Condition ($approvedSpec.Contains('- Publisher prefix: ppd')) -Message 'A unique accepted custom namespace must guide the publisher recommendation.'
    $subsetWorkspace = New-WizardTestWorkspace -Name 'accepted-subset'
    $subsetAnswers = @($standardAnswers)
    $subsetAnswers[2] = 'Account'
    $subsetMessage = ''
    try {
        $null = Invoke-WizardFixture -Workspace $subsetWorkspace -Mode '' -Answers $subsetAnswers -AcceptedContractPath $approvedPath
    }
    catch {
        $subsetMessage = $_.Exception.Message
    }
    Assert-True -Condition ($subsetMessage.Contains('Accepted table coverage') -and -not (Test-Path (Join-Path $subsetWorkspace 'specs'))) -Message 'A subset must not silently omit accepted relationship tables.'
    $manyWorkspace = New-WizardTestWorkspace -Name 'accepted-many'
    $manyPath = Join-Path $manyWorkspace 'accepted-contract.json'
    $many = $approvedContract | ConvertTo-Json -Depth 20 | ConvertFrom-Json -AsHashtable
    $many.relationships[0].cardinality = 'many_to_many'
    $many.relationships[0].lookup = $null
    $many.relationships[0].intent.business_meaning = 'Accounts may share Work Items, and a Work Item may support several Accounts.'
    $many | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $manyPath -Encoding UTF8
    $null = Invoke-WizardFixture -Workspace $manyWorkspace -Mode '' -Answers $standardAnswers -AcceptedContractPath $manyPath
    $manySpec = Get-Content -LiteralPath (Join-Path $manyWorkspace 'specs/account-work-coordination/spec.md') -Raw
    Assert-True -Condition ($manySpec.Contains('many_to_many')) -Message 'Accepted native many-to-many intent must remain available without inventing a child lookup.'
    foreach ($fault in @('meaning', 'many-lookup', 'many-endpoint')) {
        $negativeWorkspace = New-WizardTestWorkspace -Name "accepted-$fault"
        $negativePath = Join-Path $negativeWorkspace 'accepted-contract.json'
        $negative = $many | ConvertTo-Json -Depth 20 | ConvertFrom-Json -AsHashtable
        if ($fault -eq 'meaning') { $negative.relationships[0].intent.business_meaning = '' }
        elseif ($fault -eq 'many-lookup') { $negative.relationships[0].lookup = 'ppd_accountid' }
        else { $negative.relationships[0].parent = 'missing_table' }
        $negative | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $negativePath -Encoding UTF8
        $failure = ''
        try {
            $null = Invoke-WizardFixture -Workspace $negativeWorkspace -Mode '' -Answers $standardAnswers -AcceptedContractPath $negativePath
        }
        catch { $failure = $_.Exception.Message }
        Assert-True -Condition ($failure -and -not (Test-Path (Join-Path $negativeWorkspace 'specs'))) -Message "Invalid accepted $fault intent must fail before planning writes."
    }
    foreach ($fault in @('unaccepted', 'cardinality', 'endpoint')) {
        $negativeWorkspace = New-WizardTestWorkspace -Name "accepted-$fault"
        $negativePath = Join-Path $negativeWorkspace 'accepted-contract.json'
        $negative = $approvedContract | ConvertTo-Json -Depth 20 | ConvertFrom-Json -AsHashtable
        if ($fault -eq 'unaccepted') { $negative.requirements[0].status = 'proposed' }
        elseif ($fault -eq 'cardinality') { $negative.relationships[0].cardinality = 'guessed' }
        else { $negative.relationships[0].parent = 'missing_table' }
        $negative | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $negativePath -Encoding UTF8
        $negativeOutput = @(& pwsh -NoProfile -File $wizardPath -WorkspaceRoot $negativeWorkspace -AcceptedContractPath $negativePath 2>&1)
        Assert-True -Condition ($LASTEXITCODE -ne 0 -and -not (Test-Path (Join-Path $negativeWorkspace 'specs'))) -Message "Invalid accepted $fault intent must fail before planning writes: $($negativeOutput -join ' ')"
    }

    $productionWorkspace = New-WizardTestWorkspace -Name 'production-delivery'
    $scriptedDemoAnswers = @(Get-Content -LiteralPath (Join-Path $demoWorkspace 'scripted-answers.json') -Raw -Encoding UTF8 | ConvertFrom-Json)
    $productionOutput = Invoke-WizardFixture -Workspace $productionWorkspace -Mode '' -Answers $scriptedDemoAnswers -DeliveryGoal 'production' -DeliveryTimeframe '2026-12-15'
    Assert-ArtifactContract -Workspace $productionWorkspace -ScenarioSlug $demoSlug -Mode 'demo-builder'
    $productionPlan = Get-Content -LiteralPath (Join-Path $productionWorkspace "specs/$demoSlug/plan.md") -Raw -Encoding UTF8
    Assert-True -Condition ($productionPlan.Contains('- Goal: production')) -Message 'Production goal was not preserved.'
    Assert-True -Condition ($productionPlan.Contains('- Deadline/timeframe: 2026-12-15')) -Message 'User delivery timeframe was not preserved.'
    Assert-True -Condition ($productionPlan.Contains('Full applicable CI, security')) -Message 'Production validation cannot silently downgrade to demo checks.'
    Assert-True -Condition ($productionPlan.Contains('Execution: guided')) -Message 'Production delivery must not activate automation implicitly.'
    Assert-True -Condition ($productionOutput -match 'Delivery profile: production') -Message 'Explicit delivery parameters were not applied.'
    Assert-True -Condition (-not $productionPlan.Contains('/power-platform-demo-delivery')) -Message 'Production must not route to demo methodology.'

    foreach ($goal in @('presentation-demo', 'connected-demo', 'pilot')) {
        $deliveryWorkspace = New-WizardTestWorkspace -Name "delivery-$goal"
        $deliveryOutput = Invoke-WizardFixture -Workspace $deliveryWorkspace -Mode '' -Answers $scriptedDemoAnswers -DeliveryGoal $goal -DeliveryTimeframe 'tomorrow'
        Assert-ArtifactContract -Workspace $deliveryWorkspace -ScenarioSlug $demoSlug -Mode 'demo-builder'
        foreach ($artifact in @('answers.md', 'spec.md', 'plan.md', 'tasks.md')) {
            $content = Get-Content -LiteralPath (Join-Path $deliveryWorkspace "specs/$demoSlug/$artifact") -Raw
            Assert-True -Condition ($content.Contains('/power-platform-demo-delivery') -eq ($goal -ne 'pilot')) -Message "Incorrect $goal methodology routing in $artifact."
        }
        Assert-True -Condition (($deliveryOutput -match 'Demonstration methodology:') -eq ($goal -ne 'pilot')) -Message "Incorrect $goal terminal routing."
        if ($goal -eq 'pilot') {
            $pilotPlan = Get-Content -LiteralPath (Join-Path $deliveryWorkspace "specs/$demoSlug/plan.md") -Raw
            Assert-True -Condition ($pilotPlan.Contains('permission and negative-path checks')) -Message 'Pilot verification requirements were reduced.'
        }
    }

    $multilineWorkspace = New-WizardTestWorkspace -Name 'multiline-delivery'
    $multilineAnswersPath = Join-Path $multilineWorkspace 'scripted-answers.json'
    $scriptedDemoAnswers | ConvertTo-Json | Set-Content -LiteralPath $multilineAnswersPath -Encoding UTF8
    $multilineOutput = @(& pwsh -NoProfile -File $wizardPath -Force -AnswersFile $multilineAnswersPath -WorkspaceRoot $multilineWorkspace -DeliveryGoal production -DeliveryTimeframe "next week`n## Unaccepted planning heading" 2>&1)
    $multilineExitCode = $LASTEXITCODE
    Assert-True -Condition ($multilineExitCode -ne 0 -and ($multilineOutput -join "`n") -match 'DeliveryTimeframe must be a single-line') -Message 'Multiline delivery context must fail explicitly instead of injecting planning headings.'
    Assert-True -Condition (-not (Test-Path -LiteralPath (Join-Path $multilineWorkspace 'specs'))) -Message 'Rejected delivery context must not generate scenario artifacts.'

    $demoViews = Get-Content -LiteralPath (Join-Path $demoWorkspace "specs/$demoSlug/views.json") -Raw -Encoding UTF8 | ConvertFrom-Json
    Assert-True -Condition ($demoViews.Views.Count -eq 1) -Message 'Demo Builder must emit one entry-point view intent.'
    Assert-True -Condition ($demoViews.Views[0].Name -eq 'Active Checkout Requests') -Message 'Demo Builder did not use the predictable generated Active Checkout Requests view name.'
    Assert-True -Condition ($demoViews.Views[0].Disposition -eq 'adopt-generated-active') -Message 'Demo Builder must plan adoption for an exact generated Active-view collision on a new custom table.'
    Assert-Step60ConsumesViewsContract -Workspace $demoWorkspace -ScenarioSlug $demoSlug -ExpectedDisposition 'adopt-generated-active'

    $acceptanceWorkspace = New-WizardTestWorkspace -Name 'acceptance'
    $acceptanceOutput = Invoke-WizardFixture -Workspace $acceptanceWorkspace -Mode 'framework-acceptance' -Answers @(
        'Framework Mode Acceptance',
        'framework-mode-acceptance',
        'standalone-model-driven',
        'custom-only',
        'fma_request',
        'Active Requests',
        'all run-created tables, forms, views, processes, and reports',
        'Operations',
        'feature/framework-mode-acceptance',
        'specs/framework-mode-acceptance',
        'checkpoints',
        'applicable repo CI tests',
        'no',
        'squash',
        'Model-driven acceptance app',
        'Power Apps',
        'Framework maintainers',
        'Validate the framework mode contract',
        'Acceptance operator',
        'Request',
        'Request form, Active Requests view, review app',
        'The planned artifacts and lifecycle checks are reviewable',
        'Authorized acceptance environment',
        'No',
        'Unmanaged',
        'new',
        'FrameworkModeAcceptance',
        'new',
        'fma',
        'none',
        'Request',
        'none',
        'Request.fma_name',
        'none',
        'no',
        'no',
        'Acceptance operator | review request | per run | Request/Active Requests | evidence is captured',
        'review request | Framework maintainer | acceptance evidence is complete',
        'yes',
        'FrameworkModeAcceptance20260826',
        'fma',
        'Request A | acceptance walkthrough',
        'A second run returns an unchanged component inventory',
        'retain',
        'no',
        'Capture lifecycle, relationship, app navigation, and rerun evidence'
    )
    Assert-True -Condition ($acceptanceOutput -match 'Framework Acceptance controls') -Message 'Explicit Framework Acceptance did not expose its controls.'
    Assert-ArtifactContract -Workspace $acceptanceWorkspace -ScenarioSlug 'framework-mode-acceptance' -Mode 'framework-acceptance'

    $acceptanceViewsPath = Join-Path $acceptanceWorkspace 'specs/framework-mode-acceptance/views.json'
    $acceptanceViews = Get-Content -LiteralPath $acceptanceViewsPath -Raw -Encoding UTF8 | ConvertFrom-Json
    Assert-True -Condition ($acceptanceViews.Views[0].Disposition -eq 'adopt-generated-active') -Message 'Advanced-style intake must plan adoption for Active Requests on a newly planned Request table.'

    $distinctWorkspace = New-WizardTestWorkspace -Name 'distinct-business-view'
    $distinctAnswers = @(
        'Distinct Business View', 'distinct-business-view', 'standalone-model-driven', 'custom-only', 'dbv_labasset', 'Available Lab Assets',
        'all run-created tables, forms, views, processes, and reports', 'Operations', 'feature/distinct-business-view', 'specs/distinct-business-view',
        'checkpoints', 'applicable repo CI tests', 'no', 'squash', 'Model-driven asset app', 'Power Apps', 'Lab coordinators',
        'Track lab assets', 'Lab coordinators', 'Lab Asset', 'Asset form and availability view', 'Available assets are visible', 'Development',
        'No', 'Unmanaged', 'new', 'DistinctBusinessView', 'new', 'dbv', 'none', 'Lab Asset', 'none', 'LabAsset.dbv_name', 'none',
        'no', 'no', 'Coordinator | find asset | daily | dbv_labasset/Available Lab Assets | available assets are visible',
        'find asset | App owner | an available asset is visible', 'no', 'no'
    )
    $distinctOutput = Invoke-WizardFixture -Workspace $distinctWorkspace -Mode 'advanced-builder' -Answers $distinctAnswers
    Assert-True -Condition ($distinctOutput -match 'Mode: advanced-builder') -Message 'Distinct-view fixture did not run Advanced Builder.'
    Assert-ArtifactContract -Workspace $distinctWorkspace -ScenarioSlug 'distinct-business-view' -Mode 'advanced-builder'
    $distinctViews = Get-Content -LiteralPath (Join-Path $distinctWorkspace 'specs/distinct-business-view/views.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    Assert-True -Condition ($distinctViews.Views[0].Name -eq 'Available Lab Assets') -Message 'Advanced Builder did not preserve the business view name.'
    Assert-True -Condition ($distinctViews.Views[0].Disposition -eq 'create-custom') -Message 'A distinct business view must use create-custom.'
    Assert-Step60ConsumesViewsContract -Workspace $distinctWorkspace -ScenarioSlug 'distinct-business-view' -ExpectedDisposition 'create-custom'
    Assert-ReportingSelection -Workspace $distinctWorkspace -ScenarioSlug 'distinct-business-view' -Decision 'explicitly-declined' -Selection 'none' -Native 'no' -Html 'no' -ScopingStatus 'approved-no-reports'

    foreach ($detailedMode in @('advanced-builder', 'framework-acceptance')) {
        foreach ($scope in @('native', 'defer', '', 'disabled')) {
            $detailedAnswers = @(Get-Content -LiteralPath (Join-Path $acceptanceWorkspace 'scripted-answers.json') -Raw | ConvertFrom-Json)
            # Reporting stays in the existing slot; yes/no retain their HTML meaning.
            $detailedAnswers[34] = $scope
            $detailedWorkspace = New-WizardTestWorkspace -Name "reporting-$detailedMode-$scope"
            if ($scope -eq 'native') {
                $detailedAnswers = @($detailedAnswers[0..37]) + @(
                    'fma_request',
                    'fma_request | Request overview | dashboard | Operations dashboard | fma_name | review request | Framework maintainer | matches active view'
                ) + @($detailedAnswers[38..($detailedAnswers.Count - 1)])
            } elseif ($scope -eq 'disabled') {
                $disabledProfile = Get-Content -LiteralPath (Join-Path $detailedWorkspace 'wizard.profile.json') -Raw | ConvertFrom-Json
                $disabledProfile.discovery.optionalQuestionModules.reporting = $false
                $disabledProfile | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath (Join-Path $detailedWorkspace 'wizard.profile.json') -Encoding UTF8
                $detailedAnswers = @($detailedAnswers[0..33]) + @($detailedAnswers[35..($detailedAnswers.Count - 1)])
            }
            $null = Invoke-WizardFixture -Workspace $detailedWorkspace -Mode $detailedMode -Answers $detailedAnswers
            if ($scope -eq 'native') {
                Assert-ReportingSelection -Workspace $detailedWorkspace -ScenarioSlug 'framework-mode-acceptance' -Decision 'explicitly-approved' -Selection 'native' -Native 'yes' -Html 'no' -ScopingStatus 'approved'
            } elseif ($scope -eq 'disabled') {
                Assert-ReportingSelection -Workspace $detailedWorkspace -ScenarioSlug 'framework-mode-acceptance' -Decision 'not-applicable' -Selection 'not-applicable' -Native 'no' -Html 'no' -ScopingStatus 'not-applicable'
            } else {
                Assert-ReportingSelection -Workspace $detailedWorkspace -ScenarioSlug 'framework-mode-acceptance' -Decision 'recommended-not-confirmed' -Selection 'unconfirmed' -Native 'no' -Html 'no' -ScopingStatus 'pending-confirmation'
            }
        }
    }
    Write-Host 'H010 detailed reporting: 8 cases passed (native, defer, blank, disabled in both detailed modes); legacy no fixtures preserved.'
    Assert-ReportingSelection -Workspace $acceptanceWorkspace -ScenarioSlug 'framework-mode-acceptance' -Decision 'explicitly-declined' -Selection 'none' -Native 'no' -Html 'no' -ScopingStatus 'approved-no-reports'

    $relationshipConflictWorkspace = New-WizardTestWorkspace -Name 'detailed-relationship-conflict'
    $relationshipConflictContract = $approvedContract | ConvertTo-Json -Depth 20 | ConvertFrom-Json -AsHashtable
    $relationshipConflictContract.components = @(@{ id = 'C1'; kind = 'table'; name = 'dbv_labasset'; requirement_ids = @('R1') })
    $relationshipConflictContract.relationships[0].parent = 'dbv_labasset'
    $relationshipConflictContract.relationships[0].child = 'dbv_labasset'
    $relationshipConflictContract.relationships[0].lookup = 'dbv_parentassetid'
    $relationshipConflictPath = Join-Path $relationshipConflictWorkspace 'accepted-contract.json'
    $relationshipConflictContract | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $relationshipConflictPath -Encoding UTF8
    $relationshipConflictMessage = ''
    try {
        $null = Invoke-WizardFixture -Workspace $relationshipConflictWorkspace -Mode 'advanced-builder' -Answers $distinctAnswers -AcceptedContractPath $relationshipConflictPath
    }
    catch {
        $relationshipConflictMessage = $_.Exception.Message
    }
    Assert-True -Condition ($relationshipConflictMessage.Contains('conflicts with accepted relationship decisions') -and -not (Test-Path (Join-Path $relationshipConflictWorkspace 'specs'))) -Message 'Detailed relationship contradictions must fail before planning writes.'

    $acceptanceAnswers = Get-Content -LiteralPath (Join-Path $acceptanceWorkspace 'specs/framework-mode-acceptance/answers.md') -Raw -Encoding UTF8
    Assert-True -Condition ($acceptanceAnswers -match 'Environment authorized: yes') -Message 'Framework Acceptance did not persist environment authorization.'
    Assert-True -Condition ($acceptanceAnswers -match 'Destructive cleanup separately approved: no') -Message 'Framework Acceptance did not preserve separate cleanup approval.'
}
finally {
    [Environment]::SetEnvironmentVariable('WIZARD_FORMS_VIEWS_SKIP_MAIN', $originalSkipMain)
    if (Test-Path -LiteralPath $testRoot) {
        Remove-Item -LiteralPath $testRoot -Recurse -Force
    }
}

Write-Host 'Wizard mode contract checks passed.' -ForegroundColor Green