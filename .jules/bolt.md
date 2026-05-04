## 2024-05-18 - Async Bulk Operations Over Native Channels
**Learning:** Performing sequential `await` calls in large loops (e.g., 1000 iterations) over native method channels like `flutter_local_notifications` causes significant main thread blocking and O(N) performance degradation.
**Action:** Always batch native plugin calls using `Future.wait()` when executing bulk operations like cancelling recurring notifications.
