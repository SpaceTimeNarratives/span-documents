# Security Hardening

## Required controls

- Never commit production `.env` files, database dumps or the SQLite files
- Use a strong database password and a random, fixed `SECRET_KEY`
- Keep PostgreSQL (`5432`) and the app (`8080`) bound to `127.0.0.1`
- Terminate public traffic with HTTPS
- Apply Ubuntu and Docker security updates
- Back up securely and test recovery
- Do not run database web-admin tools (such as pgAdmin) on the public server; use `psql` through
  `docker exec` instead

## Built-in access control

- Every page and API requires a login; only styling, scripts and icons are public.
- Data files under `/static/data`, `/static/json` and `/static/span_analysis` require a
  login. Check after each deployment that `curl -I https://<site>/static/json/Lakes.json` returns `401`.
- The restricted Holocaust corpus is permanently blocked from the application: no page, API or file reads it,
  and `ht.db` must not be placed in the app's data folder.

## Restricted dataset

The closed Holocaust corpus must not be published on GitHub. Use Lancaster GitLab, SFTP, encrypted
institutional storage, or another approved secure transfer method.
