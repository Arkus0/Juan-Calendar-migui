## 2024-05-23 - Optimize bulk Hive inserts using putAll
**Learning:** Sequential calls to Hive `box.put()` inside loops cause significant I/O overhead and lock contention, negatively impacting performance when loading bulk data or dummy datasets.
**Action:** Always use `box.putAll(Map<dynamic, dynamic>)` for bulk insertions to batch operations together in a single transaction.
