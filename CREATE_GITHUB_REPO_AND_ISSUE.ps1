param(
    [string]$RepoName = "veyra-flask-test",
    [ValidateSet("public", "private")]
    [string]$Visibility = "public"
)

$ErrorActionPreference = "Stop"
$repoRoot = $PSScriptRoot

Write-Host "Preparing GitHub repository: $RepoName" -ForegroundColor Cyan

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed or is not on PATH."
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw @"
GitHub CLI (gh) is not installed.
Install it with:
winget install --id GitHub.cli

Then run:
gh auth login
"@
}

& gh auth status
if ($LASTEXITCODE -ne 0) {
    throw "GitHub CLI is not logged in. Run: gh auth login"
}

Set-Location $repoRoot

if (-not (Test-Path -LiteralPath ".git")) {
    & git init
    & git branch -M main
}

& git add .
$status = & git status --porcelain
if ($status) {
    & git commit -m "Create controlled Veyra Flask test repository"
}

$owner = (& gh api user --jq .login).Trim()
$fullRepo = "$owner/$RepoName"
& gh repo view $fullRepo --json nameWithOwner,url 2>$null
if ($LASTEXITCODE -ne 0) {
    if ($Visibility -eq "public") {
        & gh repo create $fullRepo --public --source . --remote origin --push
    } else {
        & gh repo create $fullRepo --private --source . --remote origin --push
    }
} else {
    Write-Host "Repository $fullRepo already exists." -ForegroundColor Yellow
    & git remote get-url origin 2>$null
    if ($LASTEXITCODE -ne 0) {
        & git remote add origin "https://github.com/$fullRepo.git"
    }
    & git push -u origin main
}

$existingIssue = & gh issue list --repo $fullRepo --state open --search '"Add a health-check endpoint" in:title' --json number --jq '.[0].number' 2>$null
if (-not $existingIssue) {
    & gh issue create --repo $fullRepo --title "Add a health-check endpoint" --body-file ".\\docs\\ISSUE_BODY.md"
} else {
    Write-Host "The health-check issue already exists as #$existingIssue." -ForegroundColor Yellow
}

$repoUrl = (& gh repo view $fullRepo --json url --jq .url).Trim()
Write-Host ""
Write-Host "Repository created and pushed:" -ForegroundColor Green
Write-Host $repoUrl
Write-Host ""
Write-Host "Next: add this repository to the Veyra Agentic Dev Economy GitHub App installation." -ForegroundColor Cyan
Start-Process $repoUrl
