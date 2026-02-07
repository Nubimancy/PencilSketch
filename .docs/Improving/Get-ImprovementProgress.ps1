# Get-ImprovementProgress.ps1
# Analyzes improvement-progress.json and review findings to identify next actionable improvements

param(
    [switch]$Detailed,
    [switch]$MechanicalOnly,
    [switch]$DecisionsOnly,
    [string]$Extension,
    [string]$Category
)

$ErrorActionPreference = 'Stop'

# Paths - script is at .docs/Improving/, so go up two levels to repo root
$rootPath = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$improvingPath = "$rootPath\.docs\Improving"
$reviewingPath = "$rootPath\.docs\Reviewing\ByModule"
$progressFile = "$improvingPath\improvement-progress.json"
$checklistFile = "$improvingPath\improvement-checklist.md"

Write-Host "`n=== Nubimancy Code Improvement Progress ===" -ForegroundColor Cyan
Write-Host "Analysis Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n" -ForegroundColor Gray

# Initialize progress tracking if it doesn't exist
if (-not (Test-Path $progressFile)) {
    Write-Host "Creating initial improvement-progress.json..." -ForegroundColor Yellow

    # Scan all review files to build initial structure
    $reviewFiles = Get-ChildItem -Path $reviewingPath -Filter "*.md" -File

    $progress = @{
        lastUpdated = Get-Date -Format 'yyyy-MM-dd'
        extensions = @{}
        overallStats = @{
            totalIssues = 0
            fixedIssues = 0
            mechanicalPending = 0
            decisionsPending = 0
        }
    }

    foreach ($reviewFile in $reviewFiles) {
        # Parse filename: ExtensionName-ModuleName.md
        $fileName = $reviewFile.BaseName
        if ($fileName -match '^(.+?)-(.+)$') {
            $extName = $Matches[1]
            $moduleName = $Matches[2]

            if (-not $progress['extensions'].ContainsKey($extName)) {
                $progress['extensions'][$extName] = @{
                    modules = @{}
                    totalIssues = 0
                    fixedIssues = 0
                }
            }

            # Parse review file for issue count
            $content = Get-Content $reviewFile.FullName -Raw
            $issueCount = 0
            if ($content -match 'Total Issues:\s*(\d+)') {
                $issueCount = [int]$Matches[1]
            } elseif ($content -match '\*\*Issue Count:\*\*\s*(\d+)') {
                $issueCount = [int]$Matches[1]
            }

            $progress['extensions'][$extName]['modules'][$moduleName] = @{
                status = 'not-started'
                issueCount = $issueCount
                fixedCount = 0
                mechanicalFixes = @{
                    completed = @()
                    pending = @()
                }
                semiAutomatedFixes = @{
                    completed = @()
                    pending = @()
                }
                pendingDecisions = @()
                lastUpdated = $null
            }

            $progress['extensions'][$extName]['totalIssues'] += $issueCount
            $progress['overallStats']['totalIssues'] += $issueCount
        }
    }

    $progress | ConvertTo-Json -Depth 10 | Set-Content $progressFile
    Write-Host "Created $progressFile with $($reviewFiles.Count) modules`n" -ForegroundColor Green
}

# Load progress
$progress = Get-Content $progressFile -Raw | ConvertFrom-Json

# Calculate statistics
$totalExtensions = @($progress.extensions.PSObject.Properties).Count
$completedExtensions = 0
$totalModules = 0
$completedModules = 0
$inProgressModules = 0
$totalIssues = $progress.overallStats.totalIssues
$fixedIssues = $progress.overallStats.fixedIssues
$percentComplete = if ($totalIssues -gt 0) { [math]::Round(($fixedIssues / $totalIssues) * 100, 1) } else { 0 }

foreach ($ext in $progress.extensions.PSObject.Properties) {
    $moduleCount = @($ext.Value.modules.PSObject.Properties).Count
    $totalModules += $moduleCount

    $extCompleted = 0
    $extInProgress = 0
    foreach ($module in $ext.Value.modules.PSObject.Properties) {
        switch ($module.Value.status) {
            'completed' { $completedModules++; $extCompleted++ }
            'in-progress' { $inProgressModules++; $extInProgress++ }
        }
    }

    if ($extCompleted -eq $moduleCount) {
        $completedExtensions++
    }
}

# Overall Progress Summary
Write-Host "OVERALL PROGRESS" -ForegroundColor Cyan
Write-Host "=================" -ForegroundColor Cyan
Write-Host "Extensions:       $completedExtensions / $totalExtensions complete" -ForegroundColor White
Write-Host "Modules:          $completedModules / $totalModules complete, $inProgressModules in progress" -ForegroundColor White
Write-Host "Issues Fixed:     $fixedIssues / $totalIssues ($percentComplete%)" -ForegroundColor White
Write-Host "Last Updated:     $($progress.lastUpdated)" -ForegroundColor Gray
Write-Host ""

# Extension-by-Extension Status
if (-not $MechanicalOnly -and -not $DecisionsOnly) {
    Write-Host "EXTENSION STATUS" -ForegroundColor Cyan
    Write-Host "================" -ForegroundColor Cyan

    foreach ($ext in $progress.extensions.PSObject.Properties | Sort-Object Name) {
        $extName = $ext.Name

        # Filter if requested
        if ($Extension -and $extName -ne $Extension) { continue }

        $moduleCount = @($ext.Value.modules.PSObject.Properties).Count
        $extCompleted = @($ext.Value.modules.PSObject.Properties | Where-Object { $_.Value.status -eq 'completed' }).Count
        $extInProgress = @($ext.Value.modules.PSObject.Properties | Where-Object { $_.Value.status -eq 'in-progress' }).Count
        $extIssues = $ext.Value.totalIssues
        $extFixed = $ext.Value.fixedIssues
        $extPercent = if ($extIssues -gt 0) { [math]::Round(($extFixed / $extIssues) * 100, 1) } else { 0 }

        $statusColor = switch ($true) {
            ($extPercent -eq 100) { 'Green' }
            ($extPercent -ge 50) { 'Yellow' }
            default { 'White' }
        }

        Write-Host "`n$extName" -ForegroundColor $statusColor
        Write-Host ("  Modules: {0}/{1} complete, {2} in progress" -f $extCompleted, $moduleCount, $extInProgress) -ForegroundColor Gray
        Write-Host ("  Issues:  {0}/{1} fixed ({2}%)" -f $extFixed, $extIssues, $extPercent) -ForegroundColor Gray

        if ($Detailed) {
            foreach ($module in $ext.Value.modules.PSObject.Properties | Sort-Object Name) {
                $modName = $module.Name
                $modStatus = $module.Value.status
                $modIssues = $module.Value.issueCount
                $modFixed = $module.Value.fixedCount
                $modPercent = if ($modIssues -gt 0) { [math]::Round(($modFixed / $modIssues) * 100, 1) } else { 0 }

                $statusSymbol = switch ($modStatus) {
                    'completed' { '[x]' }
                    'in-progress' { '[>]' }
                    default { '[ ]' }
                }

                Write-Host ("    {0} {1}: {2}/{3} fixed ({4}%)" -f $statusSymbol, $modName, $modFixed, $modIssues, $modPercent) -ForegroundColor DarkGray
            }
        }
    }
    Write-Host ""
}

# Mechanical Fixes Ready to Apply
Write-Host "MECHANICAL FIXES (Ready for Automation)" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

$mechanicalCount = 0
foreach ($ext in $progress.extensions.PSObject.Properties | Sort-Object Name) {
    if ($Extension -and $ext.Name -ne $Extension) { continue }

    foreach ($module in $ext.Value.modules.PSObject.Properties | Sort-Object Name) {
        $pending = $module.Value.mechanicalFixes.pending
        if ($pending -and $pending.Count -gt 0) {
            $mechanicalCount += $pending.Count

            if (-not $DecisionsOnly) {
                Write-Host "`n$($ext.Name) / $($module.Name)" -ForegroundColor Yellow
                foreach ($fix in $pending) {
                    Write-Host "  - $fix" -ForegroundColor White
                }
            }
        }
    }
}

if ($mechanicalCount -eq 0) {
    if ($fixedIssues -lt $totalIssues) {
        Write-Host "  None logged yet - run improvement agents to populate" -ForegroundColor Gray
    } else {
        Write-Host "  All mechanical fixes complete!" -ForegroundColor Gray
    }
} else {
    Write-Host "`nTotal Mechanical Fixes Ready: $mechanicalCount" -ForegroundColor Green
}
Write-Host ""

# Semi-Automated Fixes (Require Review)
if (-not $MechanicalOnly -and -not $DecisionsOnly) {
    Write-Host "SEMI-AUTOMATED FIXES (Agent Proposes, Human Reviews)" -ForegroundColor Yellow
    Write-Host "====================================================" -ForegroundColor Yellow

    $semiAutoCount = 0
    foreach ($ext in $progress.extensions.PSObject.Properties | Sort-Object Name) {
        if ($Extension -and $ext.Name -ne $Extension) { continue }

        foreach ($module in $ext.Value.modules.PSObject.Properties | Sort-Object Name) {
            $pending = $module.Value.semiAutomatedFixes.pending
            if ($pending -and $pending.Count -gt 0) {
                $semiAutoCount += $pending.Count

                Write-Host "`n$($ext.Name) / $($module.Name)" -ForegroundColor Yellow
                foreach ($fix in $pending) {
                    Write-Host "  - $fix" -ForegroundColor White
                }
            }
        }
    }

    if ($semiAutoCount -eq 0) {
        if ($fixedIssues -lt $totalIssues) {
            Write-Host "  None logged yet - run improvement agents to populate" -ForegroundColor Gray
        } else {
            Write-Host "  All semi-automated fixes complete!" -ForegroundColor Gray
        }
    } else {
        Write-Host "`nTotal Semi-Automated Fixes: $semiAutoCount" -ForegroundColor Yellow
    }
    Write-Host ""
}

# Pending Decisions (Human Required)
Write-Host "PENDING DECISIONS (Human Judgment Required)" -ForegroundColor Magenta
Write-Host "===========================================" -ForegroundColor Magenta

$decisionCount = 0
$decisionsByCategory = @{}

foreach ($ext in $progress.extensions.PSObject.Properties | Sort-Object Name) {
    if ($Extension -and $ext.Name -ne $Extension) { continue }

    foreach ($module in $ext.Value.modules.PSObject.Properties | Sort-Object Name) {
        $decisions = $module.Value.pendingDecisions
        if ($decisions -and $decisions.Count -gt 0) {
            $decisionCount += $decisions.Count

            if (-not $MechanicalOnly) {
                Write-Host "`n$($ext.Name) / $($module.Name)" -ForegroundColor Yellow
                foreach ($decision in $decisions) {
                    Write-Host "  ? $decision" -ForegroundColor White

                    # Categorize decision
                    $category = switch -Regex ($decision) {
                        'enum|option' { 'Data Model - Enums' }
                        'setup|configuration|threshold|magic number' { 'Data Model - Setup Tables' }
                        'validation|business rule' { 'Business Logic' }
                        'DataClassification|permission' { 'Security' }
                        'interface|event|extensibility' { 'Extensibility' }
                        default { 'Other' }
                    }

                    if (-not $decisionsByCategory.ContainsKey($category)) {
                        $decisionsByCategory[$category] = @()
                    }
                    $decisionsByCategory[$category] += @{
                        Extension = $ext.Name
                        Module = $module.Name
                        Decision = $decision
                    }
                }
            }
        }
    }
}

if ($decisionCount -eq 0) {
    if ($fixedIssues -lt $totalIssues) {
        Write-Host "  None logged yet - run improvement agents to populate" -ForegroundColor Gray
    } else {
        Write-Host "  All decisions resolved!" -ForegroundColor Gray
    }
} else {
    Write-Host "`nTotal Pending Decisions: $decisionCount" -ForegroundColor Magenta

    if ($DecisionsOnly -and $decisionsByCategory.Count -gt 0) {
        Write-Host "`nDECISIONS BY CATEGORY" -ForegroundColor Magenta
        Write-Host "=====================" -ForegroundColor Magenta

        foreach ($category in $decisionsByCategory.Keys | Sort-Object) {
            Write-Host "`n$category ($($decisionsByCategory[$category].Count) decisions)" -ForegroundColor Yellow
            foreach ($item in $decisionsByCategory[$category]) {
                Write-Host "  [$($item.Extension)/$($item.Module)] $($item.Decision)" -ForegroundColor White
            }
        }
    }
}
Write-Host ""

# Recommended Next Actions
Write-Host "RECOMMENDED NEXT ACTIONS" -ForegroundColor Cyan
Write-Host "========================" -ForegroundColor Cyan

if ($mechanicalCount -gt 0) {
    Write-Host "`n1. Apply Mechanical Fixes ($mechanicalCount ready)" -ForegroundColor Green
    Write-Host "   Run with -MechanicalOnly to see full list" -ForegroundColor Gray
    Write-Host "   These are safe, automated improvements" -ForegroundColor Gray
}

if ($decisionCount -gt 0) {
    Write-Host "`n2. Review Pending Decisions ($decisionCount waiting)" -ForegroundColor Magenta
    Write-Host "   Run with -DecisionsOnly to see categorized list" -ForegroundColor Gray
    Write-Host "   Schedule a decision session to unblock dependent work" -ForegroundColor Gray
}

if ($inProgressModules -gt 0) {
    Write-Host "`n3. Complete In-Progress Modules ($inProgressModules modules)" -ForegroundColor Yellow
    Write-Host "   Focus on finishing started work before beginning new modules" -ForegroundColor Gray
}

if ($mechanicalCount -eq 0 -and $decisionCount -eq 0 -and $inProgressModules -eq 0) {
    if ($fixedIssues -lt $totalIssues) {
        Write-Host "`nNo work items populated yet. Agents need to scan source code" -ForegroundColor Yellow
        Write-Host "   using Detection Patterns from improvement-instructions.md" -ForegroundColor Gray
        Write-Host "   and log fixes/decisions into improvement-progress.json." -ForegroundColor Gray
    } else {
        Write-Host "`nAll improvements complete!" -ForegroundColor Green
    }
}

Write-Host "`n=== End of Report ===`n" -ForegroundColor Cyan

# Usage examples
Write-Host "USAGE EXAMPLES" -ForegroundColor DarkGray
Write-Host "  .\Get-ImprovementProgress.ps1                    # Quick overview" -ForegroundColor DarkGray
Write-Host "  .\Get-ImprovementProgress.ps1 -Detailed          # Show all modules" -ForegroundColor DarkGray
Write-Host "  .\Get-ImprovementProgress.ps1 -MechanicalOnly    # Focus on automated fixes" -ForegroundColor DarkGray
Write-Host "  .\Get-ImprovementProgress.ps1 -DecisionsOnly     # Focus on decisions needed" -ForegroundColor DarkGray
Write-Host "  .\Get-ImprovementProgress.ps1 -Extension NimbusSupply  # Filter by extension" -ForegroundColor DarkGray
Write-Host ""
