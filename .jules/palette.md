## 2024-05-24 - Semantic labels for interactive state toggles
**Learning:** Screen readers need to know not only the identity of an item (like a task), but also the *outcome* of interacting with a structural toggle element (like a checkbox) that lacks visual text.
**Action:** When adding `semanticLabel` to state-toggling elements (e.g., Checkbox in a ListTile), the label should dynamically read the *future* state to describe the action, such as `Marcar '${tarea.descripcion}' como ${tarea.completada ? 'pendiente' : 'completada'}` instead of just repeating the item's name.
