## 2024-05-13 - Cache Hive Objects
**Learning:** Calling `generateRecurringInstances` on multiple Hive objects recursively is very slow when we call it frequently, like `eventsByDay` that loops `getAllEventos()`.
**Action:** Always cache the list of generated items from Hive and clear cache upon save or delete, returning an unmodifiable list.
