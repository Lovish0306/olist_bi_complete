WITH activity AS (
 SELECT DISTINCT c.customer_unique_id,DATE_TRUNC('month',o.order_purchase_timestamp)::date AS activity_month
 FROM orders o JOIN customers c USING(customer_id) WHERE o.order_status='delivered'),
cohorts AS (SELECT customer_unique_id,MIN(activity_month) cohort_month FROM activity GROUP BY 1),
periods AS (SELECT a.customer_unique_id,c.cohort_month,a.activity_month,
 ((EXTRACT(YEAR FROM a.activity_month)-EXTRACT(YEAR FROM c.cohort_month))*12+
  EXTRACT(MONTH FROM a.activity_month)-EXTRACT(MONTH FROM c.cohort_month))::int month_number
 FROM activity a JOIN cohorts c USING(customer_unique_id)),
sizes AS (SELECT cohort_month,COUNT(*) cohort_size FROM cohorts GROUP BY 1)
SELECT p.cohort_month,p.month_number,s.cohort_size,COUNT(DISTINCT p.customer_unique_id) active_customers,
 ROUND(100.0*COUNT(DISTINCT p.customer_unique_id)/s.cohort_size,2) retention_pct
FROM periods p JOIN sizes s USING(cohort_month)
GROUP BY 1,2,3 ORDER BY 1,2;