SELECT TOP 10
pct.product_category_name_english AS category,
SUM(ooi.price) AS category_revenue
FROM product_category_translation pct
JOIN olist_products op ON pct.product_category_name = op.product_category_name
JOIN olist_order_items ooi ON op.product_id = ooi.product_id
JOIN olist_orders oo ON ooi.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable', 'cancelled')
GROUP BY pct.product_category_name_english
ORDER BY category_revenue DESC