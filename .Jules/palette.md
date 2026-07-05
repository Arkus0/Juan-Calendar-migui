## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Accessible touch targets and tooltips
**Learning:** Users struggle with small touch targets for frequent actions (like checkboxes for tasks) and icon-only buttons lacked context for screen readers.
**Action:** Expand interactive touch areas by adding `onTap` handlers to wrapper containers (e.g., `ListTile`) rather than relying solely on small child controls like `Checkbox`. Always include descriptive `tooltip` attributes for all icon-only buttons (FABs, IconButtons) to ensure a11y.
