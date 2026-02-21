## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-24 - Accessibility Micro-Improvements
**Learning:** Adding `tooltip` to FloatingActionButtons and `semanticLabel` to decorative-but-meaningful icons (like recurrence indicators) significantly improves screen reader experience without visual changes.
**Action:** Always audit icon-only buttons for tooltips and status icons for semantic labels.
