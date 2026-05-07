
## 2025-05-18 - List Item Tappability and Semantic Checkboxes
**Learning:** Making the entire `ListTile` tappable for checkbox list items drastically improves the touch target size on mobile. Also, structurally placed checkboxes need dynamic `semanticLabel`s that announce the *future* state to improve screen reader accessibility.
**Action:** Always wrap primary checkbox toggles with `ListTile.onTap` and add predictive `semanticLabel`s to the checkbox.
