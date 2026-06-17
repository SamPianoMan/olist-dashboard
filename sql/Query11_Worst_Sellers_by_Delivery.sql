SELECT TOP 20
os.seller_id,
ROUND(
AVG(DATEDIFF(day, oo.order_purchase_timestamp, oo.order_delivered_customer_date))
, 2) AS delivery_time
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable', 'cancelled')
AND oo.order_delivered_customer_date IS NOT NULL
GROUP BY os.seller_id
ORDER BY delivery_time DESC
