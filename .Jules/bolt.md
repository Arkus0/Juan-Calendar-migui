## 2024-05-23 - ListView Builder Optimization
**Learning:** `AgendaScreen` used `ListView(children: ...)` which eagerly builds all children. This is a common performance pitfall in Flutter lists, especially when filtering/grouping logic is embedded in the build method.
**Action:** Always check for `ListView(children: ...)` in list-heavy screens and prefer `ListView.builder`. Use a Sealed Class hierarchy (e.g., `AgendaItem` -> `Header`, `Task`) to handle mixed content types efficiently in a single builder.
