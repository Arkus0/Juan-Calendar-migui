## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Icon-Only Button Accessibility
**Learning:** Multiple key actions (create, save, settings) used icon-only buttons without tooltips, making them inaccessible to screen readers and confusing for some users.
**Action:** Always add a `tooltip` property to `IconButton` and `FloatingActionButton` when they contain only an icon.
