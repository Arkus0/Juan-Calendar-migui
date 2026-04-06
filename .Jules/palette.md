## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Task List Tap Targets
**Learning:** In list views where a checkbox is the primary interactive element (like `TaskCard`), users often try to tap the entire row to toggle the state, not just the small checkbox. Relying only on the checkbox's `onChanged` creates a frustrating, overly precise tap requirement.
**Action:** Always add an `onTap` handler to the wrapping structural widget (e.g., `ListTile` or `Card`) that triggers the same state change as the checkbox, significantly expanding the interactive touch area for mobile users.
