WITH worst_del_sellers AS (
SELECT TOP 20
os.seller_id,
AVG(DATEDIFF(day, oo.order_purchase_timestamp, oo.order_delivered_customer_date)) AS delivery_time
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_order_reviews oor ON oot.order_id = oor.order_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable','cancelled')
AND oo.order_delivered_customer_date IS NOT NULL
GROUP BY os.seller_id
ORDER BY delivery_time DESC
),
worst_review_sellers AS(
SELECT TOP 20
os.seller_id,
AVG(CAST(oor.review_score AS FLOAT)) AS avg_score 
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_order_reviews oor ON oot.order_id = oor.order_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable','cancelled')
GROUP BY os.seller_id
ORDEr BY avg_score ASC
),
seller_rev AS(
SELECT TOP 20
os.seller_id,
SUM(oot.price) AS revenue
FROM olist_sellers os
JOIN olist_order_items oot ON os.seller_id = oot.seller_id
JOIN olist_order_reviews oor ON oot.order_id = oor.order_id
JOIN olist_orders oo ON oot.order_id = oo.order_id
WHERE oo.order_status NOT IN ('unavailable','cancelled')
GROUP BY os.seller_id
ORDER BY revenue DESC
)
SELECT wds.seller_id,
wds.delivery_time,
wrs.avg_score,
sr.revenue
FROM worst_del_sellers wds
LEFT JOIN worst_review_sellers wrs ON wds.seller_id = wrs.seller_id
LEFT JOIN seller_rev sr ON wrs.seller_id = sr.seller_id




