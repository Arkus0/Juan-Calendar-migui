## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-02-12 - Checkbox Semantics and Tappable Lists
**Learning:** Checkboxes placed in structural positions (like `leading` in a `ListTile`) lack descriptive semantic labels by default, and small touch targets are difficult for mobile users.
**Action:** Include descriptive `semanticLabel` that announces the item's identity and future state change. Make the entire `ListTile` tappable by adding an `onTap` handler to significantly improve touch targets.
