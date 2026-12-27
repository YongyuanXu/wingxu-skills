$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$copilotRoot = Join-Path $HOME '.copilot'
$skillSource = Join-Path $repositoryRoot '.github\skills\session-continuity\SKILL.md'
$skillDirectory = Join-Path $copilotRoot 'skills\session-continuity'
$instructionsPath = Join-Path $copilotRoot 'copilot-instructions.md'
$instructionsBlockPath = Join-Path $repositoryRoot 'templates\global-instructions.block.md'
$contextRoot = Join-Path $copilotRoot 'session-context'
$projectsDirectory = Join-Path $contextRoot 'projects'
$indexPath = Join-Path $contextRoot 'index.md'
$indexTemplatePath = Join-Path $repositoryRoot 'templates\session-context-index.md'
$summaryTemplatePath = Join-Path $repositoryRoot 'templates\workspace-summary.md'
$workspaceName = Split-Path -Leaf $repositoryRoot
$summaryPath = Join-Path $projectsDirectory ($workspaceName + '.md')
$startMarker = '<!-- wingxu-skills:session-continuity:start -->'
$endMarker = '<!-- wingxu-skills:session-continuity:end -->'
$managedPattern = '(?s)<!-- wingxu-skills:session-continuity:start -->.*?<!-- wingxu-skills:session-continuity:end -->'

if (-not (Test-Path -LiteralPath $skillSource)) {
    throw "Skill source not found: $skillSource"
}

if (-not (Test-Path -LiteralPath $instructionsBlockPath)) {
    throw "Instructions template not found: $instructionsBlockPath"
}

if (-not (Test-Path -LiteralPath $indexTemplatePath)) {
    throw "Context index template not found: $indexTemplatePath"
}

if (-not (Test-Path -LiteralPath $summaryTemplatePath)) {
    throw "Workspace summary template not found: $summaryTemplatePath"
}

New-Item -ItemType Directory -Force -Path $skillDirectory | Out-Null
New-Item -ItemType Directory -Force -Path $projectsDirectory | Out-Null
Copy-Item -LiteralPath $skillSource -Destination (Join-Path $skillDirectory 'SKILL.md') -Force

if (-not (Test-Path -LiteralPath $indexPath)) {
    Copy-Item -LiteralPath $indexTemplatePath -Destination $indexPath
}

if (-not (Test-Path -LiteralPath $summaryPath)) {
    $summary = Get-Content -LiteralPath $summaryTemplatePath -Raw
    $summary = $summary.Replace('- Workspace:', "- Workspace: $repositoryRoot")
    $summary = $summary.Replace('- Repository:', "- Repository: $workspaceName")
    $summary = $summary.Replace('- Updated:', "- Updated: $(Get-Date -Format 'yyyy-MM-dd')")
    Set-Content -LiteralPath $summaryPath -Value $summary -Encoding UTF8
}

$index = Get-Content -LiteralPath $indexPath -Raw
if (-not $index.Contains($repositoryRoot)) {
    $index += "| $repositoryRoot | $workspaceName | $summaryPath | $(Get-Date -Format 'yyyy-MM-dd') |`r`n"
    Set-Content -LiteralPath $indexPath -Value $index -Encoding UTF8
}

$instructionsBlock = Get-Content -LiteralPath $instructionsBlockPath -Raw
if (Test-Path -LiteralPath $instructionsPath) {
    $instructions = Get-Content -LiteralPath $instructionsPath -Raw
} else {
    $instructions = ''
}

if ($instructions -match $managedPattern) {
    $instructions = $instructions -replace $managedPattern, $instructionsBlock
} elseif ($instructions.Contains($startMarker) -or $instructions.Contains($endMarker)) {
    throw 'The existing managed instructions block is incomplete; leaving it untouched.'
} else {
    if ($instructions.Length -gt 0) {
        $instructions += "`r`n`r`n"
    }

    $instructions += $instructionsBlock
}

Set-Content -LiteralPath $instructionsPath -Value $instructions -Encoding UTF8

Write-Host "Installed personal skill: $skillDirectory"
Write-Host "Personal instructions: $instructionsPath"
Write-Host "Local context index: $indexPath"
