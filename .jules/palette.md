## 2024-05-02 - TaskCard Interaction Improvements
**Learning:** Found that TaskCard (used for tasks list) has a Checkbox in a ListTile, but the ListTile itself is not tappable and the Checkbox lacks a semantic label for screen readers. Making the ListTile tappable significantly improves the touch target size for mobile users.
**Action:** Always add an `onTap` to `ListTile` when its primary action is a `Checkbox`, and provide a `semanticLabel` to the `Checkbox` that announces the future state (e.g. "Marcar 'X' como completada").
