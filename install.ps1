# Claude Code Skills Installer (PowerShell)
# Run: powershell -ExecutionPolicy Bypass -File install.ps1

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$targetDir = Join-Path $env:USERPROFILE ".claude\skills"

if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

$skills = Get-ChildItem -Directory $scriptDir | Where-Object { $_.Name -ne ".git" }

foreach ($skill in $skills) {
    $dest = Join-Path $targetDir $skill.Name
    if (Test-Path $dest) {
        Remove-Item $dest -Recurse -Force
    }
    Copy-Item $skill.FullName $dest -Recurse
    Write-Host "Installed: $($skill.Name)" -ForegroundColor Green
}

Write-Host "`nDone. $($skills.Count) skills installed to $targetDir" -ForegroundColor Cyan
