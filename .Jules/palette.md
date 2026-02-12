## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-27 - Icon-Only Button Accessibility
**Learning:** Icon-only buttons (FABs, AppBars) often lack `tooltip` properties, making them inaccessible to screen readers.
**Action:** Always verify `tooltip` property on `FloatingActionButton` and `IconButton` widgets to ensure accessibility.
