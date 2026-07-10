# Command Reference

## Containers

```bash
docker ps
docker ps -a
docker compose up -d
docker compose down
docker compose restart
```

## Logs

```bash
docker logs -f span-app
docker logs -f span-postgres
docker compose logs -f
```

## Application update

```bash
git pull
docker compose up -d --build
```

## Database access

```bash
docker exec -it span-postgres psql -U root -d lakedistrict
```

## Backup

```bash
docker exec span-postgres pg_dump -U root -d lakedistrict > lakedistrict.sql
```
