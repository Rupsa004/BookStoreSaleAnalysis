SELECT
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_revenue,
    ROUND(
        SUM(total_amount) / COUNT(order_id),
        2
    ) AS average_order_value
FROM Orders;