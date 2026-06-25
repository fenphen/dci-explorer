# publish.ps1 — push the current index.html live to GitHub Pages.
# Usage: right-click > "Run with PowerShell", or run:  ./publish.ps1 "what I changed"
param([string]$message = "Update DCI explorer")

Set-Location $PSScriptRoot
$env:Path += ";C:\Program Files\GitHub CLI"

git add -A
git commit -m $message
git push

Write-Host ""
Write-Host "Pushed. Live in ~30-60s at: https://fenphen.github.io/dci-explorer/" -ForegroundColor Green
