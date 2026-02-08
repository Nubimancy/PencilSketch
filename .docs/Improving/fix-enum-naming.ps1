# Fix enum naming violations: Convert quoted multi-word enum values to PascalCase
# Handles: value(1; "Multi Word") { Caption = '...'; } → value(1; MultiWord) { Caption = '...'; }

$files = Get-ChildItem -Path . -Recurse -Filter "*.Enum.al" | Where-Object { $_.FullName -notmatch '\\\.git\\' }

$totalFiles = 0
$totalFixes = 0

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $originalContent = $content
    $changed = $false

    # Pattern: value(N; "Multi Word Name") followed by { Caption = '...'; }
    $pattern = 'value\((\d+);\s*"([^"]+)"\s*\)\s*(\r?\n\s*\{[^\}]+\})'

    $content = [regex]::Replace($content, $pattern, {
        param($match)
        $number = $match.Groups[1].Value
        $originalName = $match.Groups[2].Value
        $captionBlock = $match.Groups[3].Value

        # Skip if it's just a single space (blank value is OK)
        if ($originalName -eq ' ') {
            return $match.Value
        }

        # Skip if it's already PascalCase with no spaces/hyphens
        if ($originalName -notmatch '[\s-]') {
            return $match.Value
        }

        # Convert to PascalCase: remove spaces/hyphens, capitalize each word
        $pascalCase = ($originalName -replace '-', ' ' -split '\s+' | ForEach-Object {
            if ($_.Length -gt 0) {
                $_.Substring(0,1).ToUpper() + $_.Substring(1).ToLower()
            }
        }) -join ''

        $script:changed = $true
        return "value($number; $pascalCase)$captionBlock"
    })

    if ($changed) {
        # Count actual violations fixed
        $violations = ([regex]::Matches($originalContent, 'value\(\d+;\s*"([^"]+)"\)') | Where-Object {
            $name = $_.Groups[1].Value
            $name -ne ' ' -and $name -match '[\s-]'
        }).Count

        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "Fixed $violations violations in $($file.Name)" -ForegroundColor Green
        $totalFiles++
        $totalFixes += $violations
    }

    $changed = $false
}

Write-Host "`nTotal: Fixed $totalFixes violations in $totalFiles files" -ForegroundColor Cyan
