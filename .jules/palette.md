## 2026-06-26 - Expand Checkbox Touch Targets
**Learning:** Placing a small `Checkbox` within a `ListTile` forces users to tap a tiny hit target, causing frustrating misclicks.
**Action:** Always add an `onTap` handler to the parent `ListTile` that toggles the checkbox state, expanding the interactive area to the entire row.
