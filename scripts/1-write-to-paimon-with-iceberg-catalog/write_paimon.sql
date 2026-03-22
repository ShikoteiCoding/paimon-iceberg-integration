CREATE NAMESPACE IF NOT EXISTS paimon.demo;

DROP TABLE IF EXISTS paimon.demo.orders;

CREATE TABLE IF NOT EXISTS paimon.demo.orders (
  order_id BIGINT,
  customer_id BIGINT,
  amount DECIMAL(10,2),
  event_ts TIMESTAMP
) USING paimon
TBLPROPERTIES (
  'metadata.iceberg.storage'='hadoop-catalog',
  'metadata.iceberg.warehouse'='s3a://warehouse/paimon/iceberg'
);

INSERT INTO paimon.demo.orders VALUES
  (1, 1001, 42.50, current_timestamp()),
  (2, 1002, 99.99, current_timestamp()),
  (3, 1001, 13.37, current_timestamp());

SELECT * FROM paimon.demo.orders ORDER BY order_id;
