## 2024-03-12 - [Calendar Rendering]
**Learning:** TableCalendar calls `eventLoader` multiple times per rendered day. Filtering a flat list on every call creates an O(N*M) performance bottleneck, causing significant UI lag on heavy months.
**Action:** When rendering calendars or complex list views, always pre-group the data (e.g., using a Map via a Riverpod Provider) and perform O(1) lookups during the build/render phase.
