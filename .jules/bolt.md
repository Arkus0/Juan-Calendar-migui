
## 2025-01-23 - Prevent O(N*M) Recurrence Generation Bottlenecks
**Learning:** Dynamically generating recurring instances repeatedly (e.g. `generateRecurringInstances()`) on every query causes O(N*M) performance bottlenecks and jank on the main thread, especially when UI rebuilds trigger multiple list fetches.
**Action:** Use an in-memory cache (`List.unmodifiable`) for the fully expanded lists of parent and recurring instances, and invalidate the cache *before* awaiting any async database write operations to prevent stale data UI updates.
