## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2025-04-17 - Task Checkbox Touch Targets and Accessibility
**Learning:** Icon-only Checkboxes inside ListTiles have small touch targets on mobile and lack accessibility context for screen readers regarding the action.
**Action:** When a checkbox acts as the primary interactive element in a list item, make the entire item (e.g., `ListTile`) tappable by adding an `onTap` handler. Assigning a descriptive `semanticLabel` based on the future state (e.g. "Marcar 'tarea' como completada") significantly improves screen reader interaction.
