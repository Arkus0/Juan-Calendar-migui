## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Checkbox Accessibility in ListTiles
**Learning:** Checkboxes used as structural elements (like in a `ListTile`'s `leading` property) lack sufficient context for screen readers if they don't have a semantic label, leaving users unaware of what item they are toggling.
**Action:** Always add a descriptive `semanticLabel` to standalone interactive elements like `Checkbox` that announces both the item's identity and the resulting state change (e.g., 'Marcar [item] como completada').
