## 2024-05-24 - HiveService Recurring Instances Caching
**Learning:** In Flutter, synchronously generating complex recurring instances inside data retrieval methods (like `getAllEventos()`) can cause severe UI jank when called frequently (e.g., while rendering calendar views).
**Action:** Cache computationally expensive generated lists of models (wrapping them in `List.unmodifiable(...)` to prevent accidental mutation) and invalidate the cache upon data modification.
