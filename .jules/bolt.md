## 2024-06-14 - Cache Computed Box Values

**Learning:** When retrieving entries from Hive, computationally expensive post-processing operations (like generating recurring events or tasks) can be a significant bottleneck if run on every read request. Since Hive Box returns iterables, we were calling `generateRecurringInstances` for every item in the box on every UI refresh.

**Action:** Add list-level caching (`_cachedEventos`, `_cachedTareas`) that stores the post-processed lists and invalidates these caches in operations that write or delete from the Hive box (`saveEvento`, `deleteEvento`, etc.). Ensure the cached objects are returned as copies `.toList()` so they aren't inadvertently mutated.
