## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Icon-Only Button Accessibility
**Learning:** Icon-only buttons (like Settings or Save) are inaccessible to screen readers without a text label.
**Action:** Always add `tooltip` property to `IconButton` to provide a description for accessibility tools.
