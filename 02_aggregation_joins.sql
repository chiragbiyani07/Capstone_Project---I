-- (a1) Overall Sub-10-Minute Compliance: official <= 10 rule
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2)
       AS overall_compliance_pct
FROM orders;

-- (a2) Alternative strict < 10 rule (comparison only)
SELECT ROUND(COUNT(*) * 100.0 /
       (SELECT COUNT(delivery_minutes) FROM orders), 2)
       AS strict_under_10_pct
FROM orders
WHERE delivery_minutes < 10;

-- (b1) Compliance by city
SELECT ds.city,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
INNER JOIN dark_stores ds ON o.store_id = ds.store_id
WHERE o.status = 'Delivered'
GROUP BY ds.city
ORDER BY ds.city;

-- (b2) Compliance by cluster
SELECT ds.cluster,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
INNER JOIN dark_stores ds ON o.store_id = ds.store_id
WHERE o.status = 'Delivered'
GROUP BY ds.cluster
ORDER BY compliance_pct;

-- (c) Compliance by hour band
SELECT h.band,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
INNER JOIN hour_bands h
  ON STRFTIME('%H', o.order_ts) = h.hour_text
WHERE o.status = 'Delivered'
GROUP BY h.band
ORDER BY compliance_pct;

-- (d) Compliance by category; retain categories with >1000 delivered orders
SELECT category,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2)
       AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct;

-- (e) LEFT JOIN: orders handled per store, including stores with zero orders
SELECT ds.store_id, ds.store_name, ds.cluster,
       COUNT(o.order_id) AS orders_handled
FROM dark_stores ds
LEFT JOIN orders o ON ds.store_id = o.store_id
GROUP BY ds.store_id, ds.store_name, ds.cluster
ORDER BY orders_handled ASC, ds.store_id ASC;
