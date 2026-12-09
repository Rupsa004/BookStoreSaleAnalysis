SELECT
    b.book_id,
    b.title,
    b.author,
    b.genre
FROM Books b
LEFT JOIN Orders o
    ON b.book_id = o.book_id
WHERE o.book_id IS NULL;