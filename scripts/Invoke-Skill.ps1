<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-grant-rfp-technical-proposal.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-grant-rfp-technical-proposal'
)

$ErrorActionPreference = 'Stop'
$SkillId = '410'
$SkillSlug = 'doc-grant-rfp-technical-proposal'
$RepoUrl = 'https://github.com/vbc-official/doc-grant-rfp-technical-proposal.git'

$RequiredInputs = @(
    @{ Field = 'RFP / Grant Requirements'; Detail = 'Solicitation document, scoring criteria, mandatory compliance items, and submission deadline.' },
    @{ Field = 'Solution & Differentiators'; Detail = 'Proposed technical architecture, product capabilities, and 3-5 core win themes.' },
    @{ Field = 'Proof Points & Case Studies'; Detail = 'Verified customer outcomes, uptime SLAs, security certifications (SOC 2, ISO), and team credentials.' },
    @{ Field = 'Scope, Timeline & Pricing Model'; Detail = 'Delivery phases, milestones, assumptions, and commercial/budget structure.' }
)
$Checklist = @(
    'Requirement Compliance & Traceability Matrix mapped to proposal sections.',
    'Executive Summary anchored on buyer outcomes and 3-5 win themes.',
    'Complete Technical Approach, Implementation Timeline, Governance, and Risk Register.',
    'Final compliance check passed against rubric, page limits, and mandatory ''shall'' items.'
)

$WorkflowSteps = @(
    @{ Step = 'Build the Compliance & Traceability Matrix'; Actions = @('Extract every mandatory (''shall'', ''must'') requirement and scoring criterion into a traceability table.', 'Map each requirement ID to the exact proposal section and owner responsible for answering it.') },
    @{ Step = 'Draft the Executive Summary Around Win Themes'; Actions = @('Open with the buyer''s stated problem and business outcomes, not your company history.', 'Weave 3-5 differentiated win themes (e.g., faster time-to-value, zero-downtime migration, verified compliance) into clear value statements.') },
    @{ Step = 'Write the Technical Approach and Implementation Plan'; Actions = @('Mirror the RFP section numbering verbatim and answer every sub-question directly in the opening sentence of each subsection.', 'Detail architecture, security/data handling, integration plan, and phased rollout milestones with clear acceptance criteria.') },
    @{ Step = 'Document Assumptions, Risks, and Governance'; Actions = @('State explicit client responsibilities and technical assumptions to prevent scope creep.', 'Present a risk register showing top delivery risks, owners, and proactive mitigations.') },
    @{ Step = 'Run a Red-Team Scoring and Compliance Audit'; Actions = @('Score the draft strictly against the buyer''s evaluation rubric to catch weak or unsubstantiated sections.', 'Verify 100% of mandatory requirements, page limits, and formatting constraints before submission.') }
)
$Rules = @(
    'FBP Pattern: For every major requirement, state Feature -> Benefit to Buyer -> Proof (metric or certification).',
    'Mirror Rule: Use the buyer''s exact terminology and section numbers so evaluators never hunt for answers.',
    'Zero Unanswered ''Shalls'': Every mandatory item must have an explicit ''Compliant'' or ''Partial/Alternative'' response.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing Compliant, Persuasive RFP Responses and Technical Proposals'
            Category = 'Technical & Business Writing'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
