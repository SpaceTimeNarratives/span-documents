# Application Deployment

## 1. Clone the application

```bash
cd ~/docker
git clone https://github.com/SpaceTimeNarratives/span.git
cd span
```

## 2. Put the data files in place

```bash
sudo mkdir -p /srv/span/data
sudo cp users.db /srv/span/data/                 # login accounts, from the data package
sudo cp ht.db /srv/span/data/                    # only if the restricted corpus will be used
sudo chown -R "$USER" /srv/span/data && chmod 700 /srv/span/data
```

If `users.db` is missing, the app creates an empty one and researchers register again.

## 3. Create the environment file

```bash
cp env.sample .env && chmod 600 .env
nano .env
```

Set at least the following (see [Environment Files](appendix/environment.md) for all settings):

```env
DEBUG=False
SYSTEM_ENVIRONMENT=PROD
SECRET_KEY=<output of: python3 -c "import secrets; print(secrets.token_hex(32))">
POSTGRES_USER=root
POSTGRES_PASSWORD=<the database password>
SPAN_DATA_HOST_DIR=/srv/span/data
ENABLE_HOLOCAUST_CORPUS=false
GUNICORN_WORKERS=2
```

Keep `SECRET_KEY` fixed: changing it logs everyone out.

## 4. Build and start

```bash
docker compose -f docker-compose.app.yml up -d --build
```

## 5. Check logs

```bash
docker logs --tail=100 span-app
```

Expect one `Booting worker` line per worker and `Data caches warmed`, with no tracebacks.

## 6. Configure the reverse proxy

Proxy the site to `http://127.0.0.1:8080/` and pass the `Host` and `X-Forwarded-*` headers.

## Production recommendation

Do not bind-mount the source code in production; the Dockerfile copies the application into the image.
