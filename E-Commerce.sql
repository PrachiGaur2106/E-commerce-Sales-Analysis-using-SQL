CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(50),
    quantity INT,
    price INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1, 'Prachi', 'Delhi'),
(2, 'Amit', 'Mumbai'),
(3, 'Neha', 'Bangalore'),
(4, 'Rahul', 'Delhi'),
(5, 'Simran', 'Pune');

INSERT INTO orders VALUES
(101, 1, '2024-01-10', 2500),
(102, 2, '2024-01-11', 1500),
(103, 1, '2024-01-15', 3000),
(104, 3, '2024-01-20', 2000),
(105, 4, '2024-01-22', 3500),
(106, 5, '2024-01-25', 1200);

INSERT INTO order_items VALUES
(1, 101, 'Laptop', 1, 2500),
(2, 102, 'Mobile', 1, 1500),
(3, 103, 'Laptop', 1, 3000),
(4, 104, 'Tablet', 1, 2000),
(5, 105, 'Laptop', 1, 3500),
(6, 106, 'Headphones', 2, 600);

-- total revenue from order
SELECT SUM(total_amount) AS total_revenue 
FROM orders;

-- Top 3 customers by spending
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- Most sold product
SELECT product_name, SUM(quantity) AS total_qty
FROM order_items
GROUP BY product_name
ORDER BY total_qty DESC
LIMIT 1;

-- Revenue by city
SELECT c.city, SUM(o.total_amount) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- Monthly sales trend
SELECT MONTH(order_date) AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY MONTH(order_date);

-- Customers with more than 1 order
SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

-- Average order value
SELECT AVG(total_amount) AS avg_order_value 
FROM orders;