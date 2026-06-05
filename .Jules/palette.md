## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.
## 2026-01-26 - Checkbox Tap Targets and Semantics
**Learning:** The Checkbox in TaskCard was too small to tap comfortably and lacked clear screen reader semantics for its action. Expanding the target via ListTile.onTap greatly improves usability, and adding a dynamic semanticLabel to Checkbox describing the *future* state change enhances accessibility.
**Action:** Always wrap small interactive elements like Checkbox in a larger tap target (like ListTile.onTap) and provide dynamic semantic labels describing the resulting action.
