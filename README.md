# Shared agent configuration

Install the skills globally for Codex with the [skills CLI](https://github.com/vercel-labs/skills):

```sh
npx skills@latest add Thomasssb1/skills.md --global --agent codex --skill '*'
```

This uses the same installer offered by [mattpocock/skills](https://github.com/mattpocock/skills). It requires Node.js and installs a separate copy, so you don't need to keep a local checkout. Omit `--agent codex` to choose other agents, or replace `'*'` with a skill name to install just one.

To update installed skills, run `npx skills@latest update --global`. Run the install command again to pick up newly added skills. This installs skills only; use the setup scripts below to link `AGENTS.md` too.

## Link this checkout

For skills that stay in sync as you edit or pull this repo, run setup from a permanent checkout:

Windows (administrator PowerShell when creating the `AGENTS.md` link):

```powershell
.\setup.ps1
```

macOS / Linux:

```bash
bash ./setup.sh
```

Setup links `AGENTS.md` into `CODEX_HOME` (default `~/.codex`) and each top-level folder containing `SKILL.md` into `~/.agents/skills`, the [global skills directory Codex scans](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills). Skill folders are discovered automatically; rerun setup after adding one.

Windows uses directory junctions for skills, so adding them needs no administrator privileges once the `AGENTS.md` link exists. macOS and Linux use symlinks.

Existing files, directories, and links are kept, so setup is safe to rerun. To replace an existing installation with a live link, move it aside first. If migrating skills from `~/.codex/skills`, move aside old copies of the same skills to avoid duplicates. Keep the linked checkout in place; avoid linking to a temporary worktree.

## Licenses

Original work in this repository is available under the [MIT License](LICENSE). Two imported skills retain their upstream licenses.

- Anthropic's [frontend-design](https://github.com/anthropics/skills/blob/2235be7c60b551f5de82ade908fd3816455afcda/skills/frontend-design/SKILL.md) uses the [Apache License 2.0](frontend-design/LICENSE.txt).
- Lauren Tan's [unslop](https://github.com/cursor/plugins/blob/bc697d0a5a163cec979e362b601e36f5616083fd/pstack/skills/unslop/SKILL.md) from pstack uses the [MIT License](unslop/LICENSE).
