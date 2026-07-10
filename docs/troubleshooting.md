# Troubleshooting Guide

## Application repeatedly restarts

```bash
docker logs --tail=200 span-app
```

Common causes:

- Missing `config.py`
- Invalid `.env`
- Python import failure
- Database host set to `localhost`
- Missing Python dependency

## Database is unavailable

```bash
docker ps
docker logs --tail=200 span-postgres
```

Check:

- Container health
- Database credentials
- Persistent storage permissions
- Available disk space

## Application cannot connect to database

Confirm both containers use:

```text
span-network
```

Confirm application database host:

```text
span-postgres
```

## pgvector errors

Verify:

```sql
SELECT extname, extversion
FROM pg_extension
WHERE extname = 'vector';
```

Enable if needed:

```sql
CREATE EXTENSION IF NOT EXISTS vector;
```
