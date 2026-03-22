-- Drop from the Paimon catalog (removes table data + Paimon metadata)
DROP TABLE IF EXISTS paimon.demo.orders;

-- Drop the namespace if empty
DROP NAMESPACE IF EXISTS paimon.demo;
