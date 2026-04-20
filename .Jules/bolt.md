## 2024-05-15 - Optimize sequential asynchronous notification cancellations
**Learning:** Sequential awaiting of up to 1000 asynchronous platform channel calls (e.g., cancelling notifications via `_notifications.cancel`) in a nested loop causes a significant O(N) performance bottleneck and blocks the UI thread.
**Action:** Use `Future.wait` to execute and await the cancellation operations concurrently, drastically reducing execution time and improving overall app responsiveness.
