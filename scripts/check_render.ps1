# check_render.ps1 - check a rendered video before showing it to the user.
# Usage: .\scripts\check_render.ps1 -Path books\<slug>\parts\NN\renders\v1.mp4
# Prints width, height, fps and duration. Exits 1 unless the video is
# 1080x1920 and no longer than 175 seconds. PowerShell 5.1 compatible.

param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

$MaxSeconds = 175
$Width = 1080
$Height = 1920

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Host "FAIL: file not found: $Path"
    exit 1
}
if (-not (Get-Command ffprobe -ErrorAction SilentlyContinue)) {
    Write-Host 'FAIL: ffprobe is MISSING'
    exit 1
}

# Ask ffprobe for the first video stream's size and frame rate, and the file duration.
$out = & ffprobe -v error -select_streams v:0 `
    -show_entries stream=width,height,r_frame_rate:format=duration `
    -of default=noprint_wrappers=1 $Path
if ($LASTEXITCODE -ne 0) {
    Write-Host "FAIL: ffprobe could not read $Path"
    exit 1
}

# Parse key=value lines into a hashtable.
$info = @{}
foreach ($line in $out) {
    $parts = $line -split '=', 2
    if ($parts.Count -eq 2) { $info[$parts[0]] = $parts[1] }
}

$w = [int]$info['width']
$h = [int]$info['height']
$duration = [double]::Parse($info['duration'], [System.Globalization.CultureInfo]::InvariantCulture)

# r_frame_rate looks like "30/1" or "30000/1001".
$fps = 0.0
$rate = $info['r_frame_rate'] -split '/'
if ($rate.Count -eq 2 -and [double]$rate[1] -ne 0) {
    $fps = [math]::Round([double]$rate[0] / [double]$rate[1], 2)
}

Write-Host "width:    $w"
Write-Host "height:   $h"
Write-Host "fps:      $fps"
Write-Host ("duration: {0:N2} s" -f $duration)

$ok = $true
if ($w -ne $Width -or $h -ne $Height) {
    Write-Host "FAIL: size is ${w}x${h}, must be ${Width}x${Height}"
    $ok = $false
}
if ($duration -gt $MaxSeconds) {
    Write-Host "FAIL: duration is over $MaxSeconds s"
    $ok = $false
}

if ($ok) {
    Write-Host 'PASS'
    exit 0
}
exit 1
