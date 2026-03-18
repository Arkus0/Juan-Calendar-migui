## 2024-05-24 - [O(1) Calendar Event Lookup]
**Learning:** TableCalendar's `eventLoader` is called for *every* visible day, which creates an O(N*M) performance bottleneck if the list of all events is filtered linearly for each day.
**Action:** Use Riverpod to pre-calculate and cache events mapped to `DateTime` keys (normalized to UTC midnight), turning the daily lookup into an O(1) operation.
