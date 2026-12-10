CREATE DATABASE E_Commerce;
USE E_Commerce;
CREATE TABLE orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(50) NOT NULL,
product_name VARCHAR(50) NOT NULL,
category VARCHAR(30) NOT NULL,
quantity INT CHECK (quantity>0),
price DECIMAL(10,2) CHECK (price>0),
order_date DATE);

INSERT INTO orders
(customer_name, product_name, category, quantity, price, order_date)
VALUES
('Arun', 'Laptop', 'Electronics', 2, 45000, '2024-01-10'),
('Priya', 'Keyboard', 'Electronics', 3, 1500, '2024-01-15'),
( 'Ravi', 'Office Chair', 'Furniture', 2, 8000, '2024-02-05'),
( 'Divya', 'Smartphone', 'Electronics', 2, 25000, '2024-02-20'),
( 'Karthik', 'Study Table', 'Furniture', 3, 12000, '2024-03-12'),
( 'Meena', 'Notebook', 'Stationery', 10, 100, '2024-03-18'),
( 'Suresh', 'Headphones', 'Electronics', 4, 3000, '2024-01-25'),
( 'Nisha', 'Bookshelf', 'Furniture', 2, 7000, '2024-02-28'),
( 'Vignesh', 'Printer', 'Electronics', 1, 18000, '2024-03-22'),
( 'Kumar', 'Pen Set', 'Stationery', 20, 50, '2024-03-25');


SELECT * FROM orders;
SELECT LOWER(customer_name) AS result from orders;
SELECT LEFT(product_name,3) AS result FROM orders;
SELECT order_id ,quantity * price AS Total_Amount FROM orders;
SELECT product_name ,SUM(quantity*price) AS Total_Amount FROM orders GROUP BY product_name;
SELECT category ,SUM(quantity*price) AS Total_Amount FROM orders GROUP BY category HAVING Total_Amount >50000;
SELECT MONTH(order_date) AS Order_month,COUNT(*) AS Total_orders FROM orders GROUP BY Order_month;
SELECT product_name ,price FROM orders ORDER BY price DESC LIMIT 1;

