## 2024-05-18 - [Optimize CalendarScreen Event Loading]
**Learning:** In `CalendarScreen`, `TableCalendar`'s `eventLoader` is called multiple times per view render. To avoid O(N*M) performance bottlenecks, ensure events are pre-grouped and cached (e.g. via a Map or Riverpod provider) rather than iterating through the entire list on every invocation.
**Action:** When implementing `eventLoader` for `TableCalendar`, always use a pre-grouped map via a Riverpod `Provider` for O(1) day lookups instead of iterating all events.
