## 2024-05-11 - Tappable List Items and Dynamic Semantics
**Learning:** When a checkbox acts as the primary interactive element in a list item, mobile users struggle with small touch targets. Additionally, static semantic labels on toggles fail to communicate the *result* of the action.
**Action:** Always make the entire item (e.g., `ListTile`) tappable by adding an `onTap` handler (handling `null` appropriately). Furthermore, semantic labels for toggles should dynamically describe the future state (e.g., 'Mark [item] as completed').
