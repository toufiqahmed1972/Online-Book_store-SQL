CREATE TABLE Books(
		Book_ID INT PRIMARY KEY,
		Title VARCHAR(100),
		Author VARCHAR(100),
		Genre VARCHAR(100),
		Published_Year INT,
		Price NUMERIC(10,2),
		Stock INT
)

CREATE TABLE Customers(
		Customer_ID INT PRIMARY KEY,
		Customer_Name VARCHAR(100),
		Email VARCHAR(100),
		Phone VARCHAR(15),
		City VARCHAR(50),
		Country VARCHAR(150)		
)

CREATE TABLE Orders(
		Order_ID INT PRIMARY KEY,
		Customer_ID INT REFERENCES Customers(Customer_ID),
		Book_ID INT REFERENCES Books(Book_ID),
		Order_Date DATE,
		Quantity INT,
		Total_Amount NUMERIC(10,2)
)

--import data
COPY Books (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:\DA Portfolio Projects\Books Store - SQL\Books.csv'
CSV HEADER;

COPY Customers (Customer_ID, Customer_Name, Email,Phone, City, Country)
FROM 'D:\DA Portfolio Projects\Books Store - SQL\Customers.csv'
CSV HEADER;

COPY Orders (Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'D:\DA Portfolio Projects\Books Store - SQL\Orders.csv'
CSV HEADER;

--------------EDA----------------
--1. retreve all books (Fiction)
SELECT * FROM books
WHERE Genre = 'Fiction';

--2. Books published after 1950
SELECT * FROM books
WHERE published_year > 1950;

--3. Customers from canada
SELECT * FROM Customers
WHERE country = 'Canada'

--4. Orders Places on Nov 2023
SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5. Total Stocks of Book Available
SELECT SUM(stock) AS Available_stocks
FROM books;

--6. Expensive Books
SELECT * FROM BOOKS
ORDER BY price DESC;

--7. Customers order more than 1 quantity
SELECT * FROM orders
WHERE quantity >1;

--8. Total Amt Exceeds $20 orders
SELECT * FROM orders
WHERE total_amount > 20
ORDER BY total_amount ASC;

--9. List all Genre Available
SELECT DiSTINCT genre 
FROM Books;

--10. Lowest Stock Books
SELECT * FROM Books
ORDER BY stock;

--11. Total Revenue
SELECT SUM(total_amount) AS REVENUE
FROM orders;

-----Advanced Queries

--1. Total Books sold each genre
SELECT b.Genre, SUM(o.quantity) AS Total_Books_Sold
FROM books b
JOIN orders o ON o.book_id = b.book_id
GROUP BY b.Genre
ORDER BY Total_Books_Sold DESC;

--2. Average price of books in the 'Fantasy' Genre
SELECT AVG(Price) AS Average_Price
FROM books
WHERE Genre = 'Fantasy';

--3. Customers Who placed atleast 2 orders
SELECT c.Customer_id, c.Customer_Name, COUNT(o.order_id) As Orders_Placed
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_Name
HAVING COUNT(o.order_id) >=2
ORDER BY orders_placed ASC;

--4. Most Frequently Ordered Books
SELECT b.book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY ORDER_COUNT DESC;

--5. Top 5 expensive books of 'fantasy' Genre
SELECT * FROM BOOKS
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 5;

--6. Total Quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY Total_Books_Sold DESC ;

--7. Cities where customers who spent over $30 are located
SELECT DISTINCT c.city, o.total_amount AS Total_Spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.total_amount >30
ORDER BY o.total_amount ASC;

--8. Customers who spent most on orders
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spent DESC;

--9. Calculating stock remaining after fulfilling all orders
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) as ordered_quantity,
	   b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY b.book_id;






