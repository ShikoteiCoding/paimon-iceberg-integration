-- Attempt to read the table through the Iceberg catalog after it was dropped
-- from the Paimon catalog in step 3.
SELECT *
FROM ice.demo.orders
ORDER BY order_id;
