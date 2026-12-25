CREATE DATABASE retail_inventory_set3;

USE retail_inventory_set3;

SHOW TABLES;

USE retail_inventory_set3;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE = InnoDB;


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    CHECK (price > 0),
    CHECK (stock >= 0)
) ENGINE = InnoDB;


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    payment_status ENUM('PENDING', 'PAID', 'FAILED')
        NOT NULL DEFAULT 'PENDING',

    order_status ENUM('RESERVED', 'CONFIRMED', 'CANCELLED')
        NOT NULL DEFAULT 'RESERVED',

    total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,

    CHECK (total_amount >= 0)
) ENGINE = InnoDB;


CREATE TABLE order_lines (
    order_line_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
        

    UNIQUE (order_id, product_id),

    CHECK (quantity > 0),
    CHECK (unit_price > 0)
) ENGINE = InnoDB;

SHOW TABLES;


USE retail_inventory_set3;

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Home Appliances');

INSERT INTO products
(category_id, product_name, price, stock)
VALUES
(1, 'Laptop', 55000.00, 20),
(1, 'Smartphone', 25000.00, 50),
(1, 'Headphones', 2000.00, 10),
(1, 'Smartwatch', 5000.00, 30),

(2, 'T-Shirt', 800.00, 100),
(2, 'Jeans', 1500.00, 40),
(2, 'Jacket', 3000.00, 15),
(2, 'Shoes', 2500.00, 60),

(3, 'Mixer', 3500.00, 25),
(3, 'Microwave', 12000.00, 8),
(3, 'Electric Kettle', 1800.00, 45),
(3, 'Vacuum Cleaner', 8000.00, 12);

INSERT INTO orders
(customer_name, order_date, payment_status,
 order_status, total_amount)
VALUES
('Arun', '2026-09-05', 'PAID', 'CONFIRMED', 0),
('Priya', '2026-09-15', 'PAID', 'CONFIRMED', 0),
('Rahul', '2026-09-25', 'PAID', 'CONFIRMED', 0),

('Divya', '2026-10-05', 'PAID', 'CONFIRMED', 0),
('Karthik', '2026-10-15', 'PAID', 'CONFIRMED', 0),
('Sneha', '2026-10-25', 'PAID', 'CONFIRMED', 0),

('Vijay', '2026-11-05', 'PAID', 'CONFIRMED', 0),
('Meena', '2026-11-15', 'PAID', 'CONFIRMED', 0),
('Ajay', '2026-11-25', 'PAID', 'CONFIRMED', 0);

INSERT INTO order_lines
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 2, 55000.00),
(1, 2, 5, 25000.00),
(1, 3, 8, 2000.00),
(1, 4, 3, 5000.00),

(2, 5, 10, 800.00),
(2, 6, 6, 1500.00),
(2, 7, 2, 3000.00),
(2, 8, 4, 2500.00),

(3, 9, 4, 3500.00),
(3, 10, 2, 12000.00),
(3, 11, 6, 1800.00),
(3, 12, 3, 8000.00);

INSERT INTO order_lines
(order_id, product_id, quantity, unit_price)
VALUES
(4, 1, 3, 55000.00),
(4, 2, 7, 25000.00),
(4, 3, 10, 2000.00),
(4, 4, 5, 5000.00),

(5, 5, 15, 800.00),
(5, 6, 8, 1500.00),
(5, 7, 4, 3000.00),
(5, 8, 6, 2500.00),

(6, 9, 6, 3500.00),
(6, 10, 3, 12000.00),
(6, 11, 9, 1800.00),
(6, 12, 4, 8000.00);

INSERT INTO order_lines
(order_id, product_id, quantity, unit_price)
VALUES
(7, 1, 4, 55000.00),
(7, 2, 6, 25000.00),
(7, 3, 12, 2000.00),
(7, 4, 7, 5000.00),

(8, 5, 20, 800.00),
(8, 6, 10, 1500.00),
(8, 7, 5, 3000.00),
(8, 8, 8, 2500.00),

(9, 9, 8, 3500.00),
(9, 10, 4, 12000.00),
(9, 11, 12, 1800.00),
(9, 12, 5, 8000.00);

UPDATE orders o
SET total_amount = (
    SELECT SUM(ol.quantity * ol.unit_price)
    FROM order_lines ol
    WHERE ol.order_id = o.order_id
)
WHERE o.order_id BETWEEN 1 AND 9;

SELECT 'categories' AS table_name,
       COUNT(*) AS total_records
FROM categories

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_lines', COUNT(*)
FROM order_lines;

USE retail_inventory_set3;

SELECT product_id, product_name, price, stock
FROM products
WHERE product_id = 1;

DELIMITER $$

CREATE PROCEDURE reserve_stock(
    IN p_customer_name VARCHAR(100),
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_stock INT DEFAULT NULL;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_order_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT stock, price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN

        ROLLBACK;

        SELECT 'Invalid quantity' AS message;

    ELSEIF v_stock IS NULL THEN

        ROLLBACK;

        SELECT 'Product not found' AS message;

    ELSEIF v_stock < p_quantity THEN

        ROLLBACK;

        SELECT 'Insufficient stock - Transaction rolled back'
            AS message;

    ELSE

        UPDATE products
        SET stock = stock - p_quantity
        WHERE product_id = p_product_id;

        INSERT INTO orders
        (customer_name, payment_status,
         order_status, total_amount)
        VALUES
        (p_customer_name, 'PENDING',
         'RESERVED', v_price * p_quantity);

        SET v_order_id = LAST_INSERT_ID();

        INSERT INTO order_lines
        (order_id, product_id, quantity, unit_price)
        VALUES
        (v_order_id, p_product_id, p_quantity, v_price);

        COMMIT;

        SELECT
            'Stock reserved successfully' AS message,
            v_order_id AS order_id;

    END IF;

END $$

DELIMITER ;

CALL reserve_stock('Anitha', 1, 3);

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

SELECT
    o.order_id,
    o.customer_name,
    p.product_name,
    ol.quantity,
    ol.unit_price,
    o.total_amount,
    o.payment_status,
    o.order_status
FROM orders o
JOIN order_lines ol
    ON o.order_id = ol.order_id
JOIN products p
    ON ol.product_id = p.product_id
WHERE o.order_id = 10;

USE retail_inventory_set3;

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_lines
FROM order_lines;

CALL reserve_stock('Rahul', 1, 50);

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_lines
FROM order_lines;

START TRANSACTION;

UPDATE products
SET stock = stock - 2
WHERE product_id = 1
AND stock >= 2;

INSERT INTO orders
(customer_name, payment_status,
 order_status, total_amount)
VALUES
('Rollback_Test', 'PENDING',
 'RESERVED', 110000.00);

SET @test_order_id = LAST_INSERT_ID();

INSERT INTO order_lines
(order_id, product_id, quantity, unit_price)
VALUES
(@test_order_id, 1, 2, 55000.00);

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

SELECT * FROM orders
WHERE order_id = @test_order_id;

SELECT * FROM order_lines
WHERE order_id = @test_order_id;

SELECT
    product_name,
    stock,
    100 AS requested_quantity,
    CASE
        WHEN stock < 100 THEN 'Insufficient stock'
        ELSE 'Stock available'
    END AS validation_result
FROM products
WHERE product_id = 3
FOR UPDATE;

ROLLBACK;

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

SELECT COUNT(*) AS test_order_count
FROM orders
WHERE order_id = @test_order_id;

SELECT COUNT(*) AS test_order_line_count
FROM order_lines
WHERE order_id = @test_order_id;

SELECT
    (SELECT stock FROM products
     WHERE product_id = 1) AS laptop_stock,

    (SELECT COUNT(*) FROM orders
     WHERE order_id = @test_order_id) AS test_order_count,

    (SELECT COUNT(*) FROM order_lines
     WHERE order_id = @test_order_id) AS test_order_line_count;
     
     USE retail_inventory_set3;

DELIMITER $$

CREATE PROCEDURE fail_payment(
    IN p_order_id INT
)
BEGIN
    DECLARE v_payment_status VARCHAR(20) DEFAULT NULL;
    DECLARE v_order_status VARCHAR(20) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT payment_status, order_status
    INTO v_payment_status, v_order_status
    FROM orders
    WHERE order_id = p_order_id
    FOR UPDATE;

    IF v_payment_status = 'PENDING'
       AND v_order_status = 'RESERVED' THEN

        UPDATE products p
        JOIN order_lines ol
            ON p.product_id = ol.product_id
        SET p.stock = p.stock + ol.quantity
        WHERE ol.order_id = p_order_id;

        UPDATE orders
        SET payment_status = 'FAILED',
            order_status = 'CANCELLED'
        WHERE order_id = p_order_id;

        COMMIT;

        SELECT 'Payment failed - Stock restored successfully'
            AS message;

    ELSE

        ROLLBACK;

        SELECT 'Order not found or already processed'
            AS message;

    END IF;

END $$

DELIMITER ;

CALL fail_payment(10);

SELECT
    o.order_id,
    o.customer_name,
    p.product_name,
    ol.quantity AS released_quantity,
    p.stock AS current_stock,
    o.payment_status,
    o.order_status
FROM orders o
JOIN order_lines ol
    ON o.order_id = ol.order_id
JOIN products p
    ON ol.product_id = p.product_id
WHERE o.order_id = 10;

CALL fail_payment(10);

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;

USE retail_inventory_set3;

SELECT
    c.category_name,
    p.product_name,
    p.stock,
    (
        SELECT ROUND(AVG(p2.stock), 2)
        FROM products p2
        WHERE p2.category_id = p.category_id
    ) AS category_avg_stock
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY c.category_name, p.stock;

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products,
    ROUND(AVG(p.stock), 2) AS average_stock
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_name;

USE retail_inventory_set3;

WITH product_sales AS (
    SELECT
        c.category_id,
        c.category_name,
        p.product_id,
        p.product_name,
        SUM(ol.quantity) AS total_units_sold,
        SUM(ol.quantity * ol.unit_price) AS total_sales
    FROM categories c
    JOIN products p
        ON c.category_id = p.category_id
    JOIN order_lines ol
        ON p.product_id = ol.product_id
    JOIN orders o
        ON ol.order_id = o.order_id
    WHERE o.payment_status = 'PAID'
        AND o.order_status = 'CONFIRMED'
    GROUP BY
        c.category_id,
        c.category_name,
        p.product_id,
        p.product_name
),
ranked_products AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY total_sales DESC, product_id
        ) AS sales_rank
    FROM product_sales
)
SELECT
    category_name,
    product_name,
    total_units_sold,
    total_sales,
    sales_rank
FROM ranked_products
WHERE sales_rank <= 3
ORDER BY category_name, sales_rank;

USE retail_inventory_set3;

WITH monthly_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(ol.quantity) AS units_sold,
        SUM(ol.quantity * ol.unit_price) AS monthly_revenue
    FROM products p
    JOIN order_lines ol
        ON p.product_id = ol.product_id
    JOIN orders o
        ON ol.order_id = o.order_id
    WHERE o.payment_status = 'PAID'
        AND o.order_status = 'CONFIRMED'
    GROUP BY
        p.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m')
),
sales_comparison AS (
    SELECT
        *,
        LAG(monthly_revenue) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS previous_month_sales,

        LEAD(monthly_revenue) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS next_month_sales
    FROM monthly_sales
)
SELECT
    product_name,
    sales_month,
    units_sold,
    monthly_revenue,
    previous_month_sales,
    next_month_sales,

    monthly_revenue - previous_month_sales
        AS monthly_change,

    ROUND(
        (monthly_revenue - previous_month_sales)
        * 100.0 / NULLIF(previous_month_sales, 0),
        2
    ) AS growth_percentage

FROM sales_comparison
ORDER BY product_id, sales_month;

USE retail_inventory_set3;

CREATE TABLE acid_innodb_demo (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT
) ENGINE = InnoDB;

CREATE TABLE acid_myisam_demo (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT
) ENGINE = MyISAM;

INSERT INTO acid_innodb_demo
VALUES (1, 'Laptop', 20);

INSERT INTO acid_myisam_demo
VALUES (1, 'Laptop', 20);

SELECT 'InnoDB' AS storage_engine, stock
FROM acid_innodb_demo

UNION ALL

SELECT 'MyISAM', stock
FROM acid_myisam_demo;

START TRANSACTION;

UPDATE acid_innodb_demo
SET stock = stock - 5
WHERE product_id = 1;

UPDATE acid_myisam_demo
SET stock = stock - 5
WHERE product_id = 1;

SELECT 'InnoDB' AS storage_engine, stock
FROM acid_innodb_demo

UNION ALL

SELECT 'MyISAM', stock
FROM acid_myisam_demo;

ROLLBACK;

SELECT 'InnoDB' AS storage_engine, stock
FROM acid_innodb_demo

UNION ALL

SELECT 'MyISAM', stock
FROM acid_myisam_demo;
