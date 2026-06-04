## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2024-05-24 - Expanded Touch Targets and Dynamic Semantic Labels for Checkboxes
**Learning:** Placing a small `Checkbox` inside a `ListTile` restricts the interactive area and lacks context for screen readers. A checkbox alone doesn't announce what task it's for or what the *future* state will be.
**Action:** Always add an `onTap` handler to the parent `ListTile` to expand the hit target, and use dynamic `semanticLabel`s on the `Checkbox` that describe the item's identity and the resulting state change.
