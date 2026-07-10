# SPAN System Administration

SPAN is a Docker-based research application consisting of:

- A Python Flask web application served by Gunicorn
- PostgreSQL 13
- The `pgvector` PostgreSQL extension
- Optional pgAdmin 4
- Separate application and database Docker stacks connected through a shared Docker network

This site is the **single starting point** for deploying, operating, backing up, securing, and troubleshooting SPAN.

## Primary repositories

- Application: `SpaceTimeNarratives/span`
- Database deployment: `SpaceTimeNarratives/span-database`
- Documentation: `SpaceTimeNarratives/span-docs`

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
    Production `.env` files and PostgreSQL backup files must not be committed to public Git repositories.
