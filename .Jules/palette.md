## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-06 - Tappable List Items and Dynamic Semantic Labels
**Learning:** Making entire list items tappable (e.g., using ListTile's onTap) instead of just the Checkbox significantly improves mobile touch targets. Additionally, checkboxes in structural positions need dynamic semantic labels that announce their future state to correctly associate actions for screen readers.
**Action:** Always add an onTap handler to the parent ListTile conditionally (e.g., `onToggle != null ? ... : null`) when it contains a primary Checkbox, and include a dynamic semanticLabel on the Checkbox.
