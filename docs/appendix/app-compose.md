# Application Docker Compose

`docker-compose.app.yml` in the application repository:

```yaml
services:
  app:
    build: .
    image: span-app:slim
    container_name: span-app
    ports:
      - "127.0.0.1:8080:8080"
    environment:
      SPAN_DATA_DIR: /data
    volumes:
      - ${SPAN_DATA_HOST_DIR:-./data}:/data
    env_file: .env
    networks:
      - span-network
    restart: always
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"

networks:
  span-network:
    external: true
```
