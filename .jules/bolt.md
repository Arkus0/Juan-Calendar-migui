## 2025-03-03 - [Memoize List Computations for ListView.builder]
**Learning:** Returning a `ListView` populated by mapping a large filtered array directly in a widget `build` method is highly inefficient and breaks Flutter lazy loading since it evaluates everything synchronously.
**Action:** Extract expensive filtering, grouping, and sealed-class mapping logic into a Riverpod Provider (`agendaItemsProvider`) to memoize the computation. Use `ListView.builder` inside the widget to allow Flutter to lazily render the pre-computed sealed classes (`AgendaItem`) using a `switch` expression.
