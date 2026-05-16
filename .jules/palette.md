## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-16 - Expanded Touch Targets and Dynamic Semantic Labels for Toggles
**Learning:** Users struggle with small touch targets like bare Checkboxes, and screen reader users need dynamic context on what a toggle will do.
**Action:** Always make the parent `ListTile` tappable to toggle the child Checkbox, and use dynamic `semanticLabel`s that include the item's identity and the future resulting state.
