SELECT
    title,
    author,
    revenue,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM (
    SELECT
        b.title,
        b.author,
        SUM(o.total_amount) AS revenue
    FROM Books b
    JOIN Orders o
        ON b.book_id = o.book_id
    GROUP BY b.book_id, b.title, b.author
) AS book_sales;