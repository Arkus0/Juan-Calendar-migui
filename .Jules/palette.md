## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Missing Tooltips on Icon-Only Buttons
**Learning:** Found a widespread pattern across the app where `IconButton` and `FloatingActionButton` elements lacked `tooltip` properties. This severely impacts accessibility (screen readers) and discoverability for icon-only actions.
**Action:** Always include a clear, descriptive `tooltip` for any icon-only button (`IconButton`, `FloatingActionButton`) across all screens and widgets.
## 2026-01-26 - Missing Tooltips on Icon-Only Buttons
**Learning:** Found a widespread pattern across the app where `IconButton` and `FloatingActionButton` elements lacked `tooltip` properties. This severely impacts accessibility (screen readers) and discoverability for icon-only actions.
**Action:** Always include a clear, descriptive `tooltip` for any icon-only button (`IconButton`, `FloatingActionButton`) across all screens and widgets.
