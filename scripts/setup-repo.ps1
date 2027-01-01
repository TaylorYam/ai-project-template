# Set up a GitHub repository that was created from this template.
#
# 1. Create the labels that the issue templates and the triage workflow use.
# 2. Delete the head branch of a pull request automatically after the merge.
#
# You can run this script again: it updates the labels that already exist.
# It needs the GitHub CLI (gh), signed in with an account that has admin rights on the repository.
# Keep this file ASCII only. Windows PowerShell 5.1 can read other characters incorrectly.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup-repo.ps1
#   powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup-repo.ps1 -Repo owner/name

[CmdletBinding()]
param(
    # The target repository (owner/name). The default is the repository of this folder.
    [string]$Repo
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw 'The GitHub CLI (gh) is not installed. See https://cli.github.com/.'
}

if (-not $Repo) {
    # Use the folder of this script, not the current folder, to find the repository.
    Push-Location (Split-Path -Parent $PSScriptRoot)
    try {
        $Repo = gh repo view --json nameWithOwner --jq .nameWithOwner
        if ($LASTEXITCODE -ne 0 -or -not $Repo) {
            throw 'Cannot find the GitHub repository of this folder. Use -Repo owner/name.'
        }
    }
    finally {
        Pop-Location
    }
}

Write-Host "Target repository: $Repo"

# Fixed colors: without --color, gh can select a new color on each run.
$labels = @(
    @{ Name = 'bug'; Color = 'd73a4a'; Description = 'Something is not working' }
    @{ Name = 'task'; Color = '1d76db'; Description = 'Planned feature, improvement, or maintenance work' }
    @{ Name = 'architecture'; Color = '5319e7'; Description = 'Proposal for a lasting architecture decision' }
    @{ Name = 'needs-triage'; Color = 'fbca04'; Description = 'Maintainer needs to evaluate this issue' }
    @{ Name = 'needs-info'; Color = 'd876e3'; Description = 'Waiting on reporter for more information' }
    @{ Name = 'ready-for-agent'; Color = '0e8a16'; Description = 'Fully specified, ready for an AFK agent' }
    @{ Name = 'ready-for-human'; Color = 'c2e0c6'; Description = 'Requires human implementation' }
    @{ Name = 'wontfix'; Color = 'ffffff'; Description = 'Will not be actioned' }
)

foreach ($label in $labels) {
    gh label create $label.Name --repo $Repo --color $label.Color --description $label.Description --force
    if ($LASTEXITCODE -ne 0) {
        throw "Cannot create the label '$($label.Name)' in $Repo."
    }
    Write-Host "Label ready: $($label.Name)"
}

gh repo edit $Repo --delete-branch-on-merge
if ($LASTEXITCODE -ne 0) {
    throw "Cannot turn on automatic branch deletion in $Repo. This setting needs admin rights."
}
Write-Host 'Automatic branch deletion after a merge: on'
