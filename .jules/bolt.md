## 2024-05-20 - [Concurrent Bulk Notification Cancellation]
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications up to 1000 times) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to dispatch native method channel calls concurrently to eliminate main thread blocking delays.