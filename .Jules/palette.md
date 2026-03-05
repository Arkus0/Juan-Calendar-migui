## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-03-05 - [A11y] Semantic Labels and Tooltips
**Learning:** Visual status icons and icon-only buttons are often inaccessible to screen readers without explicit labels.
**Action:** Always include semanticLabel for informational icons and tooltip for icon-only buttons to ensure screen reader compatibility.
