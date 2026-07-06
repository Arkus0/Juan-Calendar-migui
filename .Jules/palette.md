## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-07-06 - Expanded Checkbox Touch Areas
**Learning:** Placing a standalone `Checkbox` within a `ListTile` restricts the interactive area to the small checkbox target, making it harder for users to toggle.
**Action:** Always add an `onTap` handler to the wrapping `ListTile` to toggle the checkbox state, expanding the overall hit area.
