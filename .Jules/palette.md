## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Dynamic Semantic Labels for Toggles
**Learning:** Screen readers announce the current state of a Checkbox automatically, but without context, it can be confusing what action interacting with it will perform.
**Action:** When adding a `semanticLabel` to an interactive toggle element, dynamically describe the item's identity and the *future* resulting state change upon interaction (e.g., 'Marcar [item] como completada').
