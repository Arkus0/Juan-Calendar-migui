## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2024-05-28 - Tappable ListTiles for Checkboxes
**Learning:** List items with leading checkboxes have small touch targets if only the checkbox is interactive, frustrating mobile users. Additionally, screen readers need explicit context of the *future* state change.
**Action:** Always add an `onTap` handler to the parent `ListTile` (disabling it if the callback is null) to expand the touch area. Add a dynamic `semanticLabel` to structural Checkboxes describing the action and resulting state.
