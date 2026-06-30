## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-01-26 - Explain Form Switches
**Learning:** Adding a subtitle to standalone switches like "Save to device contacts" provides helpful context, as users may not immediately understand if it's an app-specific setting or system-wide setting without the extra explanation.
**Action:** Always provide a descriptive `subtitle` on `SwitchListTile` components to clarify the scope of the action.
