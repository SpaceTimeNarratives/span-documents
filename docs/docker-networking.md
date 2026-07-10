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
        PG[span-pgadmin]
    end

    APP --- NET[(span-network)]
    DB --- NET
    PG --- NET
```

## Network creation

The database Compose project should create the network:

```yaml
networks:
  span-network:
    name: span-network
    driver: bridge
```

The application Compose project should consume it as an external network:

```yaml
networks:
  span-network:
    external: true
```

## Database host name

Inside Docker, the application should connect to:

```text
span-postgres
```

Do not use `localhost` for the application-to-database connection.
