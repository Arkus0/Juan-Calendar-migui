## 2024-05-24 - Cache recurring instances to prevent CPU overhead
**Learning:** In `HiveService`, generating recurring instances for events and tasks from Hive on every single query (e.g. `getEventosForDate`, `getTareasForMonth`) causes unnecessary computation and CPU overhead, especially as the number of events/tasks grows.
**Action:** Cache the fully expanded lists of `Evento` and `Tarea` in memory (`List.unmodifiable(...)`) and invalidate the caches when saving, deleting, or clearing the respective Hive boxes.
