## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Missing Tooltips on Icon-Only Elements
**Learning:** Icon-only interactive elements like `FloatingActionButton` and `IconButton` lacked `tooltip` attributes, causing screen readers to fall back to generic or empty labels, degrading accessibility and user guidance.
**Action:** Always provide a descriptive `tooltip` property for icon-only buttons to ensure they have an accessible semantic label.
