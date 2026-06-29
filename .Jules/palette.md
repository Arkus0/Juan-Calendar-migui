## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-06-29 - Expand interactive touch areas for list items
**Learning:** Placing a small interactive element (like a `Checkbox`) inside a `ListTile` forces the user to tap precisely on the small hit target, reducing usability.
**Action:** Always expand the interactive touch area by adding an `onTap` handler to the `ListTile` itself that toggles the state of the inner element, making the entire row tappable.
