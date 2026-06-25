## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-06-25 - Icon Button Tooltips
**Learning:** Icon-only buttons (like `IconButton` and `FloatingActionButton`) in Flutter lack semantic meaning for screen readers and can be confusing without context.
**Action:** Always provide a descriptive `tooltip` property to icon-only buttons to ensure they are accessible and intuitive for all users.
