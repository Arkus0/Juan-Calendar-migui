## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-24 - Standardized Empty States
**Learning:** Inconsistent empty states (plain text) make the app feel unfinished and provide no guidance.
**Action:** Use the reusable `EmptyStateWidget` for all lists to provide context (Icon + Title + Message) and actionable steps (Button).
