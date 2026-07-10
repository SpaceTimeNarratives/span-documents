# Environment Files

## Database `.env.example`

```env
POSTGRES_USER=root
POSTGRES_PASSWORD=CHANGE_ME
POSTGRES_DB=lakedistrict

PGADMIN_DEFAULT_EMAIL=admin@example.org
PGADMIN_DEFAULT_PASSWORD=CHANGE_ME
```

## Application `.env.example`

Actual variable names must match the Flask application.

```env
DB_HOST=span-postgres
DB_PORT=5432
DB_NAME=lakedistrict
DB_USER=root
DB_PASSWORD=CHANGE_ME
```

!!! warning
    Never place real credentials in `.env.example`.
