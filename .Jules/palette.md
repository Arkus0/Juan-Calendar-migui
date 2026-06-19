## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-06-19 - Expanded Touch Targets for Checkboxes
**Learning:** Placing a `Checkbox` inside a `ListTile` forces users to precisely tap the small checkbox hit target, which is poor for accessibility and mobile UX.
**Action:** Always add an `onTap` handler to the `ListTile` itself that toggles the checkbox state to expand the interactive area.
