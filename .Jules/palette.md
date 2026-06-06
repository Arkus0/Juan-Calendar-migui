## 2026-01-26 - Improved Task Checkbox Accessibility
**Learning:** `Checkbox` elements inside list tiles can have a small tap target and lack clear screen reader feedback when toggled independently.
**Action:** Expand the tap target by moving the toggle action to the `ListTile`'s `onTap` and add a dynamic `semanticLabel` to the `Checkbox` describing the future resulting state (e.g., "Marcar como pendiente" vs "Marcar como completada").

## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
