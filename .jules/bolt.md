## 2025-02-14 - Concurrent Notification Cancellation
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications) block the main thread and take O(N) time. In `NotificationService`, cancelling 1000 potential notification IDs sequentially caused significant blocking.
**Action:** Use `Future.wait()` to dispatch these asynchronous operations concurrently, eliminating blocking delays and vastly improving performance for operations like `cancelEventNotifications` and `cancelTaskNotifications`.
