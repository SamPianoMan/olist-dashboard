SELECT
os.seller_state,
AVG(DATEDIFF(day, oo.order_purchase_timestamp, oo.order_delivered_customer_date)) AS avg_delivery_time
FROM
olist_orders oo
JOIN olist_order_items ooi ON oo.order_id = ooi.order_id
JOIN olist_sellers os ON ooi.seller_id = os.seller_id
WHERE oo.order_delivered_customer_date IS NOT NULL
AND oo.order_status = 'delivered'
GROUP BY os.seller_state
ORDER BY avg_delivery_time DESC