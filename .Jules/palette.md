## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Improved Task List Accessibility and Touch Targets
**Learning:** List items with primary interactive elements (like Checkboxes) often have tiny touch targets and lack semantic explanations for screen readers about the outcome of the action.
**Action:** When using Checkboxes in list items, always make the entire ListTile tappable via `onTap` (if the action is enabled) and add a descriptive `semanticLabel` to the Checkbox that describes the future state.
