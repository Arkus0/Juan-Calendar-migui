## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-30 - Dynamic Semantic Labels for Toggles
**Learning:** Screen reader users need to know both the identity of the item and the *resulting* state of interacting with it, not just its current state.
**Action:** When adding `semanticLabel` to toggles like Checkbox, use dynamic interpolation (e.g., `'Marcar ${item} como ${isDone ? "pendiente" : "completada"}'`) to describe the future state change.
