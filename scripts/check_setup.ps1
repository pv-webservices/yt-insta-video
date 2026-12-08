# check_setup.ps1 - print the version of every tool this project uses.
# Read only: installs and changes nothing. PowerShell 5.1 compatible.
# Usage: .\scripts\check_setup.ps1

$ErrorActionPreference = 'Continue'

# Each entry: label, command, arguments.
$tools = @(
    @('git',      'git',     @('--version')),
    @('node',     'node',    @('--version')),
    @('npx',      'npx',     @('--version')),
    @('py -3.11', 'py',      @('-3.11', '--version')),
    @('ffmpeg',   'ffmpeg',  @('-version')),
    @('ffprobe',  'ffprobe', @('-version')),
    @('deno',     'deno',    @('--version')),
    @('yt-dlp',   'yt-dlp',  @('--version')),
    @('whisper',  'whisper', @('--version')),
    @('pipx',     'pipx',    @('--version')),
    @('claude',   'claude',  @('--version')),
    @('codex',    'codex',   @('--version'))
)

foreach ($t in $tools) {
    $label = $t[0]
    $exe = $t[1]
    $toolArgs = $t[2]
    $result = 'MISSING'

    $cmd = Get-Command $exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) {
        try {
            $out = & $exe @toolArgs 2>&1 | ForEach-Object { "$_" } | Where-Object { $_.Trim() -ne '' }
            if ($LASTEXITCODE -eq 0 -and $out) {
                $result = ($out | Select-Object -First 1).Trim()
            } elseif ($label -eq 'py -3.11') {
                $result = 'MISSING'   # py launcher exists but Python 3.11 does not
            } else {
                # Some tools (whisper) have no --version flag; report where it is.
                $result = "installed ($($cmd.Source))"
            }
        } catch {
            $result = "installed ($($cmd.Source))"
        }
    }

    Write-Host ('{0,-10} {1}' -f $label, $result)
}
