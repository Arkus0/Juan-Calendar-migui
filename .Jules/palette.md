## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-01-26 - Increased Touch Targets for Checkbox Lists
**Learning:** List items with structural interactive elements (like leading checkboxes) can be hard to tap on mobile if only the checkbox itself is interactive. Furthermore, screen readers need clear descriptions of what toggling the element does.
**Action:** Always make the entire `ListTile` tappable by attaching the toggle action to `onTap` if the item is enabled, and provide a dynamic `semanticLabel` to the inner `Checkbox` describing the future resulting state change.
