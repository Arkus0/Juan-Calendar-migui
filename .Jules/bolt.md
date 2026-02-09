## 2024-05-22 - Heterogeneous List Rendering Optimization
**Learning:** Extracting list logic into a pure function returning a sealed class hierarchy (e.g., `AgendaItem`) allows for:
1.  Use of `ListView.builder` for performance (lazy building).
2.  Easy unit testing of complex filtering/grouping logic without Widget dependencies.
3.  Type-safe `switch` in `itemBuilder`.
**Action:** Apply this pattern when optimizing other complex lists (e.g., contacts with sections, events with day headers).
