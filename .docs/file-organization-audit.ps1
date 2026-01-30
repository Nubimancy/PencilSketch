# File Organization Audit Script
# This script inventories all AL files, their current paths, and namespace declarations
# to identify files that need to be reorganized from phase-based to module-based structure

Write-Host "Nubimancy File Organization Audit" -ForegroundColor Cyan
Write-Host "=" * 80 -ForegroundColor Cyan
Write-Host ""

# Extensions that are known to have phase-based organization issues
$extensionsToAudit = @(
    "BranArcaneScrollProcessing",
    "DelyraEnchantmentRefreshServices",
    "DelyraMultiplanarWorkCenters",
    "DelyraPortalShopManagement",
    "RiniDimensionalTournamentBrackets",
    "RiniFighterProgressionAnalytics",
    "RiniMultiRealmSportsBroadcasting",
    "ThorinDwarvenAleQualityTracking",
    "ThorinTavernNetworkRelationshipManagement",
    "WeltinaAdvancedCreatureCareProtocols",
    "WeltinaPatronAuctionManagement"
)

$results = @()

foreach ($extension in $extensionsToAudit) {
    $extensionPath = Join-Path $PSScriptRoot ".." $extension

    if (-not (Test-Path $extensionPath)) {
        Write-Host "WARNING: Extension not found: $extension" -ForegroundColor Yellow
        continue
    }

    Write-Host "Auditing: $extension" -ForegroundColor Green

    # Find all .al files
    $alFiles = Get-ChildItem -Path $extensionPath -Filter "*.al" -Recurse -File

    foreach ($file in $alFiles) {
        $content = Get-Content $file.FullName -Raw

        # Extract namespace declaration
        if ($content -match '^\s*namespace\s+([\w\.]+)\s*;') {
            $namespace = $matches[1]

            # Extract the module from namespace (last segment)
            # e.g., "Nubimancy.ArcaneScroll.Climate" -> "Climate"
            $namespaceParts = $namespace -split '\.'
            $module = $namespaceParts[-1]

            # Get relative path from extension root
            $relativePath = $file.FullName.Substring($extensionPath.Length + 1)

            # Check if file is in a Phase folder
            $isInPhaseFolder = $relativePath -match '^src[/\\]Phase\d+'

            # Extract current folder structure
            $currentFolder = if ($relativePath -match '^src[/\\]([^/\\]+)') {
                $matches[1]
            } else {
                "Unknown"
            }

            $results += [PSCustomObject]@{
                Extension = $extension
                FileName = $file.Name
                CurrentPath = $relativePath
                CurrentFolder = $currentFolder
                Namespace = $namespace
                Module = $module
                IsInPhaseFolder = $isInPhaseFolder
                SuggestedPath = "src/$module/$($file.Name)"
            }
        } else {
            Write-Host "  WARNING: No namespace found in $($file.Name)" -ForegroundColor Yellow
        }
    }
}

Write-Host ""
Write-Host "Audit Summary" -ForegroundColor Cyan
Write-Host "=" * 80 -ForegroundColor Cyan

# Group by extension
$byExtension = $results | Group-Object Extension

foreach ($group in $byExtension) {
    Write-Host ""
    Write-Host "$($group.Name)" -ForegroundColor Green
    Write-Host "-" * 80

    $totalFiles = $group.Count
    $filesInPhases = ($group.Group | Where-Object { $_.IsInPhaseFolder }).Count
    $uniqueModules = ($group.Group | Select-Object -ExpandProperty Module -Unique | Sort-Object)

    Write-Host "  Total AL files: $totalFiles"
    Write-Host "  Files in Phase folders: $filesInPhases"
    Write-Host "  Unique modules (from namespaces): $($uniqueModules.Count)"
    Write-Host "  Modules: $($uniqueModules -join ', ')"

    if ($filesInPhases -gt 0) {
        Write-Host "  STATUS: NEEDS REORGANIZATION" -ForegroundColor Red
    } else {
        Write-Host "  STATUS: Organized by modules" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "Detailed File Inventory" -ForegroundColor Cyan
Write-Host "=" * 80 -ForegroundColor Cyan

# Export to CSV for detailed analysis
$csvPath = Join-Path $PSScriptRoot "file-organization-inventory.csv"
$results | Export-Csv -Path $csvPath -NoTypeInformation

Write-Host ""
Write-Host "Detailed inventory exported to: $csvPath" -ForegroundColor Green
Write-Host ""

# Display summary by module mismatch
Write-Host "Files Needing Reorganization (by Extension)" -ForegroundColor Cyan
Write-Host "=" * 80 -ForegroundColor Cyan

$needsReorg = $results | Where-Object { $_.IsInPhaseFolder }

if ($needsReorg.Count -eq 0) {
    Write-Host "No files need reorganization!" -ForegroundColor Green
} else {
    $byExt = $needsReorg | Group-Object Extension

    foreach ($group in $byExt) {
        Write-Host ""
        Write-Host "$($group.Name): $($group.Count) files" -ForegroundColor Yellow

        # Show breakdown by module
        $byModule = $group.Group | Group-Object Module | Sort-Object Name
        foreach ($modGroup in $byModule) {
            Write-Host "  $($modGroup.Name): $($modGroup.Count) files" -ForegroundColor Gray
        }
    }

    Write-Host ""
    Write-Host "Total files needing reorganization: $($needsReorg.Count)" -ForegroundColor Red
}

Write-Host ""
Write-Host "Review the CSV file for detailed path mappings and use it to plan the reorganization." -ForegroundColor Cyan
