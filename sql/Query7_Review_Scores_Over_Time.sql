--avg review score(4)
SELECT AVG(review_score) FROM olist_order_reviews

--over time
SELECT
YEAR(oo.order_purchase_timestamp) as year,
MONTH(oo.order_purchase_timestamp) as month,
ROUND(
AVG(oor.review_score),2 ) AS monthly_avg_review_score
FROM olist_orders oo
JOIN olist_order_reviews oor ON oo.order_id = oor.order_id
GROUP BY YEAR(oo.order_purchase_timestamp),
MONTH(oo.order_purchase_timestamp)
order by year, month