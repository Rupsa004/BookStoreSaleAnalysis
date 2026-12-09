SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS customers,
    SUM(o.total_amount) AS revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue DESC;