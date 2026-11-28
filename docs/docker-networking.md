# Docker Networking

The application and database communicate through an external Docker network named:

```text
span-network
```

```mermaid
flowchart LR
    subgraph App_Project[Application Compose Project]
        APP[span-app]
    end

    subgraph DB_Project[Database Compose Project]
        DB[span-postgres]
    end

    APP --- NET[(span-network)]
    DB --- NET
```

## Network creation

The database Compose project creates the network:

```yaml
networks:
  span-network:
    name: span-network
    driver: bridge
```

The application Compose project (`docker-compose.app.yml`) uses it as an external network:

```yaml
networks:
  span-network:
    external: true
```

## Database host name

With `SYSTEM_ENVIRONMENT=PROD`, the application connects to the host **`postgres`**, the database
service's name on `span-network`. The container name `span-postgres` also resolves. To use another host,
set `POSTGRES_HOST` in the application's `.env`.

Do not use `localhost` for the application-to-database connection.
