# SPAN System Administration

SPAN is a Docker-based research application consisting of:

- A Python Flask web application served by Gunicorn (`span-app`)
- PostgreSQL 13 with the `pgvector`, `pg_trgm` and `unaccent` extensions (`span-postgres`), holding the
  `lakedistrict` database
- A data folder with one SQLite file: `users.db` (login accounts)
- Separate application and database Docker stacks connected through a shared Docker network

This site is the **single reference** for deploying, operating, backing up, securing and troubleshooting SPAN.
What the research tools do (their controls, exports and limits) and how the data were derived is documented
in the application itself: **User Guide**, sections 3 (The tools) and 6 (Data and methods), at `/user_guide`.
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
    repository. `users.db` holds personal data. The restricted Holocaust corpus is permanently blocked from
    SPAN and is never part of an application deployment.
