SELECT TOP 20
os.seller_id,
ROUND(
AVG(CAST(oor.review_score AS FLOAT)), 2) AS avg_seller_review_score
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
JOIN olist_order_reviews oor ON oo.order_id = oor.order_id
WHERE oo.order_status NOT IN ('cancelled', 'unavailable')
GROUP BY os.seller_id
HAVING COUNT(oor.review_id) >= 10
ORDEr BY avg_seller_review_score