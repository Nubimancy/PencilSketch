# Phase 9: Naming Refactoring Script
# Removes spaces and quotes from object names and field names

$ErrorActionPreference = "Stop"
$rootPath = "C:\Work\nubi-ado\private\NubimancyPencilSketch"

# Counters
$filesModified = 0
$objectNamesFixed = 0
$fieldNamesFixed = 0

# Get all .al files
$alFiles = Get-ChildItem -Path $rootPath -Filter "*.al" -Recurse | Where-Object { $_.DirectoryName -notlike "*\.docs*" }

Write-Host "Found $($alFiles.Count) .al files to process..." -ForegroundColor Cyan
Write-Host ""

foreach ($file in $alFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    $fileChanged = $false
    $fileChanges = @()

    # Pattern 1: Fix object names
    $objectPattern = '(table|page|codeunit|enum|report|query|xmlport|tableextension|pageextension|enumextension|profile)\s+(\d+)\s+"([^"]+)"'
    $matches = [regex]::Matches($content, $objectPattern)

    foreach ($match in $matches) {
        $objectType = $match.Groups[1].Value
        $objectNumber = $match.Groups[2].Value
        $quotedName = $match.Groups[3].Value

        # Remove spaces from the name
        $newName = $quotedName -replace '\s+', ''

        if ($quotedName -ne $newName) {
            $oldDeclaration = "$objectType $objectNumber `"$quotedName`""
            $newDeclaration = "$objectType $objectNumber $newName"

            $content = $content -replace [regex]::Escape($oldDeclaration), $newDeclaration

            $fileChanges += "  Object: `"$quotedName`" -> $newName"
            $objectNamesFixed++
            $fileChanged = $true
        }
    }

    # Pattern 2: Fix field names
    $fieldPattern = 'field\((\d+);\s*"([^"]+)";\s*'
    $matches = [regex]::Matches($content, $fieldPattern)

    foreach ($match in $matches) {
        $fieldNumber = $match.Groups[1].Value
        $quotedName = $match.Groups[2].Value

        # Remove spaces from the field name
        $newName = $quotedName -replace '\s+', ''

        if ($quotedName -ne $newName) {
            $oldDeclaration = "field($fieldNumber; `"$quotedName`";"
            $newDeclaration = "field($fieldNumber; $newName;"

            $content = $content -replace [regex]::Escape($oldDeclaration), $newDeclaration

            $fieldNamesFixed++
            $fileChanged = $true
        }
    }

    # Write back if changed
    if ($fileChanged) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
        $filesModified++

        $relativePath = $file.FullName.Substring($rootPath.Length + 1)
        Write-Host "Modified: $relativePath" -ForegroundColor Green

        foreach ($change in $fileChanges) {
            Write-Host $change -ForegroundColor Gray
        }
    }
}

Write-Host ""
Write-Host "======================================"
Write-Host "Phase 9 Naming Refactoring Complete!"
Write-Host "======================================"
Write-Host "Files modified: $filesModified"
Write-Host "Object names fixed: $objectNamesFixed"
Write-Host "Field names fixed: $fieldNamesFixed"
Write-Host ""
Write-Host "Next: Review changes with git diff"
