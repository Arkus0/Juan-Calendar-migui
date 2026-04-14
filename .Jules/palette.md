## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2024-04-14 - Accessible Icon Buttons
**Learning:** Icon-only buttons (`IconButton` without text labels) in Flutter apps are inaccessible to screen readers unless they have a `tooltip` or `semanticsLabel` explicitly defined.
**Action:** Always provide a `tooltip` attribute for `IconButton` and `FloatingActionButton` to ensure proper accessibility labels are announced to screen readers.
