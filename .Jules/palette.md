## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2024-05-18 - Visual Required Indicators in Forms
**Learning:** Users often submit forms without realizing which fields are required, leading to validation errors and frustration. A red asterisk is a universally recognized pattern for mandatory fields.
**Action:** Always implement visual required indicators in forms using `InputDecoration.label` with `Text.rich` and a `TextSpan` containing a red asterisk for required fields.
