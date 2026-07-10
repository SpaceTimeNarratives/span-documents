# Repository Organization

## Central documentation

```text
SpaceTimeNarratives/span-docs
```

This repository is the primary operational reference.

## Application

```text
SpaceTimeNarratives/span
```

Expected content:

```text
Dockerfile
docker-compose.yml
requirements.txt
config.py
gunicorn-cfg.py
run.py
apps/
.env.example
```

## Database deployment

```text
SpaceTimeNarratives/span-database
```

Expected content:

```text
docker-compose.yml
README.md
restore_database.md
.env.example
.gitignore
```

## Data distribution

PostgreSQL dump files should be distributed separately.

Recommended formats:

- `.sql`
- `.sql.gz`

Restricted Holocaust data must be transferred only through an approved secure institutional method.
