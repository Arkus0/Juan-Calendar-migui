## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Improve Checkbox Target and Accessibility
**Learning:** In lists with checkboxes as primary interactions, making the entire `ListTile` tappable provides a significantly better touch target on mobile devices. Additionally, an isolated checkbox lacks context for screen readers.
**Action:** Add `onTap` to the `ListTile` that triggers the checkbox action, and assign a dynamic `semanticLabel` to the `Checkbox` describing the future resulting state change.
