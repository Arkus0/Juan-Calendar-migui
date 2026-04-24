## 2024-10-25 - [Optimize Notification Cancellation]
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to collect and dispatch the futures concurrently to eliminate blocking delays.
