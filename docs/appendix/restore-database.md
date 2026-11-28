# Database Restore

## Custom-format dumps (`.dump`, from the data package)

```bash
for db in lakedistrict holocaust; do      # leave out holocaust unless the restricted corpus is used
  docker exec span-postgres createdb -U root "$db"
  docker exec -i span-postgres pg_restore -U root -d "$db" --no-owner < "$db.dump"
done
```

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
