
## 2024-05-24 - Hive Instance Generation Caching
**Learning:** While raw Hive queries are fast, generating recurring instances (via `generateRecurringInstances()`) on every `getAllEventos` or `getAllTareas` call is computationally heavy and causes severe CPU overhead during UI rebuilds.
**Action:** Always cache the computed outcome of computationally heavy post-processing (like generating recurring instances) as a normal list and return a copy via `.toList()`. Ensure to explicitly invalidate these caches on any underlying database mutation (save/delete).
