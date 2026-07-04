## 2024-05-24 - [Avoid eager Widget instantiation in Flutter ListViews]
**Learning:** When refactoring a `ListView` to `ListView.builder` for performance, do not pre-build all child widgets upfront into a list before returning them in the `itemBuilder` callback. This eagerly instantiates all widgets immediately, completely defeating the lazy-loading memory and performance benefits of the builder.
**Action:** Construct each widget lazily exclusively inside the `itemBuilder` callback itself. For heterogeneous lists, compute a flattened intermediate list of plain data elements first.
