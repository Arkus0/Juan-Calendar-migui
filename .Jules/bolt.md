
## 2024-04-16 - [TableCalendar eventLoader O(N) bottleneck]
**Learning:** TableCalendar's `eventLoader` is called frequently (often multiple times per visible day when rendering). When it relies on an O(N) list `.where()` filter, it creates an O(N*M) bottleneck (N = total events, M = rendered days).
**Action:** When using `TableCalendar`, always group events into a `Map<DateTime, List<Event>>` beforehand (e.g. using a provider) to allow O(1) lookups in `eventLoader`. Remember to normalize both map keys and lookup keys to UTC midnight (`DateTime.utc(year, month, day)`) to ensure exact matching and handle TableCalendar's internal day representation safely.
