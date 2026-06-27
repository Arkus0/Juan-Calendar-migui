## 2024-06-27 - Icon Button Accessibility
**Learning:** When using Flutter's `IconButton`, it lacks semantic meaning for screen readers by default. Always checking for and providing a `tooltip` property ensures the action is announced correctly.
**Action:** Always add a descriptive `tooltip` in Spanish to `IconButton`s, especially those in app bars or dialog actions without text labels.
