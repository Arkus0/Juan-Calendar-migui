## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Expanded Touch Area for List Items
**Learning:** Placing a small checkbox inside a `ListTile` forces users to precisely tap a tiny hit target, causing poor UX and accessibility.
**Action:** Always add an `onTap` handler to the parent `ListTile` to toggle the checkbox state, effectively expanding the interactive touch area to the entire row.
