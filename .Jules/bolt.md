

## 2024-05-24 - [Flutter ListView builder pattern]
**Learning:** In Flutter, when building complex lists with varying view modes (like an agenda with daily, weekly, or monthly views) or heterogeneous items (like global search with headers, dividers, and results), avoid mapping directly to `ListView(children: ...)` as this eagerly instantiates all widgets upfront, completely defeating lazy-loading benefits and degrading scrolling performance. Also, do not compute all `Widget` children in an intermediate list prior to returning in the `itemBuilder` for the same reason.
**Action:** Flatten your domain data or intermediate section representation (strings, maps, or generic objects) into a single list first. Then, strictly instantiate the actual Flutter `Widget` elements exclusively inside the `ListView.builder` `itemBuilder` callback, ensuring lazy rendering while supporting diverse list structures.
