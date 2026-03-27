
## 2024-05-24 - Cache Hive Service Getters to Prevent O(N*M)
**Learning:** Returning all items while synchronously generating dynamic recurrent instances creates severe CPU blocking on every read in Flutter applications depending on `HiveService`.
**Action:** Always implement a memoization/caching pattern (`List<T>? _cache` returning `List.of(_cache!)`) for data sources that involve dynamic instance generation on reads. Clear caches before every mutating operation to prevent stale state.

## 2024-05-24 - Cache Hive Service Getters to Prevent O(N*M)
**Learning:** Returning all items while synchronously generating dynamic recurrent instances creates severe CPU blocking on every read in Flutter applications depending on `HiveService`.
**Action:** Always implement a memoization/caching pattern (`List<T>? _cache` returning `List.of(_cache!)`) for data sources that involve dynamic instance generation on reads. Clear caches before every mutating operation to prevent stale state.
