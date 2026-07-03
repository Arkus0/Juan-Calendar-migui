## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2023-10-24 - Expand Checkbox Touch Area in ListTile
**Learning:** Forcing users to tap a small Checkbox hit target inside a larger ListTile decreases usability and can cause frustration, especially on mobile devices.
**Action:** Always add an `onTap` handler to the parent `ListTile` when it contains a `Checkbox`, toggling the checkbox state to expand the interactive touch area.
