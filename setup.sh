#!/usr/bin/env bash
set -e
repo_dir="$(cd -- "$(dirname -- "$0")" && pwd -P)"
codex_dir="${CODEX_HOME:-$HOME/.codex}"
mkdir -p -- "$codex_dir"
[[ ! -e "$codex_dir/AGENTS.md" ]]
ln -s -- "$repo_dir/AGENTS.md" "$codex_dir/AGENTS.md"
