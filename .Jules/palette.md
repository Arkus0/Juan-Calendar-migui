## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-02-12 - Expand Checkbox touch area in ListTile & Dynamic Semantic Labels
**Learning:** Users shouldn't be forced to tap the tiny hit box of a Checkbox inside a ListTile. A Checkbox should ideally inherit state changes from tapping the parent ListTile. Additionally, Checkboxes need dynamic `semanticLabel` properties indicating the *future* state upon interaction for screen readers (e.g. "Mark as pending" vs "Mark as completed").
**Action:** Always add an `onTap` to the parent `ListTile` when it contains a checkbox, and dynamically update the `semanticLabel` based on current value.
