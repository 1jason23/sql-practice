SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue
FROM sales
WHERE amount > 100
GROUP BY category
HAVING SUM(amount) > 10000
ORDER BY total_revenue DESC;
