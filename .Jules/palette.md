## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Required Field Indicators
**Learning:** `InputDecoration.labelText` does not support rich styling like asterisks for required fields.
**Action:** Use `InputDecoration.label` with `Text.rich` to combine the label text and a red asterisk `*` for clear required field indication.
