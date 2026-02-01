## 2024-05-23 - Testing Async StateNotifiers
**Learning:** StateNotifiers that initiate async data loading in their constructor make unit testing difficult because they trigger side effects immediately upon instantiation.
**Action:** Always add an optional `bool loadOnInit = true` parameter to the constructor of such Notifiers. In tests, pass `loadOnInit: false` to skip the automatic loading and set the initial state manually.
