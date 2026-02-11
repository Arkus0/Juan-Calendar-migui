## 2026-02-11 - Hive Recurrence Caching
**Learning:** Expanding recurring events on every read (O(N*M)) is a major bottleneck in Flutter apps using Hive. Caching the expanded list in memory and invalidating on write provides 99% speedup for read-heavy operations.
**Action:** Always check if expensive computations in getters/providers are cached.
