# Routine Operations

Run application commands in the application folder and database commands in the `span-database` folder.

## Start, stop and restart the application

```bash
docker compose -f docker-compose.app.yml up -d
docker compose -f docker-compose.app.yml down
docker restart span-app
```

## Update the application

Tag the running image first, so you can roll back:

```bash
docker tag span-app:slim span-app:slim-previous
git pull
docker compose -f docker-compose.app.yml up -d --build
```

Roll back with `docker tag span-app:slim-previous span-app:slim` and
`docker compose -f docker-compose.app.yml up -d` (without `--build`).

## View logs

```bash
docker logs -f span-app
docker logs -f span-postgres
```

The app's logs are capped at 3 files of 10 MB.

## Check container status and disk use

```bash
docker ps -a
df -h
docker system df
```
