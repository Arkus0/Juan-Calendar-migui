## 2026-04-01 - [Task Tap Targets and Semantics]
**Learning:** Adding `onTap` to the parent `ListTile` of a `Checkbox` significantly improves tap usability for mobile touch targets, and dynamic `semanticLabel` on structural checkboxes (like tasks) is essential for screen reader contexts to describe the action (e.g., 'Marcar como completada/pendiente').
**Action:** When a checkbox acts as the primary interactive element in a list item, make the entire item tappable, and always configure its `semanticLabel` dynamically.
