-- Task 3: SQL for Data Analysis
-- Ecommerce sample database
-- Dialect: SQLite (RIGHT JOIN requires SQLite 3.39.0 or newer)

PRAGMA foreign_keys = ON;

-- 1. Create tables
DROP VIEW IF EXISTS ecommerce_sales;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    email TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price REAL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Insert sample data
INSERT INTO customers VALUES
(1, 'Aarav', 'Mumbai', 'aarav@gmail.com'),
(2, 'Priya', 'Pune', 'priya@gmail.com'),
(3, 'Rahul', 'Nashik', 'rahul@gmail.com'),
(4, 'Sneha', 'Mumbai', 'sneha@gmail.com'),
(5, 'Rohan', 'Thane', 'rohan@gmail.com'),
(6, 'Meera', 'Mumbai', 'meera@gmail.com');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Shoes', 'Fashion', 2500),
(104, 'Watch', 'Accessories', 3000),
(105, 'Headphones', 'Electronics', 1500);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-10'),
(1002, 2, 102, 2, '2026-01-12'),
(1003, 3, 103, 1, '2026-01-15'),
(1004, 1, 105, 2, '2026-01-18'),
(1005, 4, 104, 1, '2026-01-20'),
(1006, 5, 102, 1, '2026-01-22'),
(1007, 2, 103, 2, '2026-01-25'),
(1008, 3, 101, 1, '2026-01-28');

-- 3. Basic SELECT, WHERE and ORDER BY
SELECT * FROM customers;

SELECT * FROM customers
WHERE city = 'Mumbai';

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM products
WHERE price > 3000;

-- 4. GROUP BY and aggregate functions
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Total revenue = sum of product price multiplied by quantity
SELECT SUM(p.price * o.quantity) AS total_revenue
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id;

SELECT AVG(price) AS average_price
FROM products;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 1;

-- 5. INNER JOIN
SELECT c.customer_name, o.order_id, o.quantity, o.order_date
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;

SELECT o.order_id, p.product_name, p.price, o.quantity
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id;

-- 6. LEFT JOIN: includes customers who have not ordered
SELECT c.customer_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- 7. RIGHT JOIN: includes all customers (SQLite 3.39.0+)
SELECT c.customer_name, o.order_id
FROM orders AS o
RIGHT JOIN customers AS c
    ON o.customer_id = c.customer_id;

-- Portable equivalent if the online SQLite version does not support RIGHT JOIN:
-- SELECT c.customer_name, o.order_id
-- FROM customers AS c
-- LEFT JOIN orders AS o ON c.customer_id = o.customer_id;

-- 8. Subqueries
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT customer_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

SELECT product_name, price
FROM products
WHERE price = (SELECT MAX(price) FROM products);

-- 9. Create and query a view
CREATE VIEW ecommerce_sales AS
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    (p.price * o.quantity) AS revenue,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN products AS p
    ON o.product_id = p.product_id;

SELECT * FROM ecommerce_sales;

SELECT category, SUM(revenue) AS total_revenue
FROM ecommerce_sales
GROUP BY category;

-- 10. Indexes for commonly joined/searched columns
CREATE INDEX IF NOT EXISTS idx_orders_customer_id
ON orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_orders_product_id
ON orders(product_id);

CREATE INDEX IF NOT EXISTS idx_customers_city
ON customers(city);

-- Verify indexes
PRAGMA index_list('orders');
PRAGMA index_list('customers');

-- Optional query-plan inspection to study index usage
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer_id = 1;

-- 11. Quick validation counts
SELECT COUNT(*) AS customer_count FROM customers; -- 6
SELECT COUNT(*) AS product_count FROM products;   -- 5
SELECT COUNT(*) AS order_count FROM orders;       -- 8
