-- (a) WHERE: stores in Mumbai
SELECT * FROM dark_stores WHERE city = 'Mumbai';

-- (b) DISTINCT: list of clusters
SELECT DISTINCT cluster FROM dark_stores ORDER BY cluster;

-- (c) LIKE: store names starting with Powai
SELECT * FROM dark_stores WHERE store_name LIKE 'Powai%';

-- (d) ORDER BY + LIMIT: five slowest delivered orders; tie-break by order_id
SELECT order_id, delivery_minutes FROM orders
WHERE delivery_minutes IS NOT NULL
ORDER BY delivery_minutes DESC, order_id ASC LIMIT 5;

-- (e) BETWEEN: delivered in 11 to 15 minutes inclusive
SELECT * FROM orders WHERE delivery_minutes BETWEEN 11 AND 15;

-- (f) IS NULL: orders with no delivery time
SELECT * FROM orders WHERE delivery_minutes IS NULL;

-- (g) temporary aliased column: minutes over SLA
SELECT order_id, delivery_minutes, delivery_minutes - 10 AS minutes_over_sla
FROM orders WHERE status = 'Delivered';
