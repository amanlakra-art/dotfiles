# install.ps1 — Deploy Claude Code skills to ~/.claude/commands/

$source = Join-Path $PSScriptRoot "claude\commands"
$dest   = Join-Path $env:USERPROFILE ".claude\commands"

if (-not (Test-Path $dest)) {
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Write-Host "Created $dest"
}

$files = Get-ChildItem -Path $source -Filter "*.md"

foreach ($file in $files) {
    $target = Join-Path $dest $file.Name
    Copy-Item -Path $file.FullName -Destination $target -Force
    Write-Host "Installed: $($file.Name) → $target"
}

Write-Host ""
Write-Host "Done. Restart Claude Code to pick up new skills."
