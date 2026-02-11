## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-23 - Required Field Indicators
**Learning:** `InputDecoration.labelText` cannot handle rich text (e.g., colored asterisks). Use `InputDecoration.label` with `Text.rich` instead.
**Action:** When creating forms, use `Text.rich(TextSpan(...))` for labels to add red asterisks to required fields.
