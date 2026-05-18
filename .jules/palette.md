## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Tappable List Items and Dynamic Semantic Labels
**Learning:** Users expect the entire row (ListTile) to be tappable when it contains a primary toggle action (like a Checkbox), rather than having to precisely tap the small Checkbox itself. Furthermore, screen readers need semantic labels on toggles that describe the *future* resulting state (e.g., 'Mark as pending' if currently checked) rather than just the current state.
**Action:** When implementing list items with toggles, make the `ListTile` tappable by delegating its `onTap` to the toggle's callback. Conditionally assign `null` to `onTap` if the callback is null to correctly disable the item. Provide a dynamic `semanticLabel` on the `Checkbox` describing the action it will perform.
