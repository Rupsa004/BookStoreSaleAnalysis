USE online_book_store;

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue,
    SUM(quantity) AS books_sold
FROM Orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;