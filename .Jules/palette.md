## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Unified Empty States
**Learning:** The app used inconsistent and basic text-only empty states (e.g., "No tasks"), which failed to guide the user or provide a polished experience.
**Action:** Use the reusable `EmptyStateWidget` for all empty lists, providing a clear icon, title, and actionable message to improve user orientation and visual consistency.
