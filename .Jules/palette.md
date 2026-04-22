## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-04-22 - Semantic Labels for Icon-only Elements
**Learning:** Icon-only interactive elements like FloatingActionButton must specify a tooltip attribute to provide semantic labels for screen readers and improve accessibility and user guidance.
**Action:** Always add descriptive tooltips to FABs, IconButtons, and other elements lacking text labels.
