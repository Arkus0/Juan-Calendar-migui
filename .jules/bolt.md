
## 2024-05-28 - Cache Hive Generated Lists
**Learning:** Caching generated lists in HiveService prevents O(n) regeneration of recurring events on every UI rebuild, but using `List.unmodifiable()` on the cached items causes runtime mutability crashes in the UI layers.
**Action:** Always cache as a normal list and return a copy via `.toList()` to prevent consumers from mutating the internal cache state while preserving performance.
