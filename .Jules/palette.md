## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Contact List Interaction
**Learning:** The contact list was read-only, frustrating users who expected to edit or delete contacts by tapping them.
**Action:** Implemented `onTap` for contact cards to navigate to an edit screen and added a delete button in the edit form. Confirmed that users expect standard list item interactions (tap to view/edit).
