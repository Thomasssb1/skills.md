---
name: open-pr
description: Prepare, commit, push, and open a pull request for the current task or branch when requested.
license: MIT
---

# Open a pull request

## Prepare the branch

- Read applicable repository instructions. Determine the intended base branch; preserve the parent branch for stacked PRs.
- Inspect the working tree, commits, and complete diff against the base. Include only changes within the requested task or branch scope.
- Use capitalized kebab case without a tag or slash prefix, such as `Test-Module-Alignment`. Rename nonconforming task branches before opening the PR.
- Commit task changes in logical chunks. Preserve unrelated working-tree changes and avoid unnecessary history rewrites.

## Write the description

- Follow the repository's PR template. Otherwise, use a brief summary and validation results.
- Lead with the concrete problem and resulting behavior. Describe the final change for a reviewer who has not seen the conversation.
- Use the documentation skill to keep the text concise and readable.
- Keep the title and description concise. Include technical details, limitations, and screenshots when useful for review. For example, frontend changes should always have screenshots attached.
- Use `--body-file` for multiline descriptions so Markdown and newlines are preserved.

## Attach screenshots and videos

- Keep review media in temporary or ignored paths. Never commit it on any branch or use repository blob links unless the user explicitly requests Git tracking.
- Upload requested media with `gh --attach`, for example:
  `gh pr edit <number> --body-file <body.md> --attach <file>`
- If `--attach` is unavailable, update `gh` or report the limitation. Do not work around it by committing the media.

## Publish and hand back

- Check whether the source branch already has an open PR. Update the existing PR when it covers the same work.
- Push to the intended remote and open the PR against the verified base.
- If creation returns an uncertain result, check for the PR before retrying.
- Confirm the published PR's base, head, and file list. Return its URL with a brief validation summary and any unresolved blockers.
- Finish after opening unless further review, monitoring, or merging was requested.

## Handling review

- All comments left should be read and if relevant then the code changes should be pushed upstream.
- When pushing changes or ignoring the comment, always make sure the comment is resolved once upstream has the changes.

## Closing and merging

- If told to merge, use a squash merge, and delete the head branch if not deleted automatically.
- Before merging ensure that all the comments have been responded to, either via comment or code changes.
