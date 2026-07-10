# Backup and Recovery

## Recommended format

Use logical PostgreSQL backups:

- `.sql`
- `.sql.gz`

Do not copy the raw PostgreSQL data directory between systems as the primary transfer method.

## Backup workflow

```mermaid
flowchart LR
    DB[(PostgreSQL)] --> DUMP[pg_dump]
    DUMP --> SQL[SQL or SQL.GZ]
    SQL --> STORE[Secure Storage]
    STORE --> TEST[Test Restore]
```

## Create a backup

```bash
docker exec span-postgres pg_dump -U root -d lakedistrict > lakedistrict_$(date +%Y%m%d).sql
```

Compressed:

```bash
docker exec span-postgres pg_dump -U root -d lakedistrict | gzip > lakedistrict_$(date +%Y%m%d).sql.gz
```

## Recovery workflow

```mermaid
flowchart TD
    A[Provision Ubuntu VM] --> B[Install Docker]
    B --> C[Deploy span-database]
    C --> D[Restore PostgreSQL dump]
    D --> E[Deploy span-app]
    E --> F[Validate database and application]
```

Restricted data must be stored and transferred through approved secure institutional systems.
