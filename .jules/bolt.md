## 2024-05-24 - Hive put vs putAll
**Learning:** Using multiple sequential `put` calls inside a loop in `HiveService` causes significant database I/O overhead.
**Action:** Replace loops of `put` calls with a single `putAll` call whenever bulk inserting objects into Hive.
## 2024-05-24 - Cache recurring instances with List.unmodifiable
**Learning:** Generating recurring instances on every read operation (like `getAllEventos` or `getAllTareas`) causes significant CPU overhead during calendar operations.
**Action:** Cache the resulting generated lists in `HiveService` but wrap them in `List.unmodifiable(...)` to prevent downstream UI components from accidentally mutating the shared cached state.
