## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-13 - Tappable List Items for Checkboxes
**Learning:** Users naturally attempt to tap the entire list item, not just the small checkbox target, leading to perceived unresponsiveness if `onTap` is missing. We also need descriptive semantic labels on interactive items that describe the action that *will* happen.
**Action:** Always assign `onTap` to `ListTile` when it contains a toggle control (like `Checkbox`) and ensure the action is explicitly described using `semanticLabel` on the toggle itself.
