## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Interactive Area Sizing
**Learning:** Forcing users to tap directly on a small trailing/leading Checkbox in a ListTile creates a frustrating mobile experience due to the small hit target.
**Action:** Always add an `onTap` handler to the parent `ListTile` itself to expand the interactive touch area to the entire row, making it much easier to select options on touch screens.
