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

For the example above, feature the dashboard in `body.md` and attach all five files to the artifact.

```sh
gh pr-artifact publish "$pr_url" --name ui-walkthrough --body-file report.md \
  --attach ./dashboard.png --attach ./create-booking.mp4 --attach ./reschedule-booking.mp4 \
  --attach ./cancellation.png --attach ./mobile.png
# Add a link to the published walkthrough in body.md before updating the PR.
gh pr edit "$pr_url" --body-file body.md --attach ./dashboard.png
```
