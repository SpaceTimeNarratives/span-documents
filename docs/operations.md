# Routine Operations

## Start

```bash
docker compose up -d
```

## Stop

```bash
docker compose down
```

## Restart

```bash
docker compose restart
```

## Rebuild the application

```bash
git pull
docker compose up -d --build
```

## View logs

```bash
docker compose logs -f
docker logs -f span-app
docker logs -f span-postgres
```

## Check container status

```bash
docker ps -a
```

## Check disk use

```bash
df -h
docker system df
```
