## 2025-02-14 - Cache recurrent events and tasks in HiveService
**Learning:** Re-computing recurrent instances of all events and tasks continuously whenever they are requested heavily burdens CPU and memory, especially during calendar scrolling where multiple calls occur simultaneously for each day.
**Action:** When a method needs to generate derived items (such as recurrent instances) and those results do not change frequently but are accessed often, cache the outcome using `List.unmodifiable(...)`. Add an `_invalidateCache` helper and call it on creation, update or deletion of any item.
