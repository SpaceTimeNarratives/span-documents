# Backup and Recovery

## What to back up

| Item | How | How often |
|---|---|---|
| `lakedistrict` database | `pg_dump -Fc` | after any data change; the data is otherwise static |
| `holocaust` database (if installed) | `pg_dump -Fc` | after any data change |
| `users.db` (login accounts) | SQLite `.backup` | weekly; it changes when researchers register |
| `ht.db` (if installed) | file copy | only when the data is regenerated |
| application `.env` | copy to secure storage | after any change |

Do not copy the raw PostgreSQL data folder between systems as the primary transfer method.

## Create backups

```bash
mkdir -p ~/span-backups/$(date +%F) && cd ~/span-backups/$(date +%F)
docker exec span-postgres pg_dump -U root -Fc lakedistrict > lakedistrict.dump
docker exec span-postgres pg_dump -U root -Fc holocaust > holocaust.dump      # if installed
sqlite3 /srv/span/data/users.db ".backup 'users.db'"       # safe while the app is running
sha256sum * > SHA256SUMS
```

`deploy/make_handoff_package.sh` in the application repository does the same in one step.

## Recovery workflow

```mermaid
flowchart TD
    A[Provision Ubuntu server] --> B[Install Docker]
    B --> C[Deploy span-database]
    C --> D[Restore the dumps with pg_restore]
    D --> E[Put users.db and ht.db in the data folder]
    E --> F[Deploy span-app]
    F --> G[Validate]
```

Backups containing `users.db` or the Holocaust data must be stored and transferred through approved
secure institutional systems.
