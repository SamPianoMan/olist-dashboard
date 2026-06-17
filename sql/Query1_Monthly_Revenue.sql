SELECT
YEAR(oo.order_purchase_timestamp) AS year,
MONTH(oo.order_purchase_timestamp) AS month,
SUM(ooi.price) AS product_revenue
FROM olist_orders oo
JOIN olist_order_items ooi ON oo.order_id = ooi.order_id
WHERE oo.order_status NOT IN ('cancelled', 'unavailable')
GROUP BY YEAR(oo.order_purchase_timestamp), MONTH(oo.order_purchase_timestamp)
ORDER BY year, month