## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-06-10 - Expanding Touch Targets and Dynamic Semantic Labels
**Learning:** In Flutter, forcing users to interact with small checkboxes reduces usability. Also, static semantic labels on toggle controls don't clearly convey the outcome of an interaction.
**Action:** Always place `Checkbox` inside a `ListTile` and move the `onTap` handler to the `ListTile` to dramatically increase the touch target. Use dynamic `semanticLabel`s that describe the *future* state (e.g., 'Mark as completed') rather than the current state to provide clear context for screen reader users.
