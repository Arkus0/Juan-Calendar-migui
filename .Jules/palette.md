## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Missing Semantic Labels on Icon Buttons
**Learning:** Several interactive elements (like `FloatingActionButton` and `IconButton`) lacked `tooltip` attributes, making them inaccessible to screen readers and potentially confusing to visually impaired users.
**Action:** Always ensure that icon-only buttons (`IconButton`, `FloatingActionButton`) specify a `tooltip` attribute to provide clear semantic labels and improve accessibility.
