## 2024-06-26 - Prevent Eager Evaluation in Lazy Lists
**Learning:** Refactoring a Flutter `ListView` to `ListView.builder` for performance requires lazy widget instantiation. Generating a list of pre-built widgets and returning them in `itemBuilder` defeats the purpose by loading all elements eagerly.
**Action:** When implementing heterogeneous lazily-loaded lists, compute a flattened list of plain intermediate data (e.g., strings, models) first. Only instantiate the actual widgets exclusively inside the `itemBuilder` callback.
