SELECT
oor.review_score,
ROUND(
AVG(DATEDIFF(day, oo.order_purchase_timestamp, oo.order_delivered_customer_date))
,2) AS avg_delivery_time
FROM olist_order_reviews oor
JOIN olist_orders oo ON oor.order_id = oo.order_id
WHERE oo.order_delivered_customer_date IS NOT NULL
AND oo.order_status = 'delivered'
GROUP BY oor.review_score
ORDER BY review_score