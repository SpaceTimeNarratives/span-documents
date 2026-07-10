# Database Deployment

## 1. Clone the repository

```bash
cd ~/docker
git clone https://github.com/SpaceTimeNarratives/span-database.git
cd span-database
```

## 2. Create the environment file

```bash
cp .env.example .env
nano .env
```

Use strong production credentials.

## 3. Start the database services

```bash
docker compose up -d
```

## 4. Verify status

```bash
docker ps
docker logs --tail=100 span-postgres
```

Expected status:

```text
span-postgres   Up (healthy)
span-pgadmin    Up
```

## 5. Restore the database

Follow [Database Restore](appendix/restore-database.md).

## 6. Verify pgvector

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "SELECT extname, extversion FROM pg_extension WHERE extname = 'vector';"
```

If no row is returned:

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "CREATE EXTENSION IF NOT EXISTS vector;"
```

!!! note
    PostgreSQL extensions are enabled per database. Repeat the verification for every database that uses vector columns.
