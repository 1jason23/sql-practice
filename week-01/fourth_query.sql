SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS avg_check
FROM sales
GROUP BY category
HAVING COUNT(*) > 50
ORDER BY total_revenue DESC;
