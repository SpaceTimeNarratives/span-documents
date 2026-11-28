# Troubleshooting Guide

## Application repeatedly restarts

```bash
docker logs --tail=200 span-app
```

Common causes:

- Invalid `.env` (for example a missing `SECRET_KEY` or `POSTGRES_PASSWORD`)
- The data folder in `SPAN_DATA_HOST_DIR` does not exist or is not writable
- Python import failure or missing dependency

## Database is unavailable

```bash
docker ps
docker logs --tail=200 span-postgres
```

Check container health, credentials, storage permissions and free disk space.

## Application cannot connect to the database

- Both containers must be on `span-network`.
- With `SYSTEM_ENVIRONMENT=PROD` the app connects to the host `postgres`; check `POSTGRES_HOST` is not set
  to `localhost`.
- `POSTGRES_PASSWORD` in the app's `.env` must match the database password.

## Pages show "Please log in" or data does not load

Logged-out requests for pages redirect to `/login`, and data files and APIs return `401`. This is expected.
If a logged-in user sees it, check that `SECRET_KEY` has not changed (which logs everyone out).

## An old Holocaust corpus page returns 404

Expected. `/ht_index`, `/ht_search`, `/ht_emotion` and `/api/ht/...` were removed: the restricted corpus is
permanently blocked from SPAN. The Shoah YouTube tools are unaffected.

## pgvector errors

```sql
SELECT extname, extversion FROM pg_extension WHERE extname = 'vector';
CREATE EXTENSION IF NOT EXISTS vector;
```
