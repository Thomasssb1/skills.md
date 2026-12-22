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

- Use the documentation skill and follow the repository's PR template when present. Keep the title short. Avoid em dashes in titles and descriptions.
- Write for a reviewer who hasn't seen the conversation. Explain what changed and why in one or two sentences. Highlight breaking changes and required actions. Skip implementation details, edge cases and step-by-step instructions.
- For multiple features or rules, give each a short bullet naming it and explaining its purpose.
- Put brief examples and supporting details in a collapsed `<details>` block labelled **Details**. Omit empty blocks. Keep the overview, validation, featured image and artifact links visible.
- For each lint or code validation rule, include two short, language-tagged code blocks under **Details**, labelled **❌ Flagged** and **✅ Allowed**. Prefer examples from tests or documentation. Change only what clears the warning.
- Aim for one validation line. Group checks by outcome and flag failures or meaningful gaps. Skip routine commands, test counts and rerun history.
- Use `--body-file` for multiline descriptions.

For example, a PR adding two lint rules could read like this.

````markdown
Two new warnings make it easier to follow function calls.

- `require-callee-before-caller` flags calls to helpers defined later in the same block.
- `no-redundant-wrappers` flags local functions that only forward arguments unchanged.

<details>
<summary>Details</summary>

### `require-callee-before-caller`

**❌ Flagged**

```luau
local Hud = {}

function Hud:Start()
    self:_bind()
end

function Hud:_bind()
    print("Binding controls")
end
```

**✅ Allowed**

```luau
local Hud = {}

function Hud:_bind()
    print("Binding controls")
end

function Hud:Start()
    self:_bind()
end
```

### `no-redundant-wrappers`

**❌ Flagged**

```luau
local function score(hits)
    return hits * 10
end

local function points(hits)
    return score(hits)
end

return points(3)
```

**✅ Allowed**

```luau
local function score(hits)
    return hits * 10
end

return score(3)
```

</details>

## Validation

Unit tests passed. Verified both warnings on sample code.
````

## Share screenshots, videos, and reports

- Always capture screenshots for frontend changes. Use short videos when they help explain interactions, animations or multi-step flows.
- If images are available, attach only the best one to the PR body with `gh pr create --attach` or `gh pr edit --attach`.
- Once the PR exists, publish longer walkthroughs and all review files to [PR Artifacts](https://docs.github.com/en/pull-requests/reference/pull-request-artifacts). Include the featured image even if it's the only file.
- Follow the [walkthrough template](references/artifact-template.md) to publish or update a report. If it contains more than the featured image, link it from the PR body and say what it shows.
- If `--attach` is unavailable, update `gh` or report the limitation. Report failed uploads and keep the body to one image at most.
- Keep review files temporary or ignored. Never commit them or use repository blob links unless the user explicitly requests Git tracking.

## Publish and hand back

- Check whether the source branch already has an open PR. Update the existing PR when it covers the same work.
- Push to the intended remote and open the PR against the verified base.
- If creation returns an uncertain result, check for the PR before retrying.
- Confirm the published PR's base, head, and file list. Verify any attachments in the body and the Artifacts tab. Return the PR URL with a brief validation summary and any unresolved blockers.
- Finish after opening unless further review, monitoring, or merging was requested.
- If the user also asks to address GitHub feedback, follow [$resolve-pr-comments](../resolve-pr-comments/SKILL.md).

## Closing and merging

- If told to merge, use a squash merge, and delete the head branch if not deleted automatically.
- Before merging ensure that all the comments have been responded to, either via comment or code changes.
