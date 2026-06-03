## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Increased Tap Target & Dynamic Checkbox Labels
**Learning:** Users with motor impairments or general mobile users often struggle to hit small interactive targets like checkboxes. Additionally, static labels for interactive toggles can be confusing for screen readers.
**Action:** Added an `onTap` handler to the entire `ListTile` wrapper to dramatically increase the hit area for checking/unchecking tasks. Also, dynamically assigned `semanticLabel` to the `Checkbox` based on its current state (e.g., 'Marcar "Test task" como completada' vs 'pendiente') to clearly announce the future resulting action.
