SELECT
    (SELECT COUNT(*) FROM Books) AS total_books,
    (SELECT COUNT(*) FROM Customers) AS total_customers,
    (SELECT COUNT(*) FROM Orders) AS total_orders,
    (SELECT SUM(total_amount) FROM Orders) AS total_revenue;