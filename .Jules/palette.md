## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Missing Tooltips on IconButtons
**Learning:** Many icon-only buttons (like settings, save, clear, add) across the app lack tooltips, which are critical for screen reader users to understand the button's purpose since there's no visible text label.
**Action:** Always include a descriptive `tooltip` (in Spanish) for any `IconButton` to ensure full accessibility for screen readers and improve UX on desktop/web via hover.
