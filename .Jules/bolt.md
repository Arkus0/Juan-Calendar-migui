## 2024-05-24 - [HiveService Computation Bottleneck]
**Learning:** Returning a newly computed list of recurrent instances every time `getAllEventos` or `getAllTareas` is called causes severe CPU bottlenecks because the UI state providers frequently hit these getters.
**Action:** Always cache computationally heavy post-processing (like generating recurring instances) locally in the data access layer, but return a copy via `.toList()` to prevent UI mutations from poisoning the cache. Implement distinct invalidation methods for specific models to avoid cross-invalidation.
