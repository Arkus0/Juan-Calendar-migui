## 2024-05-27 - Cache recurrent instances in HiveService
**Learning:** In Flutter, `getAllEventos` and `getAllTareas` repeatedly generated recurring instances, causing significant overhead on every UI read. Returning a cached list using `List.unmodifiable()` or returning mutable lists directly caused runtime immutability issues.
**Action:** Cache the recurring instances as a list and return `.toList()` to create copies on each request, ensuring consumers do not accidentally mutate the cache.
