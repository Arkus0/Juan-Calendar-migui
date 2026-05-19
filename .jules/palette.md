## 2024-05-19 - Improved TaskCard Accessibility and Usability
**Learning:** In Flutter, list items containing a checkbox can be made entirely tappable to toggle the checkbox by adding an `onTap` handler to the `ListTile`. A `Checkbox` should use its built-in `semanticLabel` property, dynamically descriptive of the state change, instead of wrapping it in a `Semantics` widget.
**Action:** Always make list tiles with checkboxes fully tappable to increase touch targets. Add dynamic `semanticLabel`s directly to `Checkbox` components rather than using external `Semantics` wrappers.
