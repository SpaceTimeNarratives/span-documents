# Troubleshooting Decision Trees

## Site unavailable

```mermaid
flowchart TD
    A[Site unavailable] --> B{Is reverse proxy responding?}
    B -- No --> C[Check DNS, TLS, and reverse proxy]
    B -- Yes --> D{Is span-app running?}
    D -- No --> E[Check docker logs span-app]
    D -- Yes --> F{Can app reach database?}
    F -- No --> G[Check span-network and database credentials]
    F -- Yes --> H[Review application logs and routes]
```

## Database restore fails

```mermaid
flowchart TD
    A[Restore fails] --> B{Correct database exists?}
    B -- No --> C[Create database]
    B -- Yes --> D{Correct PostgreSQL user?}
    D -- No --> E[Use correct credentials]
    D -- Yes --> F{Backup compressed?}
    F -- Yes --> G[Use gunzip -c pipeline]
    F -- No --> H[Restore with psql]
```
