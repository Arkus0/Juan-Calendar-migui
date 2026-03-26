## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Tooltips on Icon-Only Buttons
**Learning:** Found multiple instances across the app (`FloatingActionButton` and `IconButton` widgets) missing descriptive semantic labels, violating accessibility best practices.
**Action:** Always include a `tooltip` attribute (in Spanish for this app) on icon-only interactive elements like `IconButton` and `FloatingActionButton` to ensure screen reader compatibility and usability.
