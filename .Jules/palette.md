## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-06-20 - Expanded Touch Targets for Checkboxes
**Learning:** Checkboxes inside ListTiles have very small hit targets, making them hard to tap, especially on mobile devices.
**Action:** Always add an `onTap` handler to the parent `ListTile` that toggles the `Checkbox` state to expand the interactive touch area to the entire row.
