# Shared agent configuration

## Skills

| Skill | Purpose |
| --- | --- |
| [`$catch-up`](catch-up/SKILL.md) | Check the current thread, branch and linked PRs, then recommend the next step. |
| [`$council`](council/SKILL.md) | Get three independent reviews. Use `$council 9` for a 9/10 target per reviewer or `$council stack` for a PR stack. |
| [`$documentation`](documentation/SKILL.md) | Write or revise READMEs, guides, changelogs and code comments. |
| [`$frontend-design`](frontend-design/SKILL.md) | Design or refine an interface's layout, typography and visual style. |
| [`$open-pr`](open-pr/SKILL.md) | Commit and push the current changes, then open or update a pull request. |
| [`$resolve-pr-comments`](resolve-pr-comments/SKILL.md) | Request or await Codex review, address feedback and resolve GitHub threads. |
| [`$unslop`](unslop/SKILL.md) | Cut filler and formulaic phrasing while preserving the writer's voice. |
| [`$write-blind-tests`](write-blind-tests/SKILL.md) | Write tests from the public contract alone using the next lower model tier by default. To choose a writer, try `Implement a linked list. Use DeepSeek V4.1 Flash to write blind tests.` |
| [`$writing-tests`](writing-tests/SKILL.md) | Check that tests prove the intended behavior and flag missing or redundant coverage. |

## Installation

Install all skills globally for Codex with the [skills CLI](https://github.com/vercel-labs/skills) (requires Node.js).

```sh
npx skills@latest add Thomasssb1/skills.md --global --agent codex --skill '*'
```

Replace `'*'` with a skill name to install just one. Run `npx skills@latest update --global` for updates or repeat the install command to pick up new skills.

### Link a local checkout instead

To keep the skills and [AGENTS.md](AGENTS.md) in sync with this repo, run setup from a permanent checkout.

- On Windows, run `.\setup.ps1` in PowerShell. Use administrator privileges when creating the `AGENTS.md` link.
- On macOS or Linux, run `bash ./setup.sh`.

Setup preserves existing files and links. Rerun it after adding a skill.

## Licenses

Original work in this repository is available under the [MIT License](LICENSE). Imported skills retain their upstream licenses.

- Anthropic's [frontend-design](https://github.com/anthropics/skills/blob/41bbe19d1a1a7eaab5e7bb9050a417e5c6cffc8f/skills/frontend-design/SKILL.md) uses the [Apache License 2.0](frontend-design/LICENSE.txt).
- Lauren Tan's [unslop](https://github.com/cursor/plugins/blob/2f87c854fe3e2fcda44ca86b46ede35aad3c46b7/pstack/skills/unslop/SKILL.md) from pstack uses the [MIT License](unslop/LICENSE).
- Theo Browne's [catch-up](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up/SKILL.md) and [council](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/council/SKILL.md) from tstack are adapted under the MIT License, included with [catch-up](catch-up/LICENSE) and [council](council/LICENSE).
