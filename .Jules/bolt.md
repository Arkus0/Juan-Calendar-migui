## 2024-05-22 - [Performance Opportunity: Agenda Screen]
**Learning:** `AgendaScreen` computes filtered and grouped task lists directly inside the `build` method. This causes expensive recalculations on every rebuild (e.g., when scrolling or selecting dates), which is a classic performance anti-pattern in Flutter/Riverpod apps.
**Action:** Extract this logic into a dedicated Provider or pure Dart logic file to leverage caching and separation of concerns.
