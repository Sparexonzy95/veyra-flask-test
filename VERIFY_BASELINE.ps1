$ErrorActionPreference = "Stop"
$repoRoot = $PSScriptRoot
$venv = Join-Path $repoRoot ".venv"

Set-Location $repoRoot

if (-not (Test-Path -LiteralPath $venv)) {
    python -m venv .venv
}

& ".\\.venv\\Scripts\\python.exe" -m pip install -r requirements.txt
& ".\\.venv\\Scripts\\python.exe" -m pytest -q

if ($LASTEXITCODE -ne 0) {
    throw "Baseline tests failed."
}

Write-Host "Baseline repository tests passed." -ForegroundColor Green
