CREATE DATABASE IF NOT EXISTS retail_reports_set1;

USE retail_reports_set1;

DROP TABLE IF EXISTS payments, order_items, orders, products, customers;

SELECT DATABASE();

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    city VARCHAR(30) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(40) NOT NULL,
    category VARCHAR(30) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    paid_date DATE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1,'Arun','Kumar','Coimbatore'),
(2,'Priya','Sharma','Chennai'),
(3,'Karthik','Raja','Coimbatore'),
(4,'Divya','Nair','Kochi'),
(5,'Rahul','Menon','Chennai'),
(6,'Sneha','Iyer','Madurai'),
(7,'Vikram','Das','Kochi');

INSERT INTO products VALUES
(101,'Wireless Mouse','Electronics'),
(102,'Keyboard','Electronics'),
(103,'Headphones','Electronics'),
(104,'Water Bottle','Home'),
(105,'Desk Lamp','Home'),
(106,'Notebook','Stationery'),
(107,'Gel Pen Pack','Stationery');

INSERT INTO orders VALUES
(1001,1,'2026-09-05','Completed'),
(1002,2,'2026-09-12','Completed'),
(1003,1,'2026-09-20','Completed'),
(1004,3,'2026-10-02','Completed'),
(1005,1,'2026-10-15','Completed'),
(1006,4,'2026-10-15','Completed'),
(1007,2,'2026-10-28','Cancelled'),
(1008,1,'2026-11-03','Completed'),
(1009,2,'2026-11-10','Completed'),
(1010,5,'2026-11-10','Completed'),
(1011,2,'2026-11-22','Completed'),
(1012,3,'2026-12-01','Completed');

INSERT INTO order_items VALUES
(1001,101,2,500,NULL),
(1001,106,5,60,NULL),
(1002,103,1,2000,200),
(1003,102,1,1200,NULL),
(1004,104,3,300,NULL),
(1004,107,2,150,NULL),
(1005,105,1,900,100),
(1006,103,2,2000,NULL),
(1007,102,1,1200,NULL),
(1008,106,10,60,50),
(1009,101,1,500,NULL),
(1009,105,2,900,NULL),
(1010,103,1,2000,NULL),
(1010,104,1,300,NULL),
(1011,102,2,1200,150),
(1012,107,4,150,NULL);

INSERT INTO payments VALUES
(1,1001,'2026-09-05'),
(2,1002,'2026-09-14'),
(3,1003,'2026-09-20'),
(4,1004,'2026-10-05'),
(5,1005,'2026-10-15'),
(6,1006,'2026-10-18'),
(7,1008,'2026-11-03'),
(8,1010,'2026-11-11'),
(9,1011,'2026-11-25');

-- Q1. Top 5 products by revenue
SELECT UPPER(p.product_name) AS product,
       ROUND(SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)), 2) AS revenue
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC, product
LIMIT 5;

-- Q2. Month-wise sales
SELECT DATE_FORMAT(o.order_date, '%b %Y') AS sales_month,
       COUNT(DISTINCT o.order_id) AS orders_count,
       ROUND(SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)), 2) AS sales
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m'),
         DATE_FORMAT(o.order_date, '%b %Y')
ORDER BY DATE_FORMAT(o.order_date, '%Y-%m');

-- Q3. Customers with more than three orders (HAVING)
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer,
       COUNT(o.order_id) AS orders_count,
       DATEDIFF('2026-12-24', MAX(o.order_date)) AS days_since_last_order
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3
ORDER BY orders_count DESC, customer;

-- Q4. Average basket value per city
SELECT UPPER(c.city) AS city,
       COUNT(*) AS orders_count,
       ROUND(AVG(b.basket_value), 2) AS avg_basket_value
FROM (
    SELECT o.order_id, o.customer_id,
           SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)) AS basket_value
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY o.order_id, o.customer_id
) AS b
JOIN customers c ON c.customer_id = b.customer_id
GROUP BY c.city
ORDER BY avg_basket_value DESC;

-- Q5. Orders without payment (LEFT JOIN)
SELECT o.order_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer,
       DATE_FORMAT(o.order_date, '%d-%b-%Y') AS ordered_on,
       DATEDIFF('2026-12-24', o.order_date) AS days_pending
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_id IS NULL
  AND o.status <> 'Cancelled'
ORDER BY o.order_date;

-- Q6. Customers with no orders
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer,
       UPPER(c.city) AS city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- Q7. Product-category revenue share
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)), 2) AS revenue,
       ROUND(
           100 * SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0))
           / SUM(SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0))) OVER (),
           2
       ) AS share_pct
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY revenue DESC;

-- Q8. Day with the highest sales (RANK keeps ties)
SELECT DATE_FORMAT(order_date, '%d %M %Y') AS best_day,
       ROUND(sales, 2) AS sales
FROM (
    SELECT o.order_date,
           SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)) AS sales,
           RANK() OVER (
               ORDER BY SUM(oi.quantity * oi.unit_price - COALESCE(oi.discount, 0)) DESC
           ) AS rnk
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY o.order_date
) AS d
WHERE rnk = 1;

-- NULL behaviour demonstration
SELECT COUNT(*) AS count_star,
       COUNT(discount) AS count_discount,
       SUM(discount) AS sum_discount,
       ROUND(AVG(discount), 2) AS avg_discount,
       ROUND(AVG(COALESCE(discount, 0)), 2) AS avg_null_as_zero
FROM order_items;
