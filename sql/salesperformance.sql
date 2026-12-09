SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_books_sold,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM Orders;