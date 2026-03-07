## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-03-07 - Accessibility tooltips for FloatingActionButtons
**Learning:** FloatingActionButtons that only contain icons can be inaccessible to screen reader users because they lack text describing their function.
**Action:** Always include a `tooltip` parameter for `FloatingActionButton` widgets.
