## 2024-05-17 - Hive Generated Instances Caching
**Learning:** Calling `generateRecurringInstances()` sequentially inside `getAllEventos()` and `getAllTareas()` for every read operation causes massive main thread lag when there are many recurring items, as these methods are called frequently by the UI and notifications service.
**Action:** Always cache the resulting list of generated instances (using `List.unmodifiable` to prevent mutation) and explicitly invalidate the cache (`_cachedEventos = null`) only on write operations (save, delete, clear).
