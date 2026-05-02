## 2024-05-15 - Concurrent Bulk Notification Cancellation
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to concurrently dispatch requests, eliminating sequential blocking delays.
