# System Architecture

## Logical architecture

```mermaid
flowchart TD
    U[Users] -->|HTTPS| RP[Reverse Proxy]
    RP -->|127.0.0.1:8080| APP[span-app<br/>Gunicorn + Flask]
    APP -->|span-network| DB[span-postgres<br/>PostgreSQL 13 + pgvector]
    APP --> DATA[Data folder<br/>users.db]
    DB --> VOL[Persistent PostgreSQL storage]
```

## Deployment model

The application and database are deployed as separate Docker Compose projects. This allows application
rebuilds without touching database storage, independent upgrades, and simpler backup and recovery.

## Main services

| Service | Purpose |
|---|---|
| `span-app` | The Flask application under Gunicorn (2 worker processes by default on a small server) |
| `span-postgres` | PostgreSQL 13 with pgvector; SPAN reads only the `lakedistrict` database |

## Access control

- **Every page requires a login.** Researchers create their own account at `/register`; accounts are
  stored in `users.db`.
- Only page styling, scripts and icons are served without a login. Data files (`/static/data`,
  `/static/json`, `/static/span_analysis`) and all `/api/` routes return `401` until the
  user logs in.
- **Restricted Holocaust corpus.** It is permanently blocked from the web application: SPAN has no pages,
  API or files that read the `holocaust` database or `ht.db`. Where the database is kept in Postgres, it is
  for approved researchers working outside SPAN.
