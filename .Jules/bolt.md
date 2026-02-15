## 2026-02-15 - Hive Recurrence Bottleneck
**Learning:** `HiveService.getAllEventos()` and `getAllTareas()` were recalculating recurring instances (~365 per year per item) on every read, leading to significant delays (500ms+ for 100 items).
**Action:** When working with calculated properties in `Hive` or similar storage layers, always cache the expanded results in memory and invalidate on write.
