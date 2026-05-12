## 2024-05-24 - Bulk Insert Optimization with Hive putAll
**Learning:** The application was using sequential `.put()` calls within loops to save multiple objects (events, tasks, contacts) to Hive during initialization. This creates significant I/O overhead and database lock contention, which is an anti-pattern for Hive.
**Action:** Always use Hive's `.putAll(Map<dynamic, dynamic>)` method when inserting multiple records at once to batch the write operations and drastically reduce disk I/O and main thread blocking.
