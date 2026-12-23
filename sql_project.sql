DROP DATABASE IF EXISTS ecommerce_sales_analytics;
CREATE DATABASE ecommerce_sales_analytics;
USE ecommerce_sales_analytics;

-- ---------- TABLES ---------

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50),
  city VARCHAR(50)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(60),
  category VARCHAR(30),
  price INT
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  status VARCHAR(20),
  payment_method VARCHAR(25),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  item_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ---------- DATA ----------

INSERT INTO customers VALUES
(1, 'Nivetha', 'Chennai'),
(2, 'Kavitha', 'Tiruvannamalai'),
(3, 'Ramesh', 'Madurai'),
(4, 'Sangeetha', 'Trichy'),
(5, 'Dinesh', 'Coimbatore'),
(6, 'Pavithra', 'Chennai'),
(7, 'Harish', 'Salem'),
(8, 'Janani', 'Vellore'),
(9, 'Mohan', 'Tiruvannamalai'),
(10, 'Bhuvana', 'Chennai'),
(11, 'Sathya', 'Erode'),
(12, 'Kumar', 'Madurai');

INSERT INTO products VALUES
(1, 'Kanchipuram Saree', 'Fashion', 4500),
(2, 'Cotton Kurti', 'Fashion', 650),
(3, 'Filter Coffee Powder', 'Grocery', 320),
(4, 'Idli Rice 5kg', 'Grocery', 380),
(5, 'Mobile Cover', 'Electronics', 199),
(6, 'Bluetooth Speaker', 'Electronics', 1499),
(7, 'Brass Lamp', 'Home', 850),
(8, 'Steel Lunch Box', 'Home', 550),
(9, 'Tamil Novel', 'Books', 250),
(10, 'Python Programming Book', 'Books', 599),
(11, 'Jasmine Hair Oil', 'Beauty', 180),
(12, 'Face Cream', 'Beauty', 299);

INSERT INTO orders VALUES
(1, 1, '2026-01-08', 'Delivered', 'UPI'),
(2, 2, '2026-01-15', 'Delivered', 'Cash on Delivery'),
(3, 3, '2026-01-27', 'Delivered', 'Card'),
(4, 4, '2026-02-03', 'Delivered', 'UPI'),
(5, 5, '2026-02-11', 'Cancelled', 'Card'),
(6, 6, '2026-02-20', 'Delivered', 'UPI'),
(7, 7, '2026-03-02', 'Delivered', 'Cash on Delivery'),
(8, 8, '2026-03-09', 'Delivered', 'UPI'),
(9, 1, '2026-03-18', 'Delivered', 'Card'),
(10, 9, '2026-03-29', 'Delivered', 'Cash on Delivery'),
(11, 10, '2026-04-04', 'Delivered', 'UPI'),
(12, 11, '2026-04-13', 'Pending', 'Card'),
(13, 12, '2026-04-22', 'Delivered', 'UPI'),
(14, 2, '2026-05-01', 'Delivered', 'UPI'),
(15, 6, '2026-05-10', 'Delivered', 'Card'),
(16, 3, '2026-05-21', 'Delivered', 'Cash on Delivery'),
(17, 1, '2026-06-02', 'Delivered', 'UPI'),
(18, 4, '2026-06-14', 'Cancelled', 'UPI'),
(19, 10, '2026-06-25', 'Delivered', 'Card'),
(20, 8, '2026-07-06', 'Delivered', 'UPI');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), (1, 11, 2),
(2, 3, 2), (2, 4, 1),
(3, 6, 1),
(4, 2, 2), (4, 12, 1),
(5, 7, 1),
(6, 1, 1), (6, 5, 2),
(7, 8, 2), (7, 9, 1),
(8, 10, 1), (8, 9, 2),
(9, 3, 1), (9, 5, 1),
(10, 4, 2), (10, 11, 3),
(11, 2, 1), (11, 6, 1),
(12, 7, 1), (12, 8, 1),
(13, 10, 2),
(14, 3, 3),
(15, 1, 1), (15, 12, 2),
(16, 6, 1), (16, 5, 1),
(17, 2, 2), (17, 3, 1), (17, 11, 1),
(18, 8, 1),
(19, 7, 2), (19, 9, 1),
(20, 10, 1), (20, 4, 1);

-- ---------- QUERIES ----------

-- 1. All customers
SELECT * FROM customers;

-- 2. Customers who live in Chennai
SELECT * FROM customers WHERE city = 'Chennai';

-- 3. Products with price more than 500
SELECT product_name, category, price
FROM products
WHERE price > 500
ORDER BY price DESC;

-- 4. How many products in each category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- 5. Orders count by status
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 6. How many orders each customer placed
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;

-- 7. Full order details (customer + product + quantity + amount)
SELECT o.order_id, c.customer_name, p.product_name,
       oi.quantity, (oi.quantity * p.price) AS amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id;

-- 8. Total revenue (only delivered orders)
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- 9. Month wise revenue
SELECT MONTH(o.order_date) AS month_no,
       SUM(oi.quantity * p.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY MONTH(o.order_date)
ORDER BY month_no;

-- 10. Top 5 selling products
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 11. Category wise sales
SELECT p.category, SUM(oi.quantity * p.price) AS sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY sales DESC;

-- 12. Which payment method is used most
SELECT payment_method, COUNT(*) AS times_used
FROM orders
GROUP BY payment_method
ORDER BY times_used DESC;

-- 13. Top 5 customers by spending
SELECT c.customer_name, SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 14. City wise revenue
SELECT c.city, SUM(oi.quantity * p.price) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.city
ORDER BY revenue DESC;

-- 15. Products costing more than the average price (subquery)
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- ---------- VIEW ----------

CREATE VIEW order_summary_view AS
SELECT o.order_id, c.customer_name, o.order_date, o.status,
       SUM(oi.quantity * p.price) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, c.customer_name, o.order_date, o.status;

SELECT * FROM order_summary_view;
