## 2024-06-04 - [Cache Mutable List Bug]
**Learning:** Returning `List.unmodifiable()` from a cache causes runtime mutability crashes when the calling code expects a mutable list to update it further.
**Action:** When caching lists, always store a normal list and return a copy via `.toList()` to protect the cache from external modification without causing immutability crashes.
