## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Visual Required Indicators in Forms
**Learning:** The app form fields lacked visual indicators (like asterisks) to denote that certain fields were mandatory for successful submission. Users could be frustrated if submitting empty fields is met with an error they didn't anticipate.
**Action:** When creating forms, use `InputDecoration.label` combined with `Text.rich` and a red `TextSpan` asterisk `*` to explicitly show users which fields are required.
