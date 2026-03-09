## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-03-09 - Required form field indicators
**Learning:** Visual indicators for required form fields are missing. The app has form validation (checking `v == null || v.isEmpty`) but no visual cue for users beforehand.
**Action:** Always add a visual required indicator (e.g. `*` in red) to the `InputDecoration.label` of `TextFormField` widgets that have a non-null validator for empty checks.
