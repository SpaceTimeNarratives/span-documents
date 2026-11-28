# Command Reference

## Containers

```bash
docker ps -a
docker compose -f docker-compose.app.yml up -d        # application folder
docker compose up -d                                  # span-database folder
docker restart span-app
```

## Logs

```bash
docker logs -f span-app
docker logs -f span-postgres
```

## Application update

```bash
docker tag span-app:slim span-app:slim-previous
git pull
docker compose -f docker-compose.app.yml up -d --build
```

## Database access

```bash
docker exec -it span-postgres psql -U root -d lakedistrict
```

## Backup

```bash
docker exec span-postgres pg_dump -U root -Fc lakedistrict > lakedistrict.dump
sqlite3 /srv/span/data/users.db ".backup 'users.db'"
```
