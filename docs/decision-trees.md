# Troubleshooting Decision Trees

## Site unavailable

```mermaid
flowchart TD
    A[Site unavailable] --> B{Is reverse proxy responding?}
    B -- No --> C[Check DNS, TLS, and reverse proxy]
    B -- Yes --> D{Is span-app running?}
    D -- No --> E[Check docker logs span-app]
    D -- Yes --> F{Can app reach database?}
    F -- No --> G[Check span-network, POSTGRES_HOST and the password]
    F -- Yes --> H[Review application logs and routes]
```

## Database restore fails

```mermaid
flowchart TD
    A[Restore fails] --> B{Database created first?}
    B -- No --> C[createdb, then restore]
    B -- Yes --> D{Restoring as a superuser?}
    D -- No --> E[Use POSTGRES_USER; extensions need a superuser]
    D -- Yes --> F{File format?}
    F -- .dump --> G[Use pg_restore]
    F -- .sql or .sql.gz --> H[Use psql, with gunzip -c for .gz]
```
