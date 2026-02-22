## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Reusable Required Field Indicator
**Learning:** Required form fields relied only on validators without visual indication, making forms less user-friendly.
**Action:** Use the `RequiredLabel` widget in `InputDecoration.label` to render a red asterisk next to the label text.
