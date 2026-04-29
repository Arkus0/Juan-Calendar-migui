
## 2024-04-29 - [Optimize Bulk Notification Cancellation]
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling 1000 notifications) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to concurrently dispatch native asynchronous requests instead of sequentially awaiting them in loops to eliminate blocking delays.
