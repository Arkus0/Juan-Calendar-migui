## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-20 - Accessible Tappable ListTiles
**Learning:** Checkboxes in list items are hard to tap. Making the entire `ListTile` tappable drastically improves usability. Also, `semanticLabel` on `Checkbox` provides crucial context for screen readers dynamically based on state.
**Action:** Apply `onTap` to `ListTile` targeting the toggle action, and add a state-dependent `semanticLabel` on interactive widgets.
