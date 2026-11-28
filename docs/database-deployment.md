# Database Deployment

## 1. Clone the repository

```bash
mkdir -p ~/docker && cd ~/docker
git clone https://github.com/SpaceTimeNarratives/span-database.git
cd span-database
```

## 2. Set the data folder and password

In `docker-compose.yml`, change the `volumes:` path to a folder on this server, for example
`/srv/span/postgres_data:/var/lib/postgresql/data`.

```bash
cp .env.example .env && chmod 600 .env
nano .env        # set a strong POSTGRES_PASSWORD
```

The password only takes effect when the data folder is first created.

## 3. Start the database

```bash
docker compose up -d
```

This also creates the `span-network` Docker network.

## 4. Verify status

```bash
docker ps
docker logs --tail=100 span-postgres
```

Expected status:

```text
span-postgres   Up (healthy)
```

## 5. Restore the databases

Follow [Database Restore](appendix/restore-database.md). Restore `holocaust` only if the restricted corpus
will be used.

## 6. Verify the extensions

```bash
docker exec span-postgres psql -U root -d lakedistrict -c "SELECT extname, extversion FROM pg_extension;"
```

Expect `vector`, `pg_trgm` and `unaccent` (plus `plpgsql`). The dumps create them; if one is missing:

```bash
docker exec span-postgres psql -U root -d lakedistrict -c "CREATE EXTENSION IF NOT EXISTS vector;"
```

!!! note
    PostgreSQL extensions are enabled per database. Repeat the check for `holocaust` if it is installed.
