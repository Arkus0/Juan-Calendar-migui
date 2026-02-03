## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Standardized Empty States
**Learning:** Inconsistent or missing empty states in lists (plain text vs. nothing) make the app feel unfinished and fail to guide the user.
**Action:** Use a reusable `EmptyStateWidget` with an icon, title, and call-to-action message for all list views.
