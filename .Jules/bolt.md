
## 2025-07-05 - Optimize heterogeneous ListView performance
**Learning:** Eagerly building large lists of heterogeneous UI widgets before giving them to `ListView` destroys Flutter's lazily-rendered memory optimizations. Pre-computing lists of domain objects (e.g., Strings + Tasks) instead and instantiating widgets dynamically strictly inside `itemBuilder` fixes memory bloat and speeds up render times.
**Action:** When building custom sections with generic Data models, use a flat list of simple properties before generating any custom UI items exclusively inside `ListView.builder`.
