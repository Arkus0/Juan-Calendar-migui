## 2024-04-21 - [Optimize Bulk Method Channel Calls]
**Learning:** Sequential `await` calls in loops for bulk native operations (like cancelling notifications) can block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to dispatch native method channel calls concurrently for bulk operations, eliminating sequential blocking delays.
