## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2024-07-08 - Expand Checkbox Tap Targets
**Learning:** Forcing users to solely tap the small checkbox hit target in a `ListTile` reduces usability and accessibility.
**Action:** When placing a `Checkbox` inside a `ListTile`, expand the interactive touch area by adding an `onTap` handler to the `ListTile` itself that toggles the checkbox state.
