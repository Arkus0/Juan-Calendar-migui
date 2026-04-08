## 2024-06-12 - [Calendar Performance]
**Learning:** `TableCalendar`'s `eventLoader` runs on every day rendering, leading to O(N*M) performance bottlenecks when performing list filtering.
**Action:** Optimize calendar performance by pre-grouping events by day using `eventsByDayProvider`, changing `eventLoader` complexity from O(N*M) to O(1) lookups. Ensure timezone matches (UTC vs local) are handled correctly for test stability.
