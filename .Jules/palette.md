## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-07-07 - Expand Touch Area for List Checkboxes
**Learning:** Placing a `Checkbox` inside a `ListTile` restricts the interactive touch area to just the small checkbox element, leading to a frustrating user experience, particularly on mobile.
**Action:** Always add an `onTap` handler to the parent `ListTile` to toggle the checkbox state, expanding the hit target to the entire row.
