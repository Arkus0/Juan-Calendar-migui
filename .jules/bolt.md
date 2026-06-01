## 2026-06-01 - Cache recurrent instances in HiveService
**Learning:** `HiveService.getAllEventos()` and `getAllTareas()` loop over every database record to call `generateRecurringInstances()` repeatedly, which becomes a major bottleneck for UI rebuilds on large datasets.
**Action:** When caching generated lists in `HiveService`, cache them into variables (`_cachedEventos`, `_cachedTareas`) that get invalidated on mutation (`save`, `delete`, `clearAll`). Always return a copy via `.toList()` on the cached list to prevent consumers from accidentally mutating internal cache state.
