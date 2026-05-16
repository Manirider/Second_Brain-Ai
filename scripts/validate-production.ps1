param(
    [switch]$IncludeRuntime = $true
)

$ErrorActionPreference = "Stop"

function Add-Result {
    param(
        [string]$Check,
        [bool]$Pass,
        [string]$Details
    )
    $script:Results += [PSCustomObject]@{
        Check   = $Check
        Status  = if ($Pass) { "PASS" } else { "FAIL" }
        Details = $Details
    }
}

function Test-HttpJson {
    param(
        [string]$Url,
        [hashtable]$Headers
    )
    try {
        if ($Headers) {
            return Invoke-RestMethod -Uri $Url -Headers $Headers -TimeoutSec 15
        }
        return Invoke-RestMethod -Uri $Url -TimeoutSec 15
    } catch {
        return $null
    }
}

$Results = @()
$root = Get-Location

# 1) Folder structure
$requiredFolders = @(
    "01-Learning", "02-Career-Interview", "03-Projects", "04-Content", "05-Ideas",
    "06-Mistakes", "07-AI-Generated", "08-RFCs", "09-Daily-Logs", "10-Snippets",
    "assets", "scripts"
)
$missingFolders = $requiredFolders | Where-Object { -not (Test-Path (Join-Path $root $_)) }
$foldersDetail = "All required folders present"
if ($missingFolders.Count -gt 0) {
    $foldersDetail = "Missing: $($missingFolders -join ', ')"
}
Add-Result "Required folders" ($missingFolders.Count -eq 0) $foldersDetail

# 2) Critical files
$requiredFiles = @(
    "docker-compose.yml", "litellm_config.yaml", "README.md",
    "ai_interaction_log.md", "ai_reflection.md", "Production_Audit_Report.md"
)
$missingFiles = $requiredFiles | Where-Object { -not (Test-Path (Join-Path $root $_)) }
$filesDetail = "All required files present"
if ($missingFiles.Count -gt 0) {
    $filesDetail = "Missing: $($missingFiles -join ', ')"
}
Add-Result "Required files" ($missingFiles.Count -eq 0) $filesDetail

# 3) YAML frontmatter integrity
$mdFiles = Get-ChildItem -Path $root -Recurse -Filter *.md | Where-Object { $_.FullName -notmatch "\\.obsidian\\" }
$missingFrontmatter = @()
foreach ($file in $mdFiles) {
    $lines = Get-Content -Path $file.FullName -TotalCount 80
    if ($lines.Count -lt 3 -or $lines[0] -ne "---") {
        $missingFrontmatter += $file.FullName.Replace(($root.Path + "\\"), "")
        continue
    }
    $closingFound = $false
    for ($i = 1; $i -lt [Math]::Min(80, $lines.Count); $i++) {
        if ($lines[$i] -eq "---") {
            $closingFound = $true
            break
        }
    }
    if (-not $closingFound) {
        $missingFrontmatter += $file.FullName.Replace(($root.Path + "\\"), "")
    }
}
$frontmatterDetail = "All markdown files have valid frontmatter"
if ($missingFrontmatter.Count -gt 0) {
    $frontmatterDetail = "Missing/invalid in $($missingFrontmatter.Count) file(s)"
}
Add-Result "YAML frontmatter coverage" ($missingFrontmatter.Count -eq 0) $frontmatterDetail

# 4) Obsidian plugins
$communityPluginsPath = Join-Path $root ".obsidian\\community-plugins.json"
$communityPluginsOk = $false
$pluginsDetail = "community-plugins.json missing"
if (Test-Path $communityPluginsPath) {
    $plugins = Get-Content -Path $communityPluginsPath -Raw | ConvertFrom-Json
    $hasDataview = $plugins -contains "dataview"
    $hasSmartConnections = $plugins -contains "smart-connections"
    $communityPluginsOk = $hasDataview -and $hasSmartConnections
    $pluginsDetail = "dataview=$hasDataview, smart-connections=$hasSmartConnections"
}
Add-Result "Obsidian plugin enablement" $communityPluginsOk $pluginsDetail

# 5) Smart Connections settings
$smartSettingsPath = Join-Path $root ".obsidian\\smart-connections-settings.json"
$smartConfigOk = $false
$smartDetail = "settings file missing"
if (Test-Path $smartSettingsPath) {
    $smart = Get-Content -Path $smartSettingsPath -Raw | ConvertFrom-Json
    $hostOk = $smart.api_host -eq "http://localhost:4000/v1"
    $chatOk = $smart.model -eq "llama3.2"
    $embedOk = $smart.embedding_model -eq "nomic-embed-text"
    $smartConfigOk = $hostOk -and $chatOk -and $embedOk
    $smartDetail = "api_host=$($smart.api_host); model=$($smart.model); embedding_model=$($smart.embedding_model)"
}
Add-Result "Smart Connections config" $smartConfigOk $smartDetail

# 6) Dataview presence
$dataviewBlocks = (Select-String -Path (Join-Path $root "**\\*.md") -Pattern "```dataview|```dataviewjs" -AllMatches -ErrorAction SilentlyContinue | ForEach-Object { $_.Matches.Count } | Measure-Object -Sum).Sum
if (-not $dataviewBlocks) { $dataviewBlocks = 0 }
Add-Result "Dataview blocks present" ($dataviewBlocks -gt 0) "Found $dataviewBlocks dataview/dataviewjs block(s)"

# 7) Screenshot evidence
$readmePath = Join-Path $root "README.md"
$missingScreens = @()
if (Test-Path $readmePath) {
    $readme = Get-Content -Path $readmePath -Raw
    $matches = [regex]::Matches($readme, "assets/screenshots/[A-Za-z0-9_\-\.]+")
    $screenPaths = $matches | ForEach-Object { $_.Value } | Sort-Object -Unique
    foreach ($p in $screenPaths) {
        if (-not (Test-Path (Join-Path $root $p))) {
            $missingScreens += $p
        }
    }
    if ($screenPaths.Count -eq 0) {
        Add-Result "Screenshot references" $false "No screenshot paths found in README"
    } else {
        $screenDetail = "All referenced screenshots exist"
        if ($missingScreens.Count -gt 0) {
            $screenDetail = "Missing: $($missingScreens -join ', ')"
        }
        Add-Result "Screenshot references" ($missingScreens.Count -eq 0) $screenDetail
    }
} else {
    Add-Result "Screenshot references" $false "README.md missing"
}

# 8) Wiki-link integrity (ignore template placeholders)
$notes = Get-ChildItem -Path $root -Recurse -Filter *.md | Where-Object { $_.FullName -notmatch "\\.obsidian\\" }
$index = @{}
foreach ($n in $notes) {
    $relative = $n.FullName.Replace(($root.Path + "\\"), "")
    $base = [System.IO.Path]::GetFileNameWithoutExtension($relative)
    $relNoExt = [System.IO.Path]::ChangeExtension($relative, $null)

    $keys = @(
        $base,
        $relNoExt
    ) | ForEach-Object { $_.ToLower().Replace("\\", "/").Replace(" ", "_").Replace("-", "_") }

    foreach ($k in $keys) {
        $index[$k] = $true
    }
}

$unresolved = @()
foreach ($n in $notes) {
    $content = Get-Content -Path $n.FullName -Raw
    $matches = [regex]::Matches($content, "\[\[([^\]]+)\]\]")
    foreach ($m in $matches) {
        $target = $m.Groups[1].Value
        $target = ($target -split "\|")[0]
        $target = ($target -split "#")[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target)) { continue }
        if ($target -like "{{*}}") { continue }

        $norm = $target.ToLower().Replace("\\", "/").Replace(" ", "_").Replace("-", "_")
        $baseNorm = ([System.IO.Path]::GetFileName($norm)).ToLower().Replace(" ", "_").Replace("-", "_")

        if (-not $index.ContainsKey($norm) -and -not $index.ContainsKey($baseNorm)) {
            $relativePath = $n.FullName.Replace(($root.Path + "\\"), "")
            $unresolved += "$relativePath => $target"
        }
    }
}
$unresolved = $unresolved | Select-Object -Unique
$wikiDetail = "All wiki-links resolve (template placeholders ignored)"
if ($unresolved.Count -gt 0) {
    $wikiDetail = "$($unresolved.Count) unresolved links"
}
Add-Result "Wiki-link integrity" ($unresolved.Count -eq 0) $wikiDetail

if ($IncludeRuntime) {
    # 9) Docker compose syntax
    $composeOk = $false
    $composeDetail = "docker compose config failed"
    try {
        docker compose config --quiet | Out-Null
        $composeOk = $true
        $composeDetail = "docker compose config --quiet succeeded"
    } catch {
        $composeDetail = $_.Exception.Message
    }
    Add-Result "Docker compose syntax" $composeOk $composeDetail

    # 10) Ollama / LiteLLM runtime checks
    $ollamaRoot = Test-HttpJson -Url "http://localhost:11434" -Headers $null
    $ollamaDetail = "Unable to reach Ollama endpoint"
    if ($ollamaRoot) {
        $ollamaDetail = "http://localhost:11434 reachable"
    }
    Add-Result "Ollama reachable" ($null -ne $ollamaRoot) $ollamaDetail

    $tags = Test-HttpJson -Url "http://localhost:11434/api/tags" -Headers $null
    $modelsOk = $false
    $modelDetail = "Could not read /api/tags"
    if ($tags -and $tags.models) {
        $names = $tags.models | ForEach-Object { $_.name }
        $hasLlama = $names -contains "llama3.2:latest"
        $hasEmbed = $names -contains "nomic-embed-text:latest"
        $modelsOk = $hasLlama -and $hasEmbed
        $modelDetail = "llama3.2:latest=$hasLlama, nomic-embed-text:latest=$hasEmbed"
    }
    Add-Result "Ollama models available" $modelsOk $modelDetail

    $liteReady = Test-HttpJson -Url "http://localhost:4000/health/readiness" -Headers $null
    $liteOk = $false
    $liteDetail = "LiteLLM readiness endpoint unavailable"
    if ($liteReady) {
        $liteOk = ($liteReady.status -eq "healthy")
        $liteDetail = "status=$($liteReady.status)"
    }
    Add-Result "LiteLLM readiness" $liteOk $liteDetail
}

# 11) Final score
$total = $Results.Count
$passed = ($Results | Where-Object { $_.Status -eq "PASS" }).Count
$score = [Math]::Round(($passed / [Math]::Max($total, 1)) * 100, 2)

Write-Host ""
Write-Host "=== Second-Brain Production Validation ===" -ForegroundColor Cyan
$Results | Format-Table -AutoSize
Write-Host ""
Write-Host "Score: $passed/$total checks passed ($score%)"

if ($unresolved.Count -gt 0) {
    Write-Host ""
    Write-Host "Unresolved wiki-links (first 20):" -ForegroundColor Yellow
    $unresolved | Select-Object -First 20 | ForEach-Object { Write-Host "- $_" }
}

if ($score -lt 100) {
    exit 1
}

exit 0
