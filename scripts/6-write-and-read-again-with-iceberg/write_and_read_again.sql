-- Reuse the same table definition from step 5: paimon.demo.cities2
-- Insert additional rows through Paimon, then read the whole table via Iceberg.

INSERT INTO paimon.demo.cities2 VALUES
  ('france', 'paris'),
  ('germany', 'munich'),
  ('usa', 'boston');

SELECT *
FROM ice.demo.cities2
ORDER BY country, name;
