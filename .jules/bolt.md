## 2024-06-25 - HiveService Immutability
**Learning:** Returning mutable lists of cached/generated models (like recurring instances) from central services allows downstream UI components to accidentally modify the shared state, leading to subtle state bugs and potential unnecessary re-computations or re-renders.
**Action:** Wrap dynamically generated model collections with `List.unmodifiable(...)` before returning them from central providers or services (like `getAllEventos` and `getAllTareas` in `HiveService`).
