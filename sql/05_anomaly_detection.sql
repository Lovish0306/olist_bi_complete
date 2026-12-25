WITH daily AS (
 SELECT o.order_purchase_timestamp::date purchase_date,SUM(i.price) gmv
 FROM orders o JOIN order_items i USING(order_id)
 WHERE o.order_status='delivered' GROUP BY 1),
b AS (SELECT AVG(gmv) mu,STDDEV_POP(gmv) sigma FROM daily)
SELECT d.*,ABS(d.gmv-b.mu)>3*b.sigma AS anomaly_3sd FROM daily d CROSS JOIN b ORDER BY 1;