## 2024-05-24 - Hive Recursive Generation Memory Optimization
**Learning:** Do not cache raw Hive `.values.toList()` queries, but do cache computationally heavy post-processing (like generating recurring instances) before returning the result. When returning cached lists, return a copy (`.toList()`) to prevent consumers from mutating the internal cache state.
**Action:** When implementing custom retrieval from Hive that requires post-processing logic, introduce memory caches for the computed results with invalidation bounds to save rendering time and CPU cycles.
