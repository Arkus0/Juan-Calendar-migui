## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Dynamic Semantic Labels for Toggles
**Learning:** The `semanticLabel` property on interactive toggles like `Checkbox` can be used to dynamically describe the item's identity and its *future* resulting state change upon interaction, avoiding the need for a wrapping `Semantics` widget.
**Action:** Always provide dynamically formatted string descriptions indicating future state when adding a semantic label to a `Checkbox`.
