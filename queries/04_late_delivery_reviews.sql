-- Question: did orders delivered after the estimated date get worse reviews?
SELECT
    CASE
        WHEN date(o.order_delivered_customer_date) > date(o.order_estimated_delivery_date)
            THEN 'late'
        ELSE 'on time or early'
    END AS delivery_timing,
    COUNT(DISTINCT o.order_id) AS reviewed_orders,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders AS o
JOIN order_reviews AS r
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_timing
ORDER BY delivery_timing;
