# Fill GitHub account + securefix-public metadata via gh CLI.
# Requires: gh auth login (scopes: repo, user, read:user)
#
# Usage:
#   cd securefix-public
#   powershell -ExecutionPolicy Bypass -File .\scripts\Fill-GitHub-Public.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\Fill-GitHub-Public.ps1 -SkipProfile
#   powershell -ExecutionPolicy Bypass -File .\scripts\Fill-GitHub-Public.ps1 -KeepIssues

param(
    [string]$Owner = "adragun1977-cyber",
    [string]$Repo = "securefix-public",
    [switch]$SkipProfile,
    [switch]$SkipProfileReadme,
    [switch]$KeepIssues
)

$ErrorActionPreference = "Stop"

function Assert-Gh {
    if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
        throw "gh CLI not found. Install: https://cli.github.com/"
    }
    $null = gh auth status 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "gh is not authenticated. Run: gh auth login"
    }
}

function Write-Step([string]$msg) {
    Write-Host ""
    Write-Host "==> $msg" -ForegroundColor Cyan
}

Assert-Gh
$full = "$Owner/$Repo"
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

# --- Profile (user) ---
if (-not $SkipProfile) {
    Write-Step "Profile: name / bio / website / location / company"
    $bio = "SecureFix - Audit Record / Evidence Bundle (Product 2.0 pilot candidate). Public schema + samples; product source stays private."
    if ($bio.Length -gt 160) { $bio = $bio.Substring(0, 157) + "..." }

    $body = @{
        name     = "SecureFix"
        company  = "SecureFix"
        blog     = "https://securefix.pro"
        location = "EU"
        bio      = $bio
    } | ConvertTo-Json -Compress

    $body | gh api -X PATCH /user -H "Accept: application/vnd.github+json" --input -
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Profile PATCH needs scope 'user'. Run once:"
        Write-Warning "  gh auth refresh -h github.com -s user"
        Write-Warning "Then re-run this script. Continuing with repo settings..."
    } else {
        Write-Host "Profile updated."
    }
} else {
    Write-Host "Skip profile (-SkipProfile)."
}

# --- Public repo About ---
Write-Step "Repo About: description / homepage / topics"
gh repo edit $full `
    --description "SecureFix Product 2.0 public showcase - schema v1 + sample Evidence Bundles (not product source)" `
    --homepage "https://securefix.pro" `
    --add-topic security `
    --add-topic audit `
    --add-topic evidence-bundle `
    --add-topic schema `
    --add-topic golang `
    --add-topic python `
    --add-topic javascript `
    --add-topic fintech `
    --add-topic sbom
if ($LASTEXITCODE -ne 0) { throw "gh repo edit (about/topics) failed" }

# --- Showcase defaults (not an OSS product tracker) ---
Write-Step "Repo features: wiki / projects / discussions off"
$featureArgs = @(
    "repo", "edit", $full,
    "--enable-wiki=false",
    "--enable-projects=false",
    "--enable-discussions=false"
)
if (-not $KeepIssues) {
    $featureArgs += "--enable-issues=false"
    Write-Host "Issues: disabled (use -KeepIssues to leave on)"
} else {
    Write-Host "Issues: kept (-KeepIssues)"
}
& gh @featureArgs
if ($LASTEXITCODE -ne 0) { throw "gh repo edit (features) failed" }

# --- Pin on profile via GraphQL (best-effort; API may not expose pin mutation) ---
Write-Step "Pin repo on profile (best-effort)"
try {
    $repoId = gh api "repos/$full" --jq .node_id 2>$null
    Write-Host "Repo node_id: $repoId"
    Write-Warning "GitHub no longer exposes a reliable public pin mutation via gh. Pin manually once:"
    Write-Host "  https://github.com/$Owner  ->  Customize your pins  ->  $Repo"
} catch {
    Write-Warning "Pin step skipped: $_"
}

# --- Special profile README repo Owner/Owner ---
if (-not $SkipProfileReadme) {
    Write-Step "Profile README repo ($Owner/$Owner)"
    $profileRepo = "$Owner/$Owner"
    $profileReadmeSrc = Join-Path $scriptRoot "profile-README.md"
    if (-not (Test-Path $profileReadmeSrc)) {
        throw "Missing $profileReadmeSrc"
    }

    $exists = $false
    try {
        $null = gh api "repos/$profileRepo" 2>$null
        if ($LASTEXITCODE -eq 0) { $exists = $true }
    } catch {
        $exists = $false
    }

    if (-not $exists) {
        Write-Host "Creating public repo $profileRepo ..."
        gh repo create $profileRepo --public --description "GitHub profile README"
        if ($LASTEXITCODE -ne 0) { throw "gh repo create $profileRepo failed" }
    }

    $tmp = Join-Path $env:TEMP "gh-profile-readme-$Owner"
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    New-Item -ItemType Directory -Path $tmp | Out-Null
    Copy-Item $profileReadmeSrc (Join-Path $tmp "README.md") -Force

    Push-Location $tmp
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        git init -q
        git checkout -b main 2>&1 | Out-Null
        git add README.md
        git -c user.name="$Owner" -c user.email="info@securefix.pro" commit -q -m "Profile README for SecureFix public presence"
        git remote remove origin 2>&1 | Out-Null
        git remote add origin "https://github.com/$profileRepo.git"
        git push -u origin main 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Push rejected - trying --force for profile README bootstrap..."
            git push -u origin main --force 2>&1 | Out-Null
            if ($LASTEXITCODE -ne 0) {
                Write-Warning "Could not push profile README to $profileRepo"
            } else {
                Write-Host "Profile README force-pushed to $profileRepo"
            }
        } else {
            Write-Host "Profile README pushed to $profileRepo"
        }
    } finally {
        $ErrorActionPreference = $prevEap
        Pop-Location
    }
} else {
    Write-Host "Skip profile README (-SkipProfileReadme)."
}

# --- Summary ---
Write-Step "Done - current state"
gh api user --jq "{login,name,bio,blog,company,location}"
gh api "repos/$full" --jq "{description,homepage,has_issues,has_wiki,has_projects,has_discussions,license:.license.spdx_id,topics}"
Write-Host ""
Write-Host "Repo:    https://github.com/$full"
Write-Host "Profile: https://github.com/$Owner"
Write-Host "Site:    https://securefix.pro"
