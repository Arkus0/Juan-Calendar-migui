
## 2024-05-18 - Semantic Labels for Interactive Checkboxes
**Learning:** Flutter's Checkbox component natively supports a `semanticLabel` property, making it easy to add dynamic screen reader context (like the resulting action) directly without wrapping it in a generic `Semantics` widget.
**Action:** Use `semanticLabel` directly on interactive components like `Checkbox` when available to concisely announce future state changes upon interaction.
