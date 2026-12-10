[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[A-Za-z0-9-]+$')]
    [string]$Username,
    [string]$Owner = "harshjang",
    [string]$Repository = "FloodTwin-IITR"
)
$ErrorActionPreference = "Stop"
$RepoFullName = "$Owner/$Repository"
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw "Install GitHub CLI first: https://cli.github.com/" }
gh auth status
if ($LASTEXITCODE -ne 0) { throw "GitHub CLI is not authenticated." }
$CurrentUser = gh api user --jq .login
if ($LASTEXITCODE -ne 0 -or $CurrentUser -ne $Owner) { throw "Authenticate as repository owner '$Owner' before creating contributor branches." }
$ExistingBranch = gh api "repos/$RepoFullName/branches/$Username" 2>$null
if ($LASTEXITCODE -eq 0) { throw "Branch '$Username' already exists. No change made." }
$MainSha = gh api "repos/$RepoFullName/git/ref/heads/main" --jq .object.sha
if ($LASTEXITCODE -ne 0 -or -not $MainSha) { throw "Could not read main. Check repository and permissions." }
$Body = @{ ref = "refs/heads/$Username"; sha = $MainSha } | ConvertTo-Json
$Body | gh api --method POST "repos/$RepoFullName/git/refs" --input - | Out-Null
if ($LASTEXITCODE -ne 0) { throw "Could not create personal branch. Check if it already exists and inspect GitHub CLI output." }
& (Join-Path $PSScriptRoot "Set-BranchProtection.ps1") -BranchName $Username -Owner $Owner -Repository $Repository
if ($LASTEXITCODE -ne 0) { throw "Branch '$Username' was created, but its protection failed. Do not use it until protection is configured." }
Write-Host "Created and protected personal branch '$Username' from main in $RepoFullName" -ForegroundColor Green
