# Paimon writer + Iceberg reader local stack

Inspiration: https://medium.com/israeli-tech-radar/can-apache-paimon-coexist-with-apache-iceberg-cdc38c6f3487

This setup tests:
1. write data into a Paimon table,
2. let Paimon generate Iceberg metadata,
3. read the same table through an Iceberg catalog.

## Stack
- Spark 3.5.1 client container
- MinIO (S3-compatible storage)
- Paimon Spark runtime
- Iceberg Spark runtime (Hadoop catalog)

## Start services
```bash
docker compose up -d
```

## Use-case scripts (ordered)

### 1) Write to Paimon with Iceberg metadata
Path: `scripts/1-write-to-paimon-with-iceberg-catalog`
- Creates `paimon.demo.orders`
- Enables Iceberg metadata writer on table creation
- Inserts seed rows and reads back from Paimon

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/1-write-to-paimon-with-iceberg-catalog/run.sh
```

### 2) Read Paimon data via Iceberg catalog
Path: `scripts/2-read-paimon-from-iceberg-catalog`
- Reads `ice.demo.orders`
- Verifies cross-catalog visibility of data written in step 1
- Testing "read" only

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/2-read-paimon-from-iceberg-catalog/run.sh
```

### 3) Drop from Paimon catalog
Path: `scripts/3-drop-table`
- Drops `paimon.demo.orders`
- Drops namespace `paimon.demo` if empty

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/3-drop-table/run.sh
```

### 4) Try reading dropped table via Iceberg
Path: `scripts/4-read-dropped-table-from-iceberg`
- Attempts to read `ice.demo.orders` after step 3
- Demonstrates whether Iceberg metadata can still resolve the table
- Conclusion: Table is not immediately readable

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/4-read-dropped-table-from-iceberg/run.sh
```

### 5) Enable Iceberg after table creation
Path: `scripts/5-update-from-paimon-read-from-iceberg`
- Creates `paimon.demo.cities2` without Iceberg integration
- Inserts rows
- Alters table properties to enable Iceberg metadata writer
- Reads filtered rows from `ice.demo.cities2`
- The table is not readable even after ALTER TABLE with iceberg catalog

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/5-update-from-paimon-read-from-iceberg/run.sh
```

### 6) Write again and read full table via Iceberg
Path: `scripts/6-write-and-read-again-with-iceberg`
- Appends more rows to `paimon.demo.cities2`
- Reads the full table from `ice.demo.cities2`
- This time table is readable from iceberg; bug or feature ?

Run:
```bash
docker compose exec spark bash /opt/stack/scripts/6-write-and-read-again-with-iceberg/run.sh
```

## Notes
- Paimon warehouse: `s3a://warehouse/paimon`
- Iceberg warehouse: `s3a://warehouse/paimon/iceberg`
- MinIO console: http://localhost:9001 (admin / password123)

All `run.sh` files are intentionally configured with both Paimon and Iceberg runtimes/catalogs to keep a consistent execution environment across all steps.

If dependency coordinates change for your chosen versions, update package versions in:
- `scripts/*/run.sh`
