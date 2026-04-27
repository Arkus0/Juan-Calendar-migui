## 2024-05-24 - Concurrent Method Channel Calls
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling up to 1000 notification IDs) block the main thread and take O(N) time, creating significant performance bottlenecks.
**Action:** Always use `Future.wait()` to dispatch native method calls concurrently when performing bulk operations to eliminate blocking delays.
