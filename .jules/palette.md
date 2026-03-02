## 2024-05-14 - Visual Required Indicators in Forms
**Learning:** Visual required indicators in forms should be implemented using `InputDecoration.label` with `Text.rich` and a `TextSpan` containing a red asterisk, not by manipulating the hint or placeholder directly, and using native Flutter widgets rather than trying to customize label text styling broadly. This pattern ensures accessibility while providing clear visual feedback.
**Action:** Always use `Text.rich` with a red asterisk `TextSpan` for required fields in any new `TextFormField` added to the application.
