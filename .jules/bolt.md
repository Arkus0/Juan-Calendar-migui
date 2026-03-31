## 2024-03-31 - [HiveService Caching Bottleneck]
**Learning:** `getAllEventos` and `getAllTareas` repeatedly parse boxes and generate recurring instances O(N*M), causing major slowdowns on frequent accesses from providers. This was missing an in-memory cache to prevent redundant recalculations.
**Action:** Implemented caching mechanism in `HiveService` with `_cachedEventos` and `_cachedTareas`, invalidating on `put`, `delete`, and `clear`.
