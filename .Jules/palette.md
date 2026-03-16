## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-05-18 - Semantic Labels for Leading Checkboxes
**Learning:** Checkboxes in the `leading` position of a `ListTile` are not automatically grouped with the `title` text by all screen readers, leading to confusing generic announcements ("Checkbox, unchecked").
**Action:** Interactive elements like `Checkbox` in structural positions must include a descriptive `semanticLabel` that announces both the item's identity and the resulting state change (e.g., 'Marcar [item] como completada').
