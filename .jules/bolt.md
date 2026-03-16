
## 2024-05-28 - [Search Performance Optimization]
**Learning:** Expanding recurring instances (O(M)) of all calendar events and tasks (O(N)) *before* filtering by a search query leads to a massive performance bottleneck of O(N * M) string comparisons and object creations.
**Action:** Always filter the parent entities first (O(N)), and only generate the recurring instances for the parents that match the criteria, reducing the complexity to O(K * M) where K is the much smaller set of matching parents.
