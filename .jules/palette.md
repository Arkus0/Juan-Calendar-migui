## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Checkbox Accessibility & Tap Targets
**Learning:** Small Checkbox elements are hard to tap. Toggling a state without dynamic semantic labels causes poor screen reader UX.
**Action:** Always make the parent ListTile tappable and use a dynamic semanticLabel on the Checkbox to describe the item's identity and future resulting state change.
