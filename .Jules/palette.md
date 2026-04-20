## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Accessible and Tappable List Items
**Learning:** Checkboxes placed as the primary interactive element in a list item should have descriptive semantic labels, and the entire list item should be tappable to improve touch targets for mobile users.
**Action:** When using `Checkbox` inside a `ListTile`, make the `ListTile` tappable by conditionally adding an `onTap` handler that toggles the checkbox, and always add a `semanticLabel` to the `Checkbox`.
