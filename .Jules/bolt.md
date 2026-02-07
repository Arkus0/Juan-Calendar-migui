## 2024-05-23 - ListView Performance & Logic Separation
**Learning:** `ListView(children: ...)` builds all children immediately, which is O(N) and causes jank for large lists. Logic inside `build` methods runs on every frame/rebuild.
**Action:** Always use `ListView.builder` for dynamic lists. Extract filtering/grouping logic to a pure Dart class (e.g., `AgendaLogic`) to enable unit testing and keep the `build` method clean. Use sealed classes (e.g., `AgendaItem` -> `Header`, `Task`) to handle heterogeneous list items efficiently in `itemBuilder`.
