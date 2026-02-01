## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Standardized Empty States
**Learning:** Users encounter empty lists often. Plain text feels broken.
**Action:** Use the `EmptyState` widget (icon + message) for all zero-data states to maintain visual polish.
