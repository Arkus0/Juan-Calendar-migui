## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-06-16 - Checkbox Touch Targets in ListTiles
**Learning:** Checkboxes inside ListTiles have small touch targets that are difficult for users to tap accurately, causing friction.
**Action:** Always add an `onTap` handler to the parent `ListTile` that toggles the checkbox state, expanding the interactive area to the full row.
