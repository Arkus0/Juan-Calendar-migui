## 2024-06-27 - [Hive caching optimization]
**Learning:** Generating recurring instances in HiveService queries (`getAllEventos`, `getAllTareas`) is computationally heavy on every read. However, direct `.values.toList()` queries for non-computed data (like `getAllContactos()`) have negligible overhead and do not need caching.
**Action:** Cache the results of expensive computations like generating recurring instances in memory as normal Lists, and return copies via `.toList()` to prevent consumer mutation, while being careful to invalidate the cache only when underlying Hive data changes.
