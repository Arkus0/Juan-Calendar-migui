## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2024-05-20 - Icon-Only Button Accessibility in Flutter
**Learning:** Icon-only interactive elements in Flutter (like `IconButton` and `FloatingActionButton`) lack intrinsic semantic meaning for screen readers. While visual users rely on the icon's appearance, users depending on assistive technologies need explicit text labels.
**Action:** Always include a `tooltip` attribute on `IconButton` and `FloatingActionButton` widgets. This acts as both a visual hover/long-press hint and a semantic label for accessibility tools.
