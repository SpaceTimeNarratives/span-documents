# SPAN System Administration

SPAN is a Docker-based research application consisting of:

- A Python Flask web application served by Gunicorn (`span-app`)
- PostgreSQL 13 with the `pgvector`, `pg_trgm` and `unaccent` extensions (`span-postgres`), holding the
  `lakedistrict` database and, optionally, the restricted `holocaust` database
- A data folder with two SQLite files: `users.db` (login accounts) and `ht.db` (restricted Holocaust data)
- Separate application and database Docker stacks connected through a shared Docker network

This site is the **single reference** for deploying, operating, backing up, securing and troubleshooting SPAN.
The application repository's `docs/DEPLOY.md` is a one-page quick start that points here.

## Primary repositories

- Application: `SpaceTimeNarratives/span`
- Database deployment: `SpaceTimeNarratives/span-database`
- Documentation (this site): `SpaceTimeNarratives/span-documents`

## Start here

New deployment:

1. Review [Prerequisites](prerequisites.md).
2. Deploy the [Database](database-deployment.md).
3. Deploy the [Application](application-deployment.md).
4. Complete [Validation](validation.md).

Existing system issue:

1. Review [Troubleshooting](troubleshooting.md).
2. Check [Decision Trees](decision-trees.md).
3. Use the [Command Reference](appendix/commands.md).

!!! warning
    Production `.env` files, database dumps and the SQLite files must not be committed to any public Git
    repository. `users.db` holds personal data, and the Holocaust data is restricted.
