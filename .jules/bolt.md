## 2025-05-05 - Avoid O(N) Blocking in Native Channels
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling up to 1000 notifications) block the main thread and take O(N) time, leading to noticeable UI stutter.
**Action:** Use `Future.wait()` to dispatch these requests concurrently and eliminate blocking delays.
