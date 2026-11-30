-- (a1) Overall compliance using <= 10
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS overall_compliance_pct
FROM orders;

-- (a2) Strict < 10 alternative boundary
SELECT ROUND(COUNT(*) * 100.0 /
 (SELECT COUNT(delivery_minutes) FROM orders), 2) AS strict_under_10_pct
FROM orders WHERE delivery_minutes < 10;

-- (b1) Compliance by city
SELECT d.city, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o INNER JOIN dark_stores d ON o.store_id=d.store_id
WHERE o.status='Delivered' GROUP BY d.city ORDER BY d.city;

-- (b2) Compliance by cluster
SELECT d.cluster, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o INNER JOIN dark_stores d ON o.store_id=d.store_id
WHERE o.status='Delivered' GROUP BY d.cluster ORDER BY compliance_pct;

-- (c) Compliance by hour band
SELECT h.band, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o INNER JOIN hour_bands h ON STRFTIME('%H',o.order_ts)=h.hour_text
WHERE o.status='Delivered' GROUP BY h.band ORDER BY compliance_pct;

-- (d) Compliance by category; only categories with >1000 delivered orders
SELECT o.category, COUNT(o.delivery_minutes) AS delivered_orders,
 ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o WHERE o.status='Delivered'
GROUP BY o.category HAVING COUNT(o.delivery_minutes)>1000
ORDER BY compliance_pct;

-- (e) LEFT JOIN preserves stores with zero orders
SELECT d.store_id, d.store_name, COUNT(o.order_id) AS orders_handled
FROM dark_stores d LEFT JOIN orders o ON d.store_id=o.store_id
GROUP BY d.store_id,d.store_name ORDER BY orders_handled ASC,d.store_id;
