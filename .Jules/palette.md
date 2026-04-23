## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - ListTile Checkbox Touch Targets and Semantics
**Learning:** Checkboxes in ListTiles have small touch targets and generic semantics.
**Action:** Always add an onTap handler to the ListTile to expand the touch target, and a semanticLabel to the Checkbox that announces the *future* resulting state change.
