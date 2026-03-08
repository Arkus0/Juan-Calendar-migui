## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Form Required Indicators & Icon Tooltips
**Learning:** App form inputs lacked visual indicators for required fields, reducing clarity, and some icon-only buttons lacked semantic labels, decreasing accessibility.
**Action:** Always add a visual required indicator (e.g., a red asterisk `*` using `Text.rich`) to mandatory form fields. Furthermore, always ensure `IconButton` and other icon-only interactive elements specify a `tooltip` attribute for screen readers and user guidance.
