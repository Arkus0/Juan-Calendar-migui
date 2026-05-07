## 2024-05-07 - Use Future.wait for O(N) native channel calls
**Learning:** In Flutter, calling native method channels (like `flutter_local_notifications.cancel` or `show`) in sequential `await` loops inside Dart creates a significant main thread bottleneck, as each native crossing blocks sequentially.
**Action:** Always collect the `Future`s returned by native channel operations within loops into a `List<Future<void>>` and dispatch them concurrently using `await Future.wait(futures)` outside the loop.
