## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-05-29 - Dynamic Semantic Labels for Toggles
**Learning:** Screen readers need context about what state an interaction will result in, not just its current state. For checkboxes, the semantic label should describe the future state change (e.g., "Mark as completed" vs "pending").
**Action:** Always add dynamic `semanticLabel` properties to `Checkbox` or similar toggles reflecting the specific item being interacted with and its intended outcome.
