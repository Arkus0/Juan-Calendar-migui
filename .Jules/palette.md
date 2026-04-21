## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - FloatingActionButton Tooltips
**Learning:** `FloatingActionButton` components used as primary actions on main screens lacked `tooltip` attributes, failing to provide hover text and making them less accessible for screen readers.
**Action:** Always include a descriptive `tooltip` attribute on `FloatingActionButton` and other icon-only interactive elements to ensure accessibility and usability.
