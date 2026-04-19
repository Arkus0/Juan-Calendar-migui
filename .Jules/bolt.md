## 2024-06-15 - [O(1) Calendar Event Lookups]
**Learning:** TableCalendar's `eventLoader` triggers repeatedly, and running `events.where(...)` (O(N) list filtering) inside it causes significant performance bottlenecks (`O(N*M)` complexity) when the user has many events or generated recurring instances.
**Action:** Use a pre-grouped `eventsByDayProvider` to construct a `Map<DateTime, List<Evento>>` based on UTC midnight dates, changing `eventLoader` to a fast `O(1)` map lookup. Always normalize date parameters to `DateTime.utc(...)` to ensure accurate map key matching.
