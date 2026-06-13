## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-06-13 - Dynamic Semantic Labels and Expanded Hit Targets
**Learning:** Checkbox widgets often lack sufficient semantic context for screen readers when their text label isn't tightly bound, and their small touch targets impede accessibility.
**Action:** Add dynamically generated `semanticLabel` properties to `Checkbox` widgets indicating the *future* state change, and expand the touch area by adding `onTap` handlers to their wrapping `ListTile`.
