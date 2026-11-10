$ErrorActionPreference = 'Stop'
$codexDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { "$env:USERPROFILE\.codex" }
$skillsDir = "$env:USERPROFILE\.agents\skills"

function Add-LinkIfMissing {
    param([string]$Path, [string]$Target, [string]$LinkType = 'SymbolicLink')

    if (Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue) {
        Write-Host "Keeping existing: $Path"
        return
    }

    New-Item -ItemType Directory -Path (Split-Path -Parent $Path) -Force | Out-Null
    New-Item -ItemType $LinkType -Path $Path -Target $Target | Out-Null
    Write-Host "Linked: $Path -> $Target"
}

Add-LinkIfMissing -Path "$codexDir\AGENTS.md" -Target "$PSScriptRoot\AGENTS.md"

Get-ChildItem -LiteralPath $PSScriptRoot -Directory | ForEach-Object {
    if (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf) {
        Add-LinkIfMissing -Path (Join-Path $skillsDir $_.Name) -Target $_.FullName -LinkType Junction
    }
}
