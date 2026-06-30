## 2024-06-30 - Refactoring ListView to ListView.builder
**Learning:** Pre-building a large list of `Widget`s upfront completely negates the performance benefits of a lazy-loaded list, even if placed inside a `ListView`.
**Action:** Always compute intermediate data lists (e.g. `List<dynamic>`) when dealing with heterogeneous lists, and strictly construct the `Widget`s lazily inside the `itemBuilder` callback.
