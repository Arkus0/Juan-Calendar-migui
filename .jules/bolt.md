## 2025-02-23 - Concurrent Notification Cancellation
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to dispatch them concurrently and eliminate blocking delays.
