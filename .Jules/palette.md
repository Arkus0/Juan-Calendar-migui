## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Interactive List Items and Semantic Labels
**Learning:** Checkboxes in list items are small touch targets, and without proper labels, screen readers do not announce the outcome of toggling them.
**Action:** Add an `onTap` handler to the parent `ListTile` to make the entire row tappable, and use a dynamically updating `semanticLabel` on the `Checkbox` describing the future state change.
