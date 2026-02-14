## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Visual Required Field Indicators
**Learning:** `TextFormField` validation logic is invisible until submission. `labelText` only supports strings, making it hard to style the "required" asterisk.
**Action:** Use `InputDecoration.label` with `Text.rich` to combine the label text and a red asterisk for required fields.
