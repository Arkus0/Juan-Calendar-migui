## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Checkbox Touch Targets
**Learning:** Placing a `Checkbox` inside a `ListTile` restricts the interactive touch area to the small checkbox itself, harming accessibility.
**Action:** Always add an `onTap` handler to the parent `ListTile` that toggles the checkbox state to expand the hit target.
