[CmdletBinding()]
param(
    [string]$Owner = "harshjang",
    [string]$Repository = "FloodTwin-IITR"
)
$ErrorActionPreference = "Stop"
$RepoFullName = "$Owner/$Repository"
$Description = "FloodTwin IITR - collaborative flood-risk and flood-impact digital-twin research and engineering project."
function Assert-ExitCode([string]$Action) { if ($LASTEXITCODE -ne 0) { throw "$Action failed (exit code $LASTEXITCODE). Review the command output." } }
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw "GitHub CLI (gh) is not installed. Install it from https://cli.github.com/ and reopen PowerShell." }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "Git is not installed. Install Git for Windows and reopen PowerShell." }
Push-Location (Resolve-Path (Join-Path $PSScriptRoot ".."))
try {
    gh auth status
    Assert-ExitCode "GitHub CLI authentication check"
    $AuthenticatedUser = gh api user --jq .login
    Assert-ExitCode "Reading authenticated GitHub user"
    if ($AuthenticatedUser -ne $Owner) { throw "Authenticated as '$AuthenticatedUser', but this setup targets '$Owner'. Authenticate with the intended account or pass -Owner explicitly." }

    gh api "repos/$RepoFullName" | Out-Null
    if ($LASTEXITCODE -eq 0) { throw "Repository $RepoFullName already exists or is visible. Aborting without modifying it." }

    if (-not (Test-Path ".git")) { git init -b main; Assert-ExitCode "Git initialization" }
    $Branch = git branch --show-current
    if ($Branch -ne "main") { throw "Current branch is '$Branch', not 'main'. Switch or initialise main before continuing." }
    git add -A
    Assert-ExitCode "Staging scaffold"

    # The first run has an unborn main branch. Avoid `git rev-parse HEAD` here:
    # its expected non-zero result writes to stderr, which can terminate some
    # PowerShell configurations when ErrorActionPreference is Stop.
    git show-ref --verify --quiet "refs/heads/main"
    $HasMainCommit = ($LASTEXITCODE -eq 0)

    # Ensure a first commit can be created even on a machine with no Git identity
    # configured. Use GitHub's non-public noreply address, not a personal email.
    $ConfiguredName = git config user.name
    if (-not $ConfiguredName) {
        $GitAuthorName = gh api user --jq '.name // .login'
        Assert-ExitCode "Reading GitHub display name"
        git config --local user.name "$GitAuthorName"
        Assert-ExitCode "Configuring local Git author name"
    }
    $ConfiguredEmail = git config user.email
    if (-not $ConfiguredEmail) {
        $GitHubId = gh api user --jq '.id'
        Assert-ExitCode "Reading GitHub account ID"
        $GitHubLogin = gh api user --jq '.login'
        Assert-ExitCode "Reading GitHub login"
        $GitNoreplyEmail = "$GitHubId+$GitHubLogin@users.noreply.github.com"
        git config --local user.email "$GitNoreplyEmail"
        Assert-ExitCode "Configuring local Git author email"
    }

    if (-not $HasMainCommit) {
        git commit -m "Initialise FloodTwin IITR repository scaffold"
        Assert-ExitCode "Creating initial commit"
    } else {
        git diff --cached --quiet
        $DiffExitCode = $LASTEXITCODE
        if ($DiffExitCode -eq 1) {
            git commit -m "Prepare FloodTwin IITR repository scaffold"
            Assert-ExitCode "Committing scaffold"
        } elseif ($DiffExitCode -ne 0) {
            throw "Could not inspect staged changes (git diff exit code $DiffExitCode)."
        }
    }

    gh repo create $RepoFullName --public --source . --remote origin --push --description $Description --disable-wiki
    Assert-ExitCode "Creating public GitHub repository and pushing main"

    gh api --method PATCH "repos/$RepoFullName" `
        -F has_issues=true `
        -F has_projects=false `
        -F has_wiki=false `
        -F allow_squash_merge=true `
        -F allow_merge_commit=false `
        -F allow_rebase_merge=false `
        -F delete_branch_on_merge=true | Out-Null
    Assert-ExitCode "Applying repository settings"

    try {
        & (Join-Path $PSScriptRoot "Set-BranchProtection.ps1") -BranchName "main" -Owner $Owner -Repository $Repository
        if ($LASTEXITCODE -ne 0) { throw "Branch protection script returned a non-zero exit code." }
    } catch {
        Write-Warning "The remote repository has been created and pushed, but main protection did NOT complete. Do not onboard contributors yet. Details: $($_.Exception.Message)"
        Write-Warning "After resolving GitHub plan / permission requirements, run: .\scripts\Set-BranchProtection.ps1 -BranchName main"
        throw
    }

    Write-Host "`nRepository created and settings applied. Repository summary:" -ForegroundColor Green
    gh repo view $RepoFullName --json name,url,visibility,defaultBranchRef
    Assert-ExitCode "Reading repository summary"
    Write-Host "`nNEXT: keep write access limited to maintainers, follow CONTRIBUTING.md, and only publish data/code cleared for public release." -ForegroundColor Cyan
    Write-Host "Repository: https://github.com/$RepoFullName"
}
finally { Pop-Location }

