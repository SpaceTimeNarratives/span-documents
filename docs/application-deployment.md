# Application Deployment

## 1. Clone the application

```bash
cd ~/docker
git clone https://github.com/SpaceTimeNarratives/span.git
cd span
```

## 2. Create the environment file

```bash
cp .env.example .env
nano .env
```

The database host should be:

```text
span-postgres
```

## 3. Build and start

```bash
docker compose up -d --build
```

## 4. Check logs

```bash
docker logs --tail=100 span-app
```

## 5. Confirm container state

```bash
docker ps -a
```

The application should show:

```text
span-app   Up
```

## Production recommendation

The production Compose file should not use source-code bind mounts. The Dockerfile already copies the application into the container image.
