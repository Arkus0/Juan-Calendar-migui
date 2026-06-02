## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-06-02 - Interactive List Items
**Learning:** By default, Checkboxes in ListTiles require users to tap specifically on the small checkbox to toggle the item, which is a poor experience. Also, semantic labels on Checkboxes enhance accessibility by communicating what action happens on toggle.
**Action:** When using Checkboxes inside ListTiles, set `onTap` on the `ListTile` itself to trigger the toggle, and add `semanticLabel` to the Checkbox.
