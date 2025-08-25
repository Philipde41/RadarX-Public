# --- RadarX auto commit & push ---
$RepoPath = $PSScriptRoot
$Branch   = "main"

Set-Location $RepoPath

try {
  git rev-parse --is-inside-work-tree *>$null
} catch {
  Write-Output "Not a git repository: $RepoPath"
  exit 1
}

$pending = git status --porcelain
if ([string]::IsNullOrWhiteSpace($pending)) {
  Write-Output "No changes. Skipping."
  exit 0
}

$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
$commitMsg = "auto: save work @ $stamp"

git pull --rebase
git add -A
git commit -m "$commitMsg"
git push origin $Branch

Write-Output "Pushed: $commitMsg"
