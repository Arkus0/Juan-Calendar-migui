## 2024-05-27 - ListView memory efficiency
**Learning:** Refactoring ListView to ListView.builder for rendering lists is useless if we eagerly pre-build all child widgets upfront into a list before returning them in the itemBuilder callback, as this eagerly instantiates all widgets immediately, completely defeating the lazy-loading memory and performance benefits of the builder.
**Action:** Instead, construct each widget lazily inside the callback itself by first preparing an intermediate list of flat raw data (e.g., String headers, Tarea objects).
