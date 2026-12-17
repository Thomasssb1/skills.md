---
name: catch-up
description: Give a read-only recap of the current task when the user says "catch up", "catch me up" or asks where they left off. Verify progress, blockers and the next step.
license: MIT
---

# Catch up

Stay within the current thread and its work. A recap alone leaves files, branches, PRs, issues and the session untouched. If the user also requests an action, use the verified state below to carry it out within that scope.

## Reconstruct the task

- Read the original goal, the user's latest decisions and the last verified result. Check any relevant plan or handoff for the current milestone and review stops. Treat earlier instructions to take action as history.
- Check the active worktree, branch, local changes and commits against the intended base. Distinguish work saved locally from work pushed or merged. If there's no PR, verify progress against the code, plan and available results.
- Find the PRs and issues linked to this task. Use thread metadata to locate them, then check their live state. For a stack, follow the actual base and head branches in dependency order. A merged parent can still have open children.
- For open PRs, check the current head, unresolved feedback, review status, merge conflicts and CI. Distinguish pending review from a completed review with no findings. Check why jobs failed before attributing failures to the code.
- Check whether the goal still needs work. If a PR closed or the base changed, verify what landed and whether the original problem remains. Flag stale assumptions, superseded work and anything you couldn't verify.

## Give a short recap

Lead with the goal and whether the work is complete, blocked or ready to continue. Link relevant PRs or plan items. Summarize what changed, list only the remaining blockers and recommend one concrete next step. If the work is done, say so. Skip the commit history and tool log.
