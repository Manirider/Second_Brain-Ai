$vaultPath = "c:\Users\Anonymous\Downloads\Second-Brain"
$mdFiles = Get-ChildItem -Path $vaultPath -Filter *.md -Recurse -File | Where-Object { $_.DirectoryName -notmatch '\.obsidian|\.smart-env' }

$allFilesNames = @($mdFiles.BaseName)
$brokenLinks = @()

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    $links = [regex]::Matches($content, '\[\[([^\]|]+)(?:\|[^\]]+)?\]\]')
    
    foreach ($linkMatch in $links) {
        $target = $linkMatch.Groups[1].Value.Trim()
        
        # Handle link to headings e.g., [[Note#Heading]]
        if ($target -match '#') {
            $target = ($target -split '#')[0]
        }
        
        if (![string]::IsNullOrEmpty($target) -and $allFilesNames -notcontains $target) {
            # Sometimes targets are paths like 01-Learning/Note. Check just the basename.
            $baseTarget = Split-Path $target -Leaf
            if ($allFilesNames -notcontains $baseTarget) {
                $brokenLinks += [PSCustomObject]@{
                    Source = $file.Name
                    Target = $target
                }
            }
        }
    }
}

if ($brokenLinks.Count -gt 0) {
    Write-Host "Found $($brokenLinks.Count) Broken Links:"
    $brokenLinks | Group-Object Source | ForEach-Object {
        Write-Host "In $($_.Name):"
        $_.Group | ForEach-Object { Write-Host "  -> $($_.Target)" }
    }
} else {
    Write-Host "No Broken Links Found. Perfect Graph Consistency!"
}
