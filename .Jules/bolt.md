## 2024-05-24 - HiveService Caching Optimization
**Learning:** `HiveService.getAllEventos` was re-generating all recurring instances (O(N*M)) on every call, causing significant main thread blockage (~238ms for 50 recurring events).
**Action:** Implemented caching for the generated lists. Invalidation is simple (on any write). Performance improved by ~6x (from ~238ms to ~38ms per call).
