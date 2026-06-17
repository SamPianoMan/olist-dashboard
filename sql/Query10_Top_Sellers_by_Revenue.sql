SELECT TOP 20
os.seller_id,
SUM(oot.price) AS seller_revenue
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable', 'cancelled')
GROUP BY os.seller_id
ORDER BY seller_revenue DESC

