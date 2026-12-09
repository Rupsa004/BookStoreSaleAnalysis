SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM Orders
GROUP BY sales_month
ORDER BY monthly_revenue DESC
LIMIT 1;