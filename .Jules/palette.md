## 2026-01-26 - Destructive Action Confirmation
**Learning:** The app lacked confirmation for destructive actions (deleting events), leading to potential data loss.
**Action:** Always wrap delete actions in a confirmation dialog using `showDialog` and `AlertDialog`.

## 2026-05-27 - Icon-Only Button Accessibility
**Learning:** `FloatingActionButton` and `IconButton` widgets were consistently missing `tooltip` properties, making them inaccessible to screen readers which would only announce "button" or the icon name.
**Action:** Always add a descriptive `tooltip` property to any button that relies solely on an icon for visual communication.
