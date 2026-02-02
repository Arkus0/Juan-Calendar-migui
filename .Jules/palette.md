## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-02-18 - Visual Empty States
**Learning:** Plain text empty states ("No tasks") are often overlooked and lack guidance. Visual empty states with large icons and subtitles guide the user effectively.
**Action:** Use a standardized `EmptyState` widget for all lists, including call-to-action text when possible.
