## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Visual Required Indicators
**Learning:** Forms relied solely on validation errors to indicate required fields, causing user frustration.
**Action:** Use `InputDecoration.label` with `Text.rich` to append a red asterisk (*) to required field labels, clearly indicating mandatory fields upfront.
