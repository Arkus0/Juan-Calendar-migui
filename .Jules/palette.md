## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-04-26 - Checkbox Tap Target
**Learning:** Making the parent `ListTile` tappable for checkbox interactions significantly improves the tap target size on mobile and desktop, resulting in much smoother list interactions compared to targeting just the checkbox.
**Action:** When a checkbox is the primary action in a list item, apply the toggle callback to the `ListTile.onTap` (with null checking) and ensure the checkbox has a robust dynamic `semanticLabel`.
