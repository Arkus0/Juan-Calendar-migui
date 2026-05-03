## 2024-05-24 - Bulk Notification Cancellation Bottleneck
**Learning:** Sequential `await` calls inside nested loops (like cancelling 1000 notifications one by one) block the main thread and create a massive O(N) performance bottleneck.
**Action:** Use `Future.wait()` to dispatch native method channel operations concurrently instead of blocking sequentially on each one.
