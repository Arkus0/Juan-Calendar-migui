## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Icon-Only Button Accessibility
**Learning:** Icon-only buttons (like FloatingActionButton and AppBar actions) often miss `tooltip` properties, making them inaccessible to screen readers.
**Action:** Always verify `tooltip` presence on `FloatingActionButton` and `IconButton` using `find.byTooltip` in widget tests.
