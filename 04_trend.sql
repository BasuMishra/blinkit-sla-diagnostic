-- (a) Daily compliance across all 28 days
SELECT order_date, COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla)*100.0/COUNT(delivery_minutes),2) AS compliance_pct
FROM orders WHERE status='Delivered'
GROUP BY order_date ORDER BY order_date;

-- (b) First and last seven-day windows
SELECT 'First 7 days' AS period,
 ROUND(SUM(within_sla)*100.0/COUNT(delivery_minutes),2) AS compliance_pct
FROM orders WHERE order_date BETWEEN '2026-10-05' AND '2026-10-11'
UNION ALL
SELECT 'Last 7 days',
 ROUND(SUM(within_sla)*100.0/COUNT(delivery_minutes),2)
FROM orders WHERE order_date BETWEEN '2026-10-26' AND '2026-11-01';
