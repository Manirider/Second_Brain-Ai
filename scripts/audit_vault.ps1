$vaultPath = "c:\Users\Anonymous\Downloads\Second-Brain"
$mdFiles = Get-ChildItem -Path $vaultPath -Filter *.md -Recurse -File | Where-Object { $_.DirectoryName -notmatch '\.obsidian|\.smart-env' }

$missingFrontmatter = @()
$missingTags = @()
$emptyFiles = @()

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    
    if ([string]::IsNullOrWhiteSpace($content)) {
        $emptyFiles += $file.Name
        continue
    }

    if ($content -notmatch '(?s)^---.*?---') {
        $missingFrontmatter += $file.Name
    } else {
        $frontmatter = [regex]::Match($content, '(?s)^---(.*?)---').Groups[1].Value
        if ($frontmatter -notmatch 'tags:') {
            $missingTags += $file.Name
        }
    }
}

Write-Host "=== Vault Audit Report ==="
Write-Host "Total Markdown Files: $($mdFiles.Count)"
Write-Host "Files Missing Frontmatter: $($missingFrontmatter.Count)"
if ($missingFrontmatter.Count -gt 0) { Write-Host " - $($missingFrontmatter -join ', ')" }
Write-Host "Files Missing Tags: $($missingTags.Count)"
if ($missingTags.Count -gt 0) { Write-Host " - $($missingTags -join ', ')" }
Write-Host "Empty Files: $($emptyFiles.Count)"
if ($emptyFiles.Count -gt 0) { Write-Host " - $($emptyFiles -join ', ')" }

$readmePath = Join-Path $vaultPath "README.md"
if (Test-Path $readmePath) {
    $readmeContent = Get-Content $readmePath -Raw
    if ($readmeContent.Length -gt 500) {
        Write-Host "README Quality: PASS (Length: $($readmeContent.Length) chars)"
    } else {
        Write-Host "README Quality: WARN (Length: $($readmeContent.Length) chars)"
    }
} else {
    Write-Host "README Quality: FAIL (Missing)"
}

$screenshotDir = Join-Path $vaultPath "assets/images"
if (Test-Path $screenshotDir) {
    $images = Get-ChildItem -Path $screenshotDir -Include *.png,*.jpg,*.jpeg,*.gif -Recurse -File
    Write-Host "Screenshots Found: $($images.Count)"
} else {
    Write-Host "Screenshots Directory Missing."
}

Write-Host "=== End of Report ==="
