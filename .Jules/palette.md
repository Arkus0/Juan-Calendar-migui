## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-06-18 - Expand Checkbox Touch Area
**Learning:** Forcing users to tap a small `Checkbox` hit target inside list items is frustrating and degrades accessibility.
**Action:** Always add an `onTap` handler to the parent `ListTile` to toggle the checkbox, expanding the interactive area.
