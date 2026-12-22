# PR artifact template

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

## Publish the walkthrough

Install the [CLI extension](https://github.com/github/gh-pr-artifact#markdown-attachments) if needed with `gh extension install github/gh-pr-artifact`. Reference each image and video in the Markdown report and pass each file with `--attach`. The extension replaces local paths with GitHub attachment URLs.

For this example, include `![Booking dashboard](./dashboard.png)` in `body.md`. Publish all five files, then look up the walkthrough URL.

```sh
gh pr-artifact publish "$pr_url" --name ui-walkthrough --body-file report.md \
  --attach ./dashboard.png --attach ./create-booking.mp4 --attach ./reschedule-booking.mp4 \
  --attach ./cancellation.png --attach ./mobile.png
gh pr-artifact list "$pr_url" --json number,url --jq '.[] | [.number, .url] | @tsv'
```

Match the artifact number from `publish` to its URL. Add the link to `body.md` before updating the PR.

```sh
gh pr edit "$pr_url" --body-file body.md --attach ./dashboard.png
```

Reuse the artifact name for updates. After a push, verify that the evidence still applies before republishing it for the new head commit.

Publish HTML reports directly with `gh pr-artifact publish "$pr_url" report.html`. Summarize unsupported files in the Markdown report.
