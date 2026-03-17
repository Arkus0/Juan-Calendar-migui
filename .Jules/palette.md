## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-01-28 - Checkbox Accessibility in Lists
**Learning:** Icon-only interactive elements or unlabelled checkboxes in structural positions (like `ListTile.leading`) lack context for screen readers when they only toggle state without visible labels alongside them.
**Action:** Always add a descriptive `semanticLabel` to `Checkbox` widgets indicating both the item it affects and the result of toggling it (e.g., "Marcar [item] como completada/pendiente").
