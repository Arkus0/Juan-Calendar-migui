
## 2025-06-08 - Caching Generated Instances Safely
**Learning:** When caching generated lists (e.g., in `HiveService`), never return a direct reference to the cached mutable list. Always cache as a normal list and return a copy via `.toList()` to prevent consumers from mutating the internal cache state. Avoid `List.unmodifiable()` as it has caused runtime immutability crashes in the past.
**Action:** Cache the data but use `.toList()` when returning the data, and make sure to invalidate the cache when data is modified.
