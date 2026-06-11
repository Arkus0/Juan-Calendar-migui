## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-27 - Checkbox Interactive Touch Area and Accessibility
**Learning:** Placing a `Checkbox` widget in a `ListTile` forces users to precisely tap the tiny checkbox by default. Furthermore, adding `semanticLabel` is crucial for accessibility to accurately describe state changes.
**Action:** Always map the `ListTile`'s `onTap` to the same toggle action as the `Checkbox`, significantly expanding the interactive touch area. Additionally, always provide dynamic `semanticLabel`s to `Checkbox`es (e.g., "Mark as completed" or "Mark as pending") for screen readers.
