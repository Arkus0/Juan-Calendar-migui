# Bolt's Journal

## 2024-11-20 - Global Search Performance with Recurrences
**Learning:** Searching through tasks and events by first generating all recurring instances creates an O(N*M) performance bottleneck, where N is the number of recurring events and M is the number of instances for each event (which can be up to 365 per year). `getAllEventos` and `getAllTareas` were expanding instances automatically, heavily penalizing search execution.
**Action:** When performing full text global searches (`searchAll`), directly query the base items stored in the database (`box.values`) rather than expanding all recurring instances. This effectively reduces complexity to O(N) and drastically speeds up search responses, maintaining a snappy UI.
