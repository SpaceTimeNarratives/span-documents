# Deployment Validation

Complete these checks after deployment.

## Containers

```bash
docker ps
```

Confirm:

- `span-app` is running
- `span-postgres` is healthy
- `span-pgadmin` is running if enabled

## Database connection

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "\dt"
```

## pgvector

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "SELECT extname FROM pg_extension WHERE extname = 'vector';"
```

## Application

```bash
curl -I http://localhost:8080
```

## Browser validation

Open:

```text
http://SERVER_ADDRESS:8080
```

After reverse-proxy configuration, validate the public HTTPS URL.
