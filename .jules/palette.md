## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2025-01-26 - Tappable List Items for Checkboxes
**Learning:** Having only a `Checkbox` interactive within a `ListTile` creates a frustratingly small touch target for mobile users. The primary interactive element should span the row.
**Action:** Always add an `onTap` handler to the `ListTile` to toggle the child `Checkbox` state, and conditionally assign `null` to `onTap` if the toggle callback is disabled to avoid false interaction feedback.
