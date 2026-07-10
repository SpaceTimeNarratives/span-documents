# System Architecture

## Logical architecture

```mermaid
flowchart TD
    U[Users] -->|HTTPS| RP[Reverse Proxy]
    RP --> APP[span-app<br/>Gunicorn + Flask]
    APP --> DB[span-postgres<br/>PostgreSQL 13 + pgvector]
    ADMIN[span-pgadmin] --> DB
    DB --> VOL[Persistent PostgreSQL Storage]
```

## Deployment model

The application and database are intentionally deployed as separate Docker Compose projects.

This separation allows:

- Application rebuilds without changing database storage
- Independent application and database upgrades
- Clear backup and recovery procedures
- Reduced risk during deployments
- Easier operational ownership

## Main services

| Service | Purpose |
|---|---|
| `span-app` | Hosts the Flask application through Gunicorn |
| `span-postgres` | Hosts PostgreSQL 13 and pgvector |
| `span-pgadmin` | Optional database administration interface |
