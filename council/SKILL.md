---
name: council
description: Use when the user requests a council on the current changes or PR stack. Run three independent code reviews, verify findings and evaluate any requested score target.
license: MIT
---

# Council

- `$council` reviews the current task's changes, including relevant uncommitted files, or the PR the user names.
- `$council 9` sets a target of at least 9/10 from each reviewer. Use the number the user supplies.
- `$council stack` reviews the whole related PR stack, including how the layers interact.

Keep the review read-only unless the user also asks for changes. A score target alone does not authorize fixes. Leave GitHub review requests, replies and thread resolution to [$resolve-pr-comments](../resolve-pr-comments/SKILL.md) when requested.

## Establish the scope

Identify the intended behavior, repository rules, base, head and available validation results. Check existing feedback so you can distinguish known issues from new findings. For a stack, verify live base and head refs, review each layer against its own base and check the combined result. Give all reviewers the same revisions and scope.

## Run independent reviews

Launch three read-only reviewers in parallel. Honor the user's model choices. Otherwise prefer a different provider for each role. In T3 Code, check `orchestrator_capabilities` and use `delegate_task` for cross-provider reviews.

| Preferred reviewer | Focus |
| --- | --- |
| Codex | Correctness, regressions, concurrency and failure paths |
| Gemini | Architecture, unnecessary complexity, duplication and existing library support |
| Muse | What tests prove, coverage gaps and redundant tests using [$writing-tests](../writing-tests/SKILL.md) when available |

Each reviewer can flag any material issue. Ask them to work independently, without editing, delegating further or posting anywhere. Require a file and line, a concrete failure scenario or demonstrated cost, and the smallest useful correction for each finding. Ask for a score out of 10 with reasons. If a reviewer is unavailable, disclose the gap and report only actual results.

## Verify and report

Trace or reproduce each claim against the reviewed code. Combine duplicates and explain material disagreements using evidence. For a stack, identify the first PR responsible and whether a later layer fixes the issue. If the code changed during review, recheck affected findings and label scores with the revision reviewed.

If the user asked for fixes, wait for all reviews to finish, then fix only verified, in-scope issues and run focused checks. If the code changed as a result, run one final round with fresh reviewers. Never expand scope or add tests just to raise a score.

Report confirmed findings in severity order with code links, impact and recommended fixes. Include each reviewer's score per round in the thread, using `no score` for missing scores. A target is met only when all three reviewers reach it on the same revision. Flag remaining risks and unverified checks. Keep results in the conversation unless the user asks to publish them.
