## 2024-05-24 - Pre-calculating Calendar Events
**Learning:** TableCalendar's `eventLoader` triggers O(N*M) list iterations (number of days rendered * total events) when using `.where()` on the full list of events for every rendered calendar cell.
**Action:** Always pre-group events into a Map using a derived Provider (`eventsByDayProvider`), and use O(1) map lookups within `eventLoader`. Remember to normalize the map keys to UTC midnight (`DateTime.utc(y, m, d)`) to match TableCalendar's internal `day` objects precisely, and accommodate tests providing non-UTC dates.
