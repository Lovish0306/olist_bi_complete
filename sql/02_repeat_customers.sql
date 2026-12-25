WITH f AS (
 SELECT c.customer_unique_id,COUNT(DISTINCT o.order_id) AS orders
 FROM orders o JOIN customers c USING(customer_id)
 WHERE o.order_status='delivered' GROUP BY 1)
SELECT COUNT(*) AS customers,
 COUNT(*) FILTER(WHERE orders>=2) AS repeat_customers,
 ROUND(100.0*COUNT(*) FILTER(WHERE orders>=2)/COUNT(*),2) AS repeat_rate_pct
FROM f;