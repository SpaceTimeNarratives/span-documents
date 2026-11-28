# Database Restore

## Custom-format dumps (`.dump`, from the data package)

```bash
docker exec span-postgres createdb -U root lakedistrict
docker exec -i span-postgres pg_restore -U root -d lakedistrict --no-owner < lakedistrict.dump
```

SPAN needs only `lakedistrict`. The restricted `holocaust` database is not used by the application; restore
it only on approved research systems, with the same commands.

The dumps include the `CREATE EXTENSION` statements, which need a superuser such as `root`.
`createdb lakedistrict` fails harmlessly if the database already exists (the Compose file creates it).

## Plain SQL (`.sql` or `.sql.gz`)

```bash
docker exec -i span-postgres psql -U root -d lakedistrict < lakedistrict.sql
gunzip -c lakedistrict.sql.gz | docker exec -i span-postgres psql -U root -d lakedistrict
```

## Verify tables

```bash
docker exec span-postgres psql -U root -d lakedistrict -c "\dt"
```
