# Phase 9: Add Prefixes to Extension Fields
# Adds NIM prefix to AppSource extension fields (80000-83999)
# Adds PTE prefix to PTE extension fields (50000-64999)

$ErrorActionPreference = "Stop"
$rootPath = "C:\Work\nubi-ado\private\NubimancyPencilSketch"

# Counters
$filesModified = 0
$nimFieldsFixed = 0
$pteFieldsFixed = 0

# Get all TableExt files
$tableExtFiles = Get-ChildItem -Path $rootPath -Filter "*.TableExt.al" -Recurse | Where-Object { $_.DirectoryName -notlike "*\.docs*" }

Write-Host "Found $($tableExtFiles.Count) table extension files to process..." -ForegroundColor Cyan
Write-Host ""

foreach ($file in $tableExtFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    $fileChanged = $false

    # Pattern: Match field declarations with field numbers
    # field(80001; CityCode; Code[20])
    $fieldPattern = 'field\((\d+);\s*([A-Za-z][A-Za-z0-9\.]*);'
    $matches = [regex]::Matches($content, $fieldPattern)

    foreach ($match in $matches) {
        $fieldNumber = [int]$match.Groups[1].Value
        $fieldName = $match.Groups[2].Value

        # Check if field is in AppSource range (80000-83999) and needs NIM prefix
        if ($fieldNumber -ge 80000 -and $fieldNumber -le 83999) {
            if (-not $fieldName.StartsWith("NIM")) {
                $newFieldName = "NIM$fieldName"
                $oldDeclaration = "field($fieldNumber; $fieldName;"
                $newDeclaration = "field($fieldNumber; $newFieldName;"

                $content = $content -replace [regex]::Escape($oldDeclaration), $newDeclaration
                $nimFieldsFixed++
                $fileChanged = $true
            }
        }

        # Check if field is in PTE range (50000-64999) and needs PTE prefix
        if ($fieldNumber -ge 50000 -and $fieldNumber -le 64999) {
            if (-not $fieldName.StartsWith("PTE")) {
                $newFieldName = "PTE$fieldName"
                $oldDeclaration = "field($fieldNumber; $fieldName;"
                $newDeclaration = "field($fieldNumber; $newFieldName;"

                $content = $content -replace [regex]::Escape($oldDeclaration), $newDeclaration
                $pteFieldsFixed++
                $fileChanged = $true
            }
        }
    }

    # Write back if changed
    if ($fileChanged) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
        $filesModified++

        $relativePath = $file.FullName.Substring($rootPath.Length + 1)
        Write-Host "Modified: $relativePath" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "======================================"
Write-Host "Phase 9 Prefix Addition Complete!"
Write-Host "======================================"
Write-Host "Files modified: $filesModified"
Write-Host "NIM prefixes added: $nimFieldsFixed"
Write-Host "PTE prefixes added: $pteFieldsFixed"
Write-Host ""
Write-Host "Next: Review changes with git diff"
