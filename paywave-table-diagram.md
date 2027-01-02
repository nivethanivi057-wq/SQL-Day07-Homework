# PayWave 5-Table Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ TRANSACTIONS : makes
    MERCHANTS ||--o{ TRANSACTIONS : receives
    TRANSACTIONS ||--o{ REFUNDS : has
    CAMPAIGNS |o--o{ USERS : signup
    CAMPAIGNS |o--o{ TRANSACTIONS : cashback
    USERS |o--o{ USERS : refers
```
