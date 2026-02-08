## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-06-03 - Icon-Only Button Accessibility
**Learning:** Icon-only buttons (FABs, AppBars) often lack context for screen readers and mouse hover.
**Action:** Consistently add `tooltip` properties to all `FloatingActionButton` and `IconButton` widgets to provide description and improve accessibility.
