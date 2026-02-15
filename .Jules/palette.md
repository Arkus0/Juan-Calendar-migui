## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-24 - Accessibility Testing Pattern
**Learning:** Testing for accessibility features like semantic labels on decorative icons requires careful inspection. `find.bySemanticsLabel` might fail if the widget tree structure is complex (e.g., Icon wraps Semantics). Using `find.byWidgetPredicate` to inspect the widget properties directly is a reliable alternative.
**Action:** Use `find.byWidgetPredicate((w) => w is Icon && w.semanticLabel == 'Label')` for robust accessibility tests on icons.
