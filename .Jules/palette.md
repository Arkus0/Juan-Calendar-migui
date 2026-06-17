## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Expand Checkbox Touch Targets in ListTiles
**Learning:** Users often struggle to tap the small checkbox hit target directly when it's placed inside a `ListTile`.
**Action:** Always add an `onTap` handler to the `ListTile` itself to toggle the checkbox state, expanding the interactive touch area.
