# Environment Files

Both files live next to their Compose file, have mode `600`, and are never committed.

## Database `.env` (from `span-database/.env.example`)

```env
POSTGRES_PASSWORD=CHANGE_ME
```

## Application `.env` (from `span/env.sample`)

| Setting | Production value | Purpose |
|---|---|---|
| `DEBUG` | `False` | Production mode |
| `SYSTEM_ENVIRONMENT` | `PROD` | Connect to the database host `postgres` on `span-network` |
| `SECRET_KEY` | random, fixed | Signs login sessions; changing it logs everyone out |
| `POSTGRES_USER`, `POSTGRES_PASSWORD` | as in the database | Database login |
| `POSTGRES_HOST` | unset | Override the database host if needed |
| `LD_DB_NAME`, `HT_DB_NAME` | `lakedistrict`, `holocaust` | Database names |
| `SPAN_DATA_HOST_DIR` | e.g. `/srv/span/data` | Folder holding `users.db` and `ht.db` |
| `ENABLE_HOLOCAUST_CORPUS` | `false` | `true` only if the restricted data is installed |
| `GUNICORN_WORKERS` | `2` | Worker processes (about 90 MB each) |
| `STATIC_MAX_AGE` | unset (3600) | Browser cache time for static files, in seconds |
| `SEARCH_MODE` | `lexical` | Search mode for the Holocaust corpus |

!!! warning
    Never place real credentials in `env.sample` or `.env.example`.
