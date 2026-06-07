## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Semantic Labels for Checkboxes
**Learning:** The `Checkbox` widget lacks built-in semantic meaning regarding its context when checked or unchecked, affecting screen reader announcements.
**Action:** Always use the `semanticLabel` property on interactive toggles to explicitly declare the identity of the item and its resulting state change when toggled (e.g., 'Marcar "[Item]" como completada').
