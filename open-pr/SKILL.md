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

- Use the documentation skill. Do not use em dashes in PR titles or descriptions. Follow the repository's PR template when present. Otherwise, use a short overview and a validation line.
- Keep the title short. In one or two sentences, explain what changed and why it matters. Skip implementation details, lists of edge cases, and step-by-step instructions. Call out any breaking change or action the reader needs to take.
- Keep the overview visible. When a PR introduces several rules or features, name each in a short bullet and say what it does.
- Put examples and supporting details in a `<details>` block labelled **Details**, collapsed by default. Omit the block when there's nothing to add. Keep validation, the featured image, and any artifact link visible.
- Add a brief example per item when useful. Put longer walkthroughs in PR Artifacts.
- For each lint or code validation rule, include two short, language-tagged code blocks under **Details**, labelled **❌ Flagged** and **✅ Allowed**. Use the same example with the smallest change that clears the warning. Base the pair on tests or documentation where possible.
- Aim for one line of validation. Group related checks by outcome and flag failures or meaningful gaps. Omit routine commands, test counts, and run-by-run details.
- Use `--body-file` for multiline descriptions so Markdown and newlines are preserved.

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

- Always capture screenshots for frontend changes. You can also record short videos to demonstrate interactions, animations, or multi-step flows.
- If images are available, attach **only the image that best shows the change** to the PR body with `gh pr create --attach` or `gh pr edit --attach`.
- Once the PR exists, publish all review files to [PR Artifacts](https://docs.github.com/en/pull-requests/reference/pull-request-artifacts). Include the featured image even if it is the only file.
- Reference each image and video in a Markdown report and pass each path with `--attach`. The [CLI extension](https://github.com/github/gh-pr-artifact#markdown-attachments) uploads the files to GitHub and replaces local paths with attachment URLs.
- When the artifact includes videos or extra screenshots, link to it from the PR body and briefly describe what reviewers can watch or see there. Keep those files in the artifact.
- Summarize unsupported file types in the report. Publish HTML reports directly with `gh pr-artifact publish "$pr_url" report.html`.
- Keep review files in temporary or ignored paths. Never commit them on any branch or use repository blob links unless the user explicitly requests Git tracking.

### Markdown walkthrough template

Adapt this example for `report.md`. Omit irrelevant sections. For a small visual change, a single screenshot and a short caption may be enough.

- Organize sections by user flow. Briefly explain what each section demonstrates.
- Prefer short videos for interactions and multi-step flows. Use screenshots for layouts, visual changes, and individual states.
- Include before-and-after comparisons when they help reviewers see what changed.
- Avoid repeating the PR description or test summary.

```markdown
# Booking App Walkthrough

## Overview

The dashboard lists upcoming reservations and available actions.

![Booking dashboard](./dashboard.png)

## Creating a booking

Select a date and time slot, then confirm the reservation.

![](./create-booking.mp4)

## Rescheduling a booking

Choose a new time and see the updated reservation on the dashboard.

![](./reschedule-booking.mp4)

## Cancelling a booking

The confirmation dialog shows which reservation will be cancelled.

![Cancellation confirmation](./cancellation.png)

## Mobile layout

On small screens, reservations stack in a single column.

![Mobile dashboard](./mobile.png)
```

### Publish the walkthrough

Install the extension if needed with `gh extension install github/gh-pr-artifact`. For the example above, feature the dashboard in `body.md` and attach all five files to the artifact.

```sh
gh pr-artifact publish "$pr_url" --name ui-walkthrough --body-file report.md \
  --attach ./dashboard.png --attach ./create-booking.mp4 --attach ./reschedule-booking.mp4 \
  --attach ./cancellation.png --attach ./mobile.png
# Add a link to the published walkthrough in body.md before updating the PR.
gh pr edit "$pr_url" --body-file body.md --attach ./dashboard.png
```

Reuse the artifact name when updating it. If `--attach` is unavailable, update `gh` or report the limitation. If artifact publishing fails, report the missing files and keep the body to one image at most.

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
