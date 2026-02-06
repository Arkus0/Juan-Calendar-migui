## 2024-05-22 - .flutter-plugins-dependencies pitfalls
**Learning:** `flutter test` modifies `.flutter-plugins-dependencies` with absolute paths specific to the environment. This file is often in `.gitignore` but sometimes checked in by mistake.
**Action:** Always check if this file is modified before submitting and restore/revert it if necessary.

## 2024-05-22 - ListView.builder with Sealed Classes
**Learning:** Using a sealed class hierarchy (Header, Item, Empty) flattened into a list is a clean pattern for `ListView.builder`.
**Action:** Apply this pattern for any mixed-content list to avoid eager building of widgets.
