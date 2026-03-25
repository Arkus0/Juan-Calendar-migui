## 2024-05-24 - [Memory Cache for Generated Recurring Instances]
**Learning:** Frequently queried generated data (like recurring calendar instances) should be cached in memory, and the cache must be invalidated *before* awaiting asynchronous writes to prevent ValueListenable from triggering UI updates with stale data.
**Action:** When working with dynamically generated data from a local database (like Hive), use an in-memory cache to prevent O(N*M) generation bottlenecks on every read, and clear it before `await` on writes.
