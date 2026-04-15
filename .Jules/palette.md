## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-04-15 - Icon-only Tooltips
**Learning:** Icon-only interactive elements like FloatingActionButtons and IconButtons need explicit tooltips to be accessible and provide a clear label for screen readers.
**Action:** Always provide a `tooltip` parameter for `IconButton` and `FloatingActionButton` widgets.
