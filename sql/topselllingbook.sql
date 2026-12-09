USE online_book_store;

SELECT
    b.book_id,
    b.title,
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM Books b
JOIN Orders o
    ON b.book_id = o.book_id
GROUP BY
    b.book_id,
    b.title,
    b.author
ORDER BY total_books_sold DESC
LIMIT 10;