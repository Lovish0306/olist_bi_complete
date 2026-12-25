-- Inactivity proxy only; dataset has no explicit churn label.
WITH mx AS (SELECT MAX(order_purchase_timestamp) max_date FROM orders WHERE order_status='delivered'),
last_order AS (SELECT c.customer_unique_id,MAX(o.order_purchase_timestamp) last_purchase
 FROM orders o JOIN customers c USING(customer_id) WHERE o.order_status='delivered' GROUP BY 1)
SELECT COUNT(*) customers,
 COUNT(*) FILTER(WHERE last_purchase < max_date-INTERVAL '180 days') inactive_180d,
 ROUND(100.0*COUNT(*) FILTER(WHERE last_purchase < max_date-INTERVAL '180 days')/COUNT(*),2) inactive_pct
FROM last_order CROSS JOIN mx;