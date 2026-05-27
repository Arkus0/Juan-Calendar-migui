
## 2024-05-27 - Semantic Labels on Checkbox Widgets
**Learning:** The Flutter `Checkbox` widget supports the `semanticLabel` property directly. This is a great way to add screen-reader accessibility describing the identity and future state of the item being toggled, without needing to wrap it in a separate `Semantics` widget.
**Action:** When working with toggleable elements like Checkboxes, apply a dynamic `semanticLabel` that describes the *future* resulting state change upon interaction (e.g. 'Marcar [item] como completada' vs 'pendiente') to ensure clear screen reader association.
