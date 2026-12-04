# Online Bookstore — SQL Exploratory Data Analysis (EDA)

## Project Overview
This SQL project performs Exploratory Data Analysis (EDA) on an **Online Bookstore** relational database using **PostgreSQL (pgAdmin 4)**. It examines book catalog attributes, sales revenue, genre and author demand, customer ordering patterns, geographic distribution, and remaining inventory levels—without a BI dashboard.

---

## Analysis Scope
### Exploratory Data Analysis Areas
- Catalog & Inventory Audit (Books by genre, publication year, price ranking, total stock, and lowest/remaining stock)
- Sales & Revenue Performance (Total revenue, order volume, high-value orders, genre sales, and top-selling authors)
- Customer & Geographic Analysis (Repeat buyers with 2+ orders, top-spending customers, and customer locations)
- Inventory Reconciliation (Remaining stock after fulfilling orders using `LEFT JOIN` and `COALESCE`)

---

## Tools & Technologies
- PostgreSQL / pgAdmin 4
- CSV Datasets (`Books`, `Customers`, `Orders`)
- Relational Schema Design (`PRIMARY KEY`, `FOREIGN KEY`, `NUMERIC`, `DATE`)
- Data Loading (`COPY ... CSV HEADER`)
- SQL Querying (`SELECT`, `WHERE`, `BETWEEN`, `DISTINCT`, `GROUP BY`, `HAVING`, `JOIN`, `LEFT JOIN`, `COALESCE`)

---

## Dataset Used
Online Bookstore Relational Dataset containing three linked tables:
- **Books:** Book ID, Title, Author, Genre, Published Year, Price, Stock
- **Customers:** Customer ID, Customer Name, Email, Phone, City, Country
- **Orders:** Order ID, Customer ID, Book ID, Order Date, Quantity, Total Amount

---

## Author
Toufiq Ahmed
