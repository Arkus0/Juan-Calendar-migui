## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-02-05 - Icon-Only Button Accessibility
**Learning:** key actions (FABs, settings, add contacts) relied on icon-only buttons without tooltips, making them inaccessible to screen readers.
**Action:** Always add the `tooltip` property to `IconButton` and `FloatingActionButton` when they contain only an icon.
