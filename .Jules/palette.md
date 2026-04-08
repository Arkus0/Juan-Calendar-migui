## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Task Card Touch Targets and Accessibility
**Learning:** List items with primary interactive elements (like Checkboxes) need full row tap targets for mobile usability, and the interactive element needs dynamic semantic labels for screen readers.
**Action:** Ensure `ListTile`s containing checkboxes have an `onTap` handler forwarding to the toggle action, and add dynamic `semanticLabel`s to structural `Checkbox`es that describe both identity and resulting state.
