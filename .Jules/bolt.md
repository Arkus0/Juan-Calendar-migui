
## 2024-05-29 - Cache Hive queries containing computational recurrent data
**Learning:** Hive queries using `.values.toList()` are fast because data is in-memory. But generating recurrent items dynamically on every fetch causes an O(N*M) penalty whenever data needs to refresh (which happens for every Riverpod update).
**Action:** When a Hive fetch dynamically generates derived recurrent data, cache the final list. Since the items are fetched on every provider refresh, caching saves significant redundant processing while `_invalidateCache` explicitly keeps cache in sync with Hive mutations. We return `.toList()` of the cached list to prevent the cache from mutating inside Riverpod providers.
