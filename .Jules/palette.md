## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Accessible Tappable List Items
**Learning:** Adding an `onTap` to a `ListTile` greatly improves the touch target for checkboxes. The embedded `Checkbox` should have a dynamic `semanticLabel` indicating both the action and its resulting state.
**Action:** When a checkbox is the primary action in a list item, make the whole row tappable. Also set a `semanticLabel` describing the future state correctly based on current state.
