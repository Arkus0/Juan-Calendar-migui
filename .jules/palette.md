## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-04-27 - Tappable List Items and Dynamic Semantic Labels
**Learning:** Icon-only interactive elements in structural positions (like Checkboxes as leading widgets) lack context for screen readers and have small touch targets on mobile.
**Action:** When a checkbox is the primary action in a list item, make the entire `ListTile` tappable via `onTap`. Add a `semanticLabel` to the Checkbox that dynamically describes the *future* state change (e.g., `Marcar '[Item]' como completada`).
