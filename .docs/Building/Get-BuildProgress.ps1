#Requires -Version 5.1
<#
.SYNOPSIS
    Analyzes build-progress.json and reports completion status with next actionable tasks.

.DESCRIPTION
    Reads the build-progress.json file, calculates completion percentage per extension,
    and identifies the next 3-5 actionable phases (unblocked and not yet started/completed).

    Useful for:
    - Quick status checks during development
    - Agent coordination and resumption
    - Identifying bottlenecks in the dependency chain

.PARAMETER JsonPath
    Path to build-progress.json. Defaults to same directory as script.

.PARAMETER ShowDetails
    Include detailed phase status for each extension.

.EXAMPLE
    .\Get-BuildProgress.ps1
    Shows summary with next actionable tasks.

.EXAMPLE
    .\Get-BuildProgress.ps1 -ShowDetails
    Shows detailed phase breakdown per extension.
#>

[CmdletBinding()]
param(
    [string]$JsonPath = (Join-Path $PSScriptRoot "build-progress.json"),
    [switch]$ShowDetails
)

# Read and parse the JSON file
if (-not (Test-Path $JsonPath)) {
    Write-Error "build-progress.json not found at: $JsonPath"
    exit 1
}

$buildData = Get-Content $JsonPath -Raw | ConvertFrom-Json

# Helper function to check if a phase is blocked
function Test-PhaseBlocked {
    param($blockedBy, $allExtensions)

    if ($blockedBy.Count -eq 0) {
        return $false
    }

    foreach ($dependency in $blockedBy) {
        # Parse dependency format: "ExtensionName.PhaseKey"
        $parts = $dependency -split '\.'
        if ($parts.Count -eq 2) {
            $extName = $parts[0]
            $phaseKey = $parts[1]

            # Check if the blocking phase is completed
            $blockingExt = $allExtensions.PSObject.Properties | Where-Object { $_.Name -eq $extName }
            if ($blockingExt) {
                $blockingPhase = $blockingExt.Value.phases.PSObject.Properties | Where-Object { $_.Name -eq $phaseKey }
                if ($blockingPhase -and $blockingPhase.Value.status -ne "completed") {
                    return $true  # Still blocked
                }
            }
        }
    }

    return $false  # All dependencies are completed
}

# Calculate statistics
$extensions = $buildData.extensions.PSObject.Properties
$totalExtensions = @($extensions).Count
$completedExtensions = 0
$inProgressExtensions = 0

$extensionStats = @()

foreach ($ext in $extensions) {
    $extName = $ext.Name
    $extData = $ext.Value
    $phases = $extData.phases.PSObject.Properties

    $totalPhases = @($phases).Count
    $completedPhases = @($phases | Where-Object { $_.Value.status -eq "completed" }).Count
    $inProgressPhases = @($phases | Where-Object { $_.Value.status -eq "in-progress" }).Count
    $percentComplete = if ($totalPhases -gt 0) { [math]::Round(($completedPhases / $totalPhases) * 100, 1) } else { 0 }

    if ($percentComplete -eq 100) {
        $completedExtensions++
    } elseif ($inProgressPhases -gt 0 -or $completedPhases -gt 0) {
        $inProgressExtensions++
    }

    $extensionStats += [PSCustomObject]@{
        Extension = $extName
        ObjectRange = $extData.objectRange
        TotalPhases = $totalPhases
        Completed = $completedPhases
        InProgress = $inProgressPhases
        PercentComplete = $percentComplete
        Status = $extData.status
        Phases = $phases
    }
}

# Display summary
Write-Host "`n=== NUBIMANCY BUILD PROGRESS SUMMARY ===" -ForegroundColor Cyan
Write-Host "Last Updated: $($buildData.lastUpdated)" -ForegroundColor Gray
Write-Host "`nOverall Status:" -ForegroundColor Yellow
Write-Host "  Total Extensions: $totalExtensions"
Write-Host "  Completed: $completedExtensions ($([math]::Round(($completedExtensions / $totalExtensions) * 100, 1))%)" -ForegroundColor Green
Write-Host "  In Progress: $inProgressExtensions" -ForegroundColor Yellow
Write-Host "  Not Started: $($totalExtensions - $completedExtensions - $inProgressExtensions)" -ForegroundColor Gray

# Display extension completion status
Write-Host "`n=== EXTENSION COMPLETION STATUS ===" -ForegroundColor Cyan
$extensionStats | Sort-Object PercentComplete -Descending | ForEach-Object {
    $color = switch ($_.PercentComplete) {
        { $_ -eq 100 } { "Green" }
        { $_ -gt 0 } { "Yellow" }
        default { "Gray" }
    }

    $statusIcon = switch ($_.Status) {
        "completed" { "[✓]" }
        "in-progress" { "[→]" }
        "blocked" { "[⊗]" }
        default { "[ ]" }
    }

    $progressBar = "█" * [math]::Floor($_.PercentComplete / 5) + "░" * (20 - [math]::Floor($_.PercentComplete / 5))

    Write-Host "$statusIcon $($_.Extension.PadRight(40)) " -NoNewline -ForegroundColor $color
    Write-Host "[$progressBar] " -NoNewline -ForegroundColor $color
    Write-Host "$($_.PercentComplete.ToString().PadLeft(5))% " -NoNewline -ForegroundColor $color
    Write-Host "($($_.Completed)/$($_.TotalPhases) phases)" -ForegroundColor Gray
}

# Show detailed phase status if requested
if ($ShowDetails) {
    Write-Host "`n=== DETAILED PHASE STATUS ===" -ForegroundColor Cyan
    foreach ($stat in $extensionStats | Sort-Object Extension) {
        Write-Host "`n$($stat.Extension) ($($stat.ObjectRange))" -ForegroundColor Yellow
        foreach ($phase in $stat.Phases) {
            $phaseStatus = $phase.Value.status
            $icon = switch ($phaseStatus) {
                "completed" { "[✓]" }
                "in-progress" { "[→]" }
                "blocked" { "[⊗]" }
                default { "[ ]" }
            }
            $color = switch ($phaseStatus) {
                "completed" { "Green" }
                "in-progress" { "Yellow" }
                "blocked" { "Red" }
                default { "Gray" }
            }

            Write-Host "  $icon $($phase.Value.name)" -ForegroundColor $color
            if ($phase.Value.blockedBy.Count -gt 0 -and $phaseStatus -ne "completed") {
                Write-Host "      Blocked by: $($phase.Value.blockedBy -join ', ')" -ForegroundColor DarkGray
            }
        }
    }
}

# Identify next actionable tasks
Write-Host "`n=== NEXT ACTIONABLE TASKS ===" -ForegroundColor Cyan
Write-Host "Phases ready to start (unblocked, not yet in progress):`n" -ForegroundColor Yellow

$actionableTasks = @()

foreach ($ext in $extensions) {
    $extName = $ext.Name
    $extData = $ext.Value
    $phases = $extData.phases.PSObject.Properties

    foreach ($phase in $phases) {
        $phaseKey = $phase.Name
        $phaseData = $phase.Value

        # Check if phase is actionable: not started, not in progress, not completed, and not blocked
        if ($phaseData.status -in @("not-started", "blocked")) {
            $isBlocked = Test-PhaseBlocked $phaseData.blockedBy $buildData.extensions

            if (-not $isBlocked) {
                $actionableTasks += [PSCustomObject]@{
                    Extension = $extName
                    PhaseKey = $phaseKey
                    PhaseName = $phaseData.name
                    Description = $phaseData.description
                    ObjectRange = $extData.objectRange
                }
            }
        }
    }
}

# Display top 5 actionable tasks
$topTasks = $actionableTasks | Select-Object -First 5

if ($topTasks.Count -eq 0) {
    Write-Host "  No actionable tasks found. All phases are either completed, in progress, or blocked." -ForegroundColor Gray

    # Show what's currently blocking progress
    Write-Host "`nCurrently In Progress:" -ForegroundColor Yellow
    foreach ($ext in $extensions) {
        $inProgressPhases = $ext.Value.phases.PSObject.Properties | Where-Object { $_.Value.status -eq "in-progress" }
        foreach ($phase in $inProgressPhases) {
            Write-Host "  [→] $($ext.Name) - $($phase.Value.name)" -ForegroundColor Yellow
        }
    }
} else {
    $taskNumber = 1
    foreach ($task in $topTasks) {
        Write-Host "$taskNumber. $($task.Extension) - $($task.PhaseName)" -ForegroundColor Green
        Write-Host "   Object Range: $($task.ObjectRange)" -ForegroundColor Gray
        Write-Host "   $($task.Description)" -ForegroundColor Gray
        Write-Host ""
        $taskNumber++
    }

    if ($actionableTasks.Count -gt 5) {
        Write-Host "... and $($actionableTasks.Count - 5) more actionable tasks available.`n" -ForegroundColor DarkGray
    }
}

# Show critical path (what's blocking the most work)
Write-Host "=== CRITICAL PATH ANALYSIS ===" -ForegroundColor Cyan
Write-Host "Phases blocking the most downstream work:`n" -ForegroundColor Yellow

$blockingCount = @{}
foreach ($ext in $extensions) {
    $phases = $ext.Value.phases.PSObject.Properties
    foreach ($phase in $phases) {
        foreach ($dependency in $phase.Value.blockedBy) {
            if ($blockingCount.ContainsKey($dependency)) {
                $blockingCount[$dependency]++
            } else {
                $blockingCount[$dependency] = 1
            }
        }
    }
}

$criticalPhases = $blockingCount.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 5

foreach ($critical in $criticalPhases) {
    $parts = $critical.Key -split '\.'
    if ($parts.Count -eq 2) {
        $extName = $parts[0]
        $phaseKey = $parts[1]

        $extData = $buildData.extensions.PSObject.Properties | Where-Object { $_.Name -eq $extName }
        if ($extData) {
            $phaseData = $extData.Value.phases.PSObject.Properties | Where-Object { $_.Name -eq $phaseKey }
            if ($phaseData) {
                $status = $phaseData.Value.status
                $icon = switch ($status) {
                    "completed" { "[✓]" }
                    "in-progress" { "[→]" }
                    default { "[ ]" }
                }
                $color = switch ($status) {
                    "completed" { "Green" }
                    "in-progress" { "Yellow" }
                    default { "Red" }
                }

                Write-Host "$icon $extName - $($phaseData.Value.name)" -ForegroundColor $color
                Write-Host "   Blocks $($critical.Value) downstream phases" -ForegroundColor Gray
            }
        }
    }
}

Write-Host "`n=== END OF REPORT ===`n" -ForegroundColor Cyan
