## 2024-05-19 - Missing Tooltips on Icon-Only Buttons
**Learning:** Many interactive icon-only elements (like FloatingActionButtons for primary actions and IconButtons in app bars) lack semantic labels, making them inaccessible to screen readers and less intuitive for desktop/web users.
**Action:** Always ensure that `IconButton` and `FloatingActionButton` widgets include a descriptive `tooltip` property to provide context and improve accessibility.
