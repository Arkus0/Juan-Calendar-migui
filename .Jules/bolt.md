## 2024-05-24 - Hive Recurrence Generation Bottleneck
**Learning:** `getAllEventos` and `getAllTareas` were regenerating all recurring instances (O(N*M)) on every call, causing massive jank (300ms/call).
**Action:** Implemented in-memory caching for recurring instances in `HiveService`, invalidating on write. Reduced to ~12ms/call. Always check for expensive synchronous computations in frequently called getters.
