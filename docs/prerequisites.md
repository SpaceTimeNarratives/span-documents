# Prerequisites

## Server

Recommended baseline:

- Latest supported Ubuntu LTS
- `sudo` access
- Persistent disk storage
- DNS entry for the public site
- HTTPS termination through Nginx, Apache, or an institutional reverse proxy

## Required software

```bash
sudo apt update
sudo apt install -y git curl ca-certificates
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

Public access should normally be limited to:

- `80/tcp`
- `443/tcp`

The following ports should be restricted:

- `5432/tcp` — PostgreSQL
- `9090/tcp` — pgAdmin
- `8080/tcp` — application backend, when behind a reverse proxy
