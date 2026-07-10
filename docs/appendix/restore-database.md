# Database Restore

## Uncompressed SQL

```bash
docker exec -i span-postgres psql -U root -d lakedistrict < lakedistrict.sql
```

## Compressed SQL

```bash
gunzip -c lakedistrict.sql.gz | docker exec -i span-postgres psql -U root -d lakedistrict
```

## Verify tables

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "\dt"
```

## Verify pgvector

```bash
docker exec -it span-postgres psql -U root -d lakedistrict -c "SELECT extname, extversion FROM pg_extension WHERE extname = 'vector';"
```
