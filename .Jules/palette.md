## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-02-13 - Accessibility: Tooltips on Icon-Only Buttons
**Learning:** Several floating action buttons and app bar icons were missing `tooltip` properties, making them inaccessible to screen readers and providing no context for hover interactions.
**Action:** Always add a descriptive `tooltip` to `IconButton` and `FloatingActionButton` widgets.
