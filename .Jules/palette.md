## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Expand touch targets for List Items with Checkboxes
**Learning:** Users shouldn't have to precisely tap the tiny checkbox to toggle a task's state. Small hit areas create friction, especially on mobile.
**Action:** When a Checkbox is inside a ListTile, add an `onTap` handler to the ListTile itself that toggles the checkbox state, expanding the interactive hit area to the full row.
