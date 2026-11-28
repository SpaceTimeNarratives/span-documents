# Database Docker Compose

`docker-compose.yml` in the `span-database` repository. Change the `volumes:` path for your server.

```yaml
services:
  postgres:
    image: pgvector/pgvector:pg13
    container_name: span-postgres
    restart: always
    environment:
      POSTGRES_USER: root
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?set in .env}
      POSTGRES_DB: lakedistrict
    ports:
      - "127.0.0.1:5432:5432"
    volumes:
      - /srv/span/postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U root -d lakedistrict"]
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - span-network

networks:
  span-network:
    name: span-network
    driver: bridge
```
