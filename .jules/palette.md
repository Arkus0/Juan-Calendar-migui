## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-09 - Making list items containing checkboxes fully tappable
**Learning:** In a list of tasks with leading checkboxes, only the small checkbox icon is natively tappable. This makes it difficult for mobile users to check off tasks quickly, providing a poor touch target experience.
**Action:** Always make the entire structural item (e.g., `ListTile`) tappable by adding an `onTap` handler that toggles the checkbox's state. Make sure to pass `null` when the checkbox shouldn't be interactable. Furthermore, always ensure the checkbox has a `semanticLabel` that announces the item's identity and its resulting state dynamically.
