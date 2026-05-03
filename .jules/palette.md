
## 2024-05-03 - Increased Touch Target for Structural Checkboxes
**Learning:** When a Checkbox is placed in a structural position like `ListTile.leading` and acts as the primary interactive element, the small default touch target can be frustrating. Additionally, the checkbox requires a descriptive `semanticLabel` that announces its resulting state.
**Action:** Added `onTap` to the parent `ListTile` to dramatically increase the touch area, and conditionally set it to `null` if the toggle callback is `null` to correctly disable the item. Added a dynamic `semanticLabel` predicting the state change.
