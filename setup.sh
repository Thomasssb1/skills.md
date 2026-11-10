#!/usr/bin/env bash
set -euo pipefail
repo_dir="$(cd -- "$(dirname -- "$0")" && pwd -P)"
codex_dir="${CODEX_HOME:-$HOME/.codex}"
skills_dir="$HOME/.agents/skills"

link_if_missing() {
    local target="$1" destination="$2"
    if [[ -e "$destination" || -L "$destination" ]]; then
        printf 'Keeping existing: %s\n' "$destination"
        return
    fi

    mkdir -p -- "$(dirname -- "$destination")"
    ln -s -- "$target" "$destination"
    printf 'Linked: %s -> %s\n' "$destination" "$target"
}

link_if_missing "$repo_dir/AGENTS.md" "$codex_dir/AGENTS.md"

for skill_file in "$repo_dir"/*/SKILL.md; do
    [[ -f "$skill_file" ]] || continue
    skill_dir="$(dirname -- "$skill_file")"
    link_if_missing "$skill_dir" "$skills_dir/$(basename -- "$skill_dir")"
done
