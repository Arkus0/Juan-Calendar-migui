## 2024-05-22 - Add descriptive semantic labels to interactive structural elements
**Learning:** Icon-only interactive elements or Checkboxes placed in a structural position (like `leading` in a `ListTile`) lack necessary context for screen readers if they do not have a `semanticLabel`.
**Action:** Always ensure that `Checkbox` and `Icon` widgets (especially in ListTiles) specify a `semanticLabel` attribute to associate their state changes and functions clearly for screen reader users (e.g., 'Marcar [item] como completada' instead of just 'Checkbox').
