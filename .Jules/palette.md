## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-27 - Expand Checkbox touch targets
**Learning:** Users shouldn't have to tap exactly on the small checkbox hit target in a list item.
**Action:** Expand the interactive touch area by adding an `onTap` handler to the `ListTile` itself that toggles the checkbox state.
