## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-04-18 - Improve TaskCard Accessibility and Touch Targets
**Learning:** Interactive elements like Checkbox placed in structural positions (e.g., leading in a ListTile) often have small touch targets and lack descriptive announcements for screen readers. The entire item should be tappable and the interactive element must describe its resulting state change.
**Action:** When making a ListTile tappable to toggle a child Checkbox, conditionally assign null to onTap if the toggle callback is null to prevent false interactive feedback. Also, always include a descriptive semanticLabel on the Checkbox that announces both the item's identity and its resulting state.
