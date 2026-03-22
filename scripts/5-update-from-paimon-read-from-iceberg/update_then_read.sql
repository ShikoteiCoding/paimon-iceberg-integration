CREATE NAMESPACE IF NOT EXISTS paimon.demo;

DROP TABLE IF EXISTS paimon.demo.cities2;

-- Create Paimon table WITHOUT Iceberg integration first
CREATE TABLE paimon.demo.cities2 (
  country STRING,
  name STRING
) USING paimon;

-- Insert data
INSERT INTO paimon.demo.cities2 VALUES
  ('usa', 'new york'),
  ('germany', 'berlin'),
  ('usa', 'chicago'),
  ('germany', 'hamburg');

-- Enable Iceberg metadata writer after table creation
ALTER TABLE paimon.demo.cities2
SET TBLPROPERTIES (
  'metadata.iceberg.storage' = 'hadoop-catalog',
  'metadata.iceberg.warehouse' = 's3a://warehouse/paimon/iceberg'
);

-- Read via Iceberg catalog
SELECT *
FROM ice.demo.cities2
WHERE country = 'germany'
ORDER BY name;
