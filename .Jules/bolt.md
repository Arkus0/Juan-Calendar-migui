
## 2024-10-18 - [Limit Infinite Recurrence Generation]
**Learning:** Default recurrence generation with `maxCount=365` is catastrophic for Weekly (7 years) and Monthly (30 years) frequencies when loading "all events".
**Action:** Always cap recurrence generation with a time horizon (e.g., 2 years) for infinite rules, not just an iteration count.
