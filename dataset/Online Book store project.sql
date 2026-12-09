CREATE DATABASE online_book_store;
USE online_book_store;

SELECT *
FROM Books
WHERE Genre = 'Fiction';

SELECT *
FROM Books
WHERE Published_year > 1950;

SELECT *
FROM Customers
WHERE country = 'Canada';

SELECT *
FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

SELECT SUM(stock) AS Total_Stock
FROM Books;

SELECT *
FROM Books
ORDER BY Price DESC
LIMIT 1;

SELECT *
FROM Orders
WHERE quantity > 1;

SELECT *
FROM Orders
WHERE total_amount > 20;

SELECT DISTINCT genre
FROM Books;

SELECT *
FROM Books
ORDER BY stock
LIMIT 1;

SELECT SUM(total_amount) AS Revenue
FROM Orders;

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.Genre;

SELECT AVG(price) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';

SELECT o.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(o.Order_id) >= 2;

SELECT o.Book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC
LIMIT 1;

SELECT *
FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.author;

SELECT DISTINCT c.city, o.total_amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Spent DESC
LIMIT 1;

SELECT b.book_id, b.title, b.stock,
       COALESCE(SUM(o.quantity), 0) AS Order_Quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Quantity
FROM Books b
LEFT JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;