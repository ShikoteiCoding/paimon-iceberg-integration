#!/usr/bin/env bash
set -euo pipefail

mkdir -p /tmp/.ivy2/cache /tmp/.ivy2/jars

/opt/spark/bin/spark-sql \
  --conf spark.jars.ivy=/tmp/.ivy2 \
  --packages org.apache.paimon:paimon-spark-3.5:1.0.1,org.apache.iceberg:iceberg-spark-runtime-3.5_2.12:1.6.1,org.apache.hadoop:hadoop-aws:3.3.4,com.amazonaws:aws-java-sdk-bundle:1.12.262 \
  --conf spark.sql.extensions=org.apache.paimon.spark.extensions.PaimonSparkSessionExtensions,org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions \
  --conf spark.sql.catalog.paimon=org.apache.paimon.spark.SparkCatalog \
  --conf spark.sql.catalog.paimon.type=filesystem \
  --conf spark.sql.catalog.paimon.warehouse=s3a://warehouse/paimon \
  --conf spark.sql.catalog.ice=org.apache.iceberg.spark.SparkCatalog \
  --conf spark.sql.catalog.ice.type=hadoop \
  --conf spark.sql.catalog.ice.warehouse=s3a://warehouse/paimon/iceberg \
  --conf spark.hadoop.fs.s3a.endpoint=http://minio:9000 \
  --conf spark.hadoop.fs.s3a.path.style.access=true \
  --conf spark.hadoop.fs.s3a.access.key=admin \
  --conf spark.hadoop.fs.s3a.secret.key=password123 \
  --conf spark.hadoop.fs.s3a.connection.ssl.enabled=false \
  -f /opt/stack/scripts/6-write-and-read-again-with-iceberg/write_and_read_again.sql
