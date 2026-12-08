SELECT
    product_id,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS avg_check
FROM sales
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 10;
