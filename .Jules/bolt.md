## 2024-06-16 - HiveService caching
**Learning:** In Flutter apps using Hive, dynamically generating recurring events/tasks on every read (`getAllEventos()` or `getAllTareas()`) becomes an O(N*M) performance bottleneck, especially when triggered repeatedly by Riverpod state updates.
**Action:** Implement an in-memory cache for the computed list of events/tasks, and invalidate it whenever the underlying Hive box is modified (save/delete). Always return a copy using `.toList()` to prevent callers from mutating the cache directly.
