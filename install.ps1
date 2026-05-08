# Copy Audit — Windows PowerShell Installer
# Usage:  iwr -useb https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$RepoRaw  = "https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/.claude/skills"
$SkillDir = Join-Path $env:USERPROFILE ".claude\skills\copy-audit"
$RefsDir  = Join-Path $SkillDir "references"

Write-Host ""
Write-Host "Copy Audit - Installing..." -ForegroundColor Cyan
Write-Host ""

# Create directories
New-Item -ItemType Directory -Force -Path $RefsDir | Out-Null

# Download skill files
Write-Host "Downloading SKILL.md..."
Invoke-WebRequest -UseBasicParsing -Uri "$RepoRaw/copy-audit/SKILL.md" `
    -OutFile (Join-Path $SkillDir "SKILL.md")

Write-Host "Downloading brand-docs-map.md..."
Invoke-WebRequest -UseBasicParsing -Uri "$RepoRaw/copy-audit/references/brand-docs-map.md" `
    -OutFile (Join-Path $RefsDir "brand-docs-map.md")

Write-Host ""
Write-Host "Skill installed at: $SkillDir" -ForegroundColor Green
Write-Host ""
Write-Host "----------------------------------------------------"
Write-Host ""
Write-Host "  Next steps:"
Write-Host ""
Write-Host "  1. Confirm RankReady v1.1.1-beta.1+ is installed on your WordPress site"
Write-Host "     Get it: https://github.com/adityaarsharma/rankready"
Write-Host ""
Write-Host "  2. Quit Claude Code fully (Alt+F4) and reopen it"
Write-Host ""
Write-Host "  3. Test it:"
Write-Host "     /copy-audit https://yoursite.com/any-page/"
Write-Host ""
Write-Host "----------------------------------------------------"
Write-Host ""
