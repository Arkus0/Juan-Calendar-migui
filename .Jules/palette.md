## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Dynamic Semantic Labels for Toggles
**Learning:** Adding static semantic labels to interactive toggles like checkboxes can leave screen reader users unaware of the *result* of their action.
**Action:** Use dynamic semantic labels that describe the item's identity and the *future* resulting state change upon interaction (e.g., 'Marcar [item] como [pendiente/completada]').
