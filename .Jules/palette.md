## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Icon-Only Button Accessibility
**Learning:** Multiple icon-only buttons (FABs, AppBar actions) lacked tooltips, making them inaccessible to screen readers and unclear for some users.
**Action:** Always add `tooltip` property to `FloatingActionButton` and `IconButton` when they don't have a visible label.
