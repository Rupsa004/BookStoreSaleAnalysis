SELECT
    b.author,
    SUM(o.quantity) AS books_sold,
    SUM(o.total_amount) AS revenue
FROM Books b
JOIN Orders o
    ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY revenue DESC
LIMIT 10;