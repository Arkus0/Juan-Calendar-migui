## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-02-03 - Expand Touch Targets and Dynamic Semantic Labels
**Learning:** Checkboxes in lists often have touch targets that are too small and lack context for screen readers regarding the *result* of the interaction.
**Action:** Always add an `onTap` handler to the parent container (e.g., `ListTile`) to increase the interactive area, and apply a dynamic `semanticLabel` that describes the future state (e.g., 'Marcar como completada' vs 'pendiente').
