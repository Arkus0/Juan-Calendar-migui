## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Visual Required Indicators
**Learning:** Forms lacked visual "required" indicators (*), relying only on validators.
**Action:** Use `InputDecoration.label` with `Text.rich` and `TextSpan` to add a red asterisk to required fields.
