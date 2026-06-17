SELECT
pct.product_category_name_english AS category,
AVG(DATEDIFF(day, oo.order_purchase_timestamp, oo.order_delivered_customer_date)) AS avg_delivery_time
FROM
olist_orders oo
JOIN olist_order_items ooi ON oo.order_id = ooi.order_id
JOIN olist_products op ON ooi.product_id = op.product_id
JOIN product_category_translation pct ON op.product_category_name = pct.product_category_name
WHERE oo.order_status = 'delivered' 
AND oo.order_delivered_customer_date IS NOT NULL
GROUP BY pct.product_category_name_english
ORDER BY avg_delivery_time DESC