## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-20 - Expanded hit area for Checkbox items
**Learning:** Placing a small Checkbox inside a ListTile forces users to accurately tap a small hit target, leading to frustration.
**Action:** Always add an `onTap` handler to the parent `ListTile` to toggle the checkbox state, expanding the interactive touch area.
