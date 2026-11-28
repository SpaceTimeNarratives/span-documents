# Repository Organization

## Documentation (this site)

```text
SpaceTimeNarratives/span-documents
```

## Application

```text
SpaceTimeNarratives/span
```

Main content:

```text
Dockerfile
docker-compose.app.yml   # the app alone, joining span-network (production)
docker-compose.yaml      # app + database together (local development)
requirements.txt
gunicorn-cfg.py
run.py
apps/                    # Flask code; apps/main/tools.py lists the research tools shown in the UI
env.sample               # copy to .env
deploy/make_handoff_package.sh
docs/DEPLOY.md           # one-page quick start
```

## Database deployment

```text
SpaceTimeNarratives/span-database
```

Content:

```text
docker-compose.yml
.env.example
README.md
restore_database.md
.gitignore
```

## Data distribution

Data is never stored in Git. `deploy/make_handoff_package.sh` (in the application repository) builds a
package on the current server:

```text
span-handoff-YYYYMMDD/
  lakedistrict.dump                   # pg_dump custom format (-Fc); restore with pg_restore
  users.db                            # SQLite, login accounts (personal data; only with --with-users)
  SHA256SUMS
```

Check it on arrival with `sha256sum -c SHA256SUMS`.

`--with-restricted` also exports the restricted Holocaust corpus (`holocaust.dump`, `ht.db`) for archive or
approved research use; SPAN never reads it. Restricted data and `users.db` must be transferred only through an
approved secure institutional method.
