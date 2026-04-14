## $(date +%Y-%m-%d) - O(1) Calendar Lookups via Pre-Grouping
**Learning:** TableCalendar's `eventLoader` callback triggers O(N) list filtering for every visible day cell on the grid, leading to massive O(N*M) performance bottlenecks if events are not pre-grouped.
**Action:** When working with TableCalendar, always compute an `eventsByDayProvider` mapping normalized dates (`DateTime.utc(y, m, d)`) to lists of events (`Map<DateTime, List<Evento>>`) to achieve O(1) map lookups inside `getEventsForDay`.
