## 2024-04-25 - Concurrently cancel notifications with Future.wait
**Learning:** Sequential `await` calls in loops for bulk native method channel operations (like cancelling notifications) block the main thread and take O(N) time.
**Action:** Use `Future.wait()` to dispatch them concurrently and eliminate blocking delays.
