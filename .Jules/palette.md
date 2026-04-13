## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-04-13 - Full-Item Touch Targets and Predictive Semantics
**Learning:** Checkboxes acting as primary interactions in list items can be difficult to tap on mobile devices and lack context for screen readers when interacted with.
**Action:** Add an `onTap` handler to the `ListTile` to increase the touch target and provide a predictive `semanticLabel` on the `Checkbox` describing the future state change (e.g., 'Marcar como completada').
