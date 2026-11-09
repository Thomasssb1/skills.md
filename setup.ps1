$ErrorActionPreference = 'Stop'
$codexDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { "$env:USERPROFILE\.codex" }
New-Item -ItemType Directory -Path $codexDir -Force | Out-Null
New-Item -ItemType SymbolicLink -Path "$codexDir\AGENTS.md" -Target "$PSScriptRoot\AGENTS.md"
