# Prerequisites

## Server

Recommended baseline:

- Latest supported Ubuntu LTS
- `sudo` access
- 2 GB RAM or more (the app uses about 90 MB per Gunicorn worker; Evidence Chat adds about 130 MB per
  worker once used)
- About 10 GB of free disk for the databases, the data folder and Docker images
- DNS entry for the public site
- HTTPS termination through Nginx, Apache or an institutional reverse proxy

## Required software

```bash
sudo apt update
sudo apt install -y git curl ca-certificates sqlite3
curl -fsSL https://get.docker.com | sudo sh
sudo usermod -aG docker "$USER"
```

Log out and back in, then verify:

```bash
docker --version
docker compose version
git --version
```

## Firewall

Public access should be limited to:

- `80/tcp`
- `443/tcp`

These must not be reachable from the internet. Both Compose files bind them to `127.0.0.1`:

- `5432/tcp` (PostgreSQL)
- `8080/tcp` (the application, behind the reverse proxy)
