SELECT
pct.product_category_name_english as category,
ROUND(
AVG(CAST(oor.review_score AS FLOAT)), 2) AS avg_category_score
FROM
olist_order_reviews oor
JOIN olist_orders oo ON oor.order_id = oo.order_id
JOIN olist_order_items ooi ON oo.order_id = ooi.order_id
JOIN olist_products op ON ooi.product_id = op.product_id
JOIN product_category_translation pct ON op.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY avg_category_score 