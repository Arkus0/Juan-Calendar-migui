## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Task Card Touch Targets and Semantics
**Learning:** `Checkbox` widgets placed as structural elements in `ListTile` items had small touch targets and lacked descriptive semantic labels, making them difficult to use for mobile and screen reader users.
**Action:** Add an `onTap` handler to the parent `ListTile` to expand the touch area and include a dynamic, descriptive `semanticLabel` on the `Checkbox` that announces both the item's identity and its future state change.
