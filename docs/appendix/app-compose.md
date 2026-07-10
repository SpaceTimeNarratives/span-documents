# Application Docker Compose

```yaml
services:
  app:
    build: .
    container_name: span-app
    ports:
      - "8080:8080"
    networks:
      - span-network
    restart: always
    env_file:
      - .env

networks:
  span-network:
    external: true
```
