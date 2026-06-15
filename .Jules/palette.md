## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2025-06-15 - Expand touch area on Checkbox List items
**Learning:** Having a tiny Checkbox as the only interactive element in a ListTile forces users into precise taps, degrading UX.
**Action:** Always map the parent ListTile's `onTap` event to toggle the Checkbox state to expand the touch target, and add proper `semanticLabel`s to the Checkbox.
