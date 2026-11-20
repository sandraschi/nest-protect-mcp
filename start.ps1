param(
    [switch]$Headless,
    [switch]$BackendOnly,
    [switch]$FrontendOnly,
    [switch]$NoBrowser
)

# Fleet-standard delegate: the real launcher is web_sota\start.ps1 (central
# engine + repo fleet-start.config.ps1). The previous root script ran
# `uv run -m nest_protect_mcp` (stdio MCP, never HTTP) so :10752/:10753
# could never answer, and the frontend never started. Same pattern as
# openmanus-mcp (fixed 2026-11-20).
$delegate = Join-Path $PSScriptRoot "web_sota\start.ps1"
if (-not (Test-Path $delegate)) {
    Write-Host "ERROR: Missing $delegate" -ForegroundColor Red
    exit 1
}

$args = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $delegate)
if ($Headless) { $args += '-Headless' }
if ($BackendOnly) { $args += '-BackendOnly' }
if ($FrontendOnly) { $args += '-FrontendOnly' }
if ($NoBrowser) { $args += '-NoBrowser' }

& powershell.exe @args
exit $LASTEXITCODE
