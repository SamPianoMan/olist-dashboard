SELECT
payment_type,
ROUND(
AVG(payment_value), 2) AS average_payment 
FROM olist_order_payments
WHERE payment_type != 'not_defined'
GROUP BY payment_type