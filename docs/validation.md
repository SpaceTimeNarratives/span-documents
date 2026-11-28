# Deployment Validation

Complete these checks after deployment.

## Containers

```bash
docker ps
```

Confirm that `span-app` is running and `span-postgres` is healthy.

## Database

```bash
docker exec span-postgres psql -U root -d lakedistrict -c "\dt"
```

## Application, logged out

```bash
curl -I http://127.0.0.1:8080/                        # 302 to /login
curl -I http://127.0.0.1:8080/login                   # 200
curl -I http://127.0.0.1:8080/api/shoah_youtube       # 401
curl -I http://127.0.0.1:8080/static/json/Lakes.json        # 401
```

## Application, logged in (browser)

Open the public HTTPS address, register or log in, then check:

- The sidebar lists the tools under **Shoah YouTube Testimonies**, **Lake District Writing** and
  **Both Collections**.
- On the home page, the **Try** buttons open Shoah YouTube Search, Survivor Testimonial Graph, Lake Search
  and Lake Compare with results.
- `/ht_search` returns 404 (the restricted corpus is not part of SPAN).
- `docker logs span-app` shows no tracebacks.
