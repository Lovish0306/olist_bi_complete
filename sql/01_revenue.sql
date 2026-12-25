-- Monthly GMV and order value; delivered orders only
SELECT DATE_TRUNC('month',o.order_purchase_timestamp)::date AS month,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.price)::numeric,2) AS item_gmv_brl,
       ROUND(SUM(i.freight_value)::numeric,2) AS freight_brl,
       ROUND(AVG(i.price)::numeric,2) AS avg_item_price_brl
FROM orders o JOIN order_items i USING(order_id)
WHERE o.order_status='delivered'
GROUP BY 1 ORDER BY 1;