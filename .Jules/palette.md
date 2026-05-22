## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Improved Task Row Accessibility and Usability
**Learning:** The task list used a `Checkbox` widget where only the tiny checkbox itself was tappable, making it difficult to toggle tasks on mobile. Furthermore, the `Checkbox` lacked a `semanticLabel`, rendering it opaque to screen readers (it would only read "checkbox", not what it applied to).
**Action:** When using a `Checkbox` inside a `ListTile`, assign the `onTap` property of the `ListTile` to toggle the state so the entire row is a touch target. Also, always provide a descriptive, dynamic `semanticLabel` to the `Checkbox` indicating both the item identity and the action it performs (e.g., 'Marcar "[tarea]" como completada').
