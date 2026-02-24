## 2024-05-22 - [Optimizing Grouped Lists with Sealed Classes]
**Learning:** For lists that require grouping (like Agenda by Day/Week), avoiding inline filtering inside `build` is critical. Using a Sealed Class hierarchy (`HeaderItem`, `TaskItem`) allows flattening the structure, enabling `ListView.builder` for O(1) initial render, significantly outperforming `ListView(children: ...)` which builds all widgets eagerly.
**Action:** When implementing grouped lists, always prefer flattening the data model into a sealed class hierarchy and using `ListView.builder`.
