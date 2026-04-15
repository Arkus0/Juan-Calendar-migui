## 2024-04-15 - [TableCalendar Event Loading Bottleneck]
**Learning:** TableCalendar's `eventLoader` runs on every day in the calendar view, causing severe O(N*M) performance bottlenecks if it filters the global list of events dynamically.
**Action:** Always pre-group events into a map normalized to UTC midnight, then pass a provider mapping normalized dates to event lists to achieve O(1) map lookups within `eventLoader`.
