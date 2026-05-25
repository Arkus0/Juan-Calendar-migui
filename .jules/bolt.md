## 2024-10-24 - [Cache Hive toList()]
**Learning:** Calling `.values.toList()` repeatedly on Hive boxes creates unnecessary overhead. Because Hive boxes are already in-memory, we can safely cache the result of `.values.toList()` (especially for items generated via recurrence) to improve performance, rather than regenerating the lists and instances on every read. However, we must ensure we invalidate the cache whenever a modification operation (put, delete, clear) occurs.
**Action:** When working with Hive `.values.toList()` that involves complex transformations (like generating recurrent instances), cache the result and implement an `_invalidateCache()` method called on every modifying operation to avoid repeated computation overhead while maintaining data correctness.

## 2024-10-24 - [Returning Cached Lists Safety]
**Learning:** Returning a direct reference to a cached mutable List (like `_cachedEventos`) is unsafe, as callers can modify it (e.g. `list.sort()`), corrupting the cache. Also, using `toList()` blindly on an in-memory dataset is rarely the actual bottleneck; usually, the actual bottleneck is a computational loop (like `generateRecurringInstances`) executed per item inside the `toList()` iteration.
**Action:** Always return a copy (e.g., `_cachedEventos!.toList()`) or an `UnmodifiableListView` to prevent consumers from corrupting the internal cached state.
