# new_book.ps1 - set up a new book series.
# Usage:
#   .\scripts\new_book.ps1 -Slug atomic-habits -Title "Atomic Habits" -Url "https://..." -Parts 20
# Creates books\<Slug>\source and parts\01..NN, copies the templates,
# fetches English auto captions with yt-dlp, cleans them with clean_vtt.py,
# and adds one STATUS.md row per part. PowerShell 5.1 compatible.

param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')]
    [string]$Slug,

    [Parameter(Mandatory = $true)]
    [string]$Title,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^https?://')]
    [string]$Url,

    [Parameter(Mandatory = $true)]
    [ValidateRange(12, 30)]
    [int]$Parts
)

$ErrorActionPreference = 'Stop'

# Project root is the parent of this scripts folder.
$Root = Split-Path -Parent $PSScriptRoot
$BookDir = Join-Path $Root "books\$Slug"
$SourceDir = Join-Path $BookDir 'source'
$PartsDir = Join-Path $BookDir 'parts'
$TemplatePart = Join-Path $Root 'templates\part'
$TemplatePlan = Join-Path $Root 'templates\series-plan.md'
$StatusFile = Join-Path $Root 'STATUS.md'
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

# Never overwrite an existing book.
if (Test-Path $BookDir) {
    Write-Error "Book folder already exists: $BookDir"
    exit 1
}

# 1. Folders
New-Item -ItemType Directory -Force -Path $SourceDir | Out-Null
New-Item -ItemType Directory -Force -Path $PartsDir | Out-Null

# 2. One folder per part, each with a copy of templates\part\*
for ($i = 1; $i -le $Parts; $i++) {
    $nn = '{0:D2}' -f $i
    $partDir = Join-Path $PartsDir $nn
    New-Item -ItemType Directory -Force -Path $partDir | Out-Null
    Copy-Item -Path (Join-Path $TemplatePart '*') -Destination $partDir -Recurse
}
Write-Host "Created $Parts part folders in $PartsDir"

# 3. Series plan template, with the book title filled in
$plan = [System.IO.File]::ReadAllText($TemplatePlan)
$plan = $plan.Replace('<Book title>', $Title)
[System.IO.File]::WriteAllText((Join-Path $BookDir 'series-plan.md'), $plan, $Utf8NoBom)

# 4. Save the source URL
[System.IO.File]::WriteAllText((Join-Path $SourceDir 'source-url.txt'), "$Url`r`n", $Utf8NoBom)

# 5. English auto captions only, no video
if (Get-Command yt-dlp -ErrorAction SilentlyContinue) {
    $outTemplate = Join-Path $SourceDir '%(id)s.%(ext)s'
    & yt-dlp --skip-download --write-auto-subs --sub-langs 'en' --sub-format 'vtt' -o $outTemplate $Url
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "yt-dlp failed (exit $LASTEXITCODE). Fetch captions by hand into $SourceDir."
    }
} else {
    Write-Warning 'yt-dlp is MISSING. Skipped caption download.'
}

# 6. Clean the captions into transcript.txt
$vtt = Get-ChildItem -Path $SourceDir -Filter '*.vtt' -ErrorAction SilentlyContinue | Select-Object -First 1
if ($vtt) {
    & py -3.11 (Join-Path $PSScriptRoot 'clean_vtt.py') $vtt.FullName
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "clean_vtt.py failed (exit $LASTEXITCODE)."
    }
} else {
    Write-Warning 'No .vtt file found. transcript.txt was not created.'
}

# 7. One STATUS.md row per part, stage planned
$today = Get-Date -Format 'yyyy-MM-dd'
$rows = New-Object System.Text.StringBuilder
for ($i = 1; $i -le $Parts; $i++) {
    $nn = '{0:D2}' -f $i
    [void]$rows.Append("| $Slug | $nn/$Parts |  | planned | Codex | series plan (Gate A) | $today |`r`n")
}
[System.IO.File]::AppendAllText($StatusFile, $rows.ToString(), $Utf8NoBom)
Write-Host "Added $Parts rows to STATUS.md"

Write-Host "Done: $Title ($Slug). Next: Codex writes series-plan.md (see docs\AGENT-COMMANDS.md)."
