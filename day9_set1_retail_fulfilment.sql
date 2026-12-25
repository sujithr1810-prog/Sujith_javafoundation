-- Day 9 Set 1: Retail Order Fulfilment
-- Run once in a fresh schema. MySQL 8.0 / 8.4.
CREATE DATABASE IF NOT EXISTS day9_retail_fulfilment;
USE day9_retail_fulfilment;
CREATE TABLE products (
 product_id INT PRIMARY KEY AUTO_INCREMENT,
 product_name VARCHAR(100) NOT NULL,
 supplier VARCHAR(100) NOT NULL,
 cost_price DECIMAL(12,2) NOT NULL CHECK(cost_price >= 0),
 selling_price DECIMAL(12,2) NOT NULL CHECK(selling_price > 0),
 stock INT NOT NULL CHECK(stock >= 0)
) ENGINE=InnoDB;
CREATE TABLE orders (
 order_id INT PRIMARY KEY AUTO_INCREMENT,
 customer_name VARCHAR(100) NOT NULL,
 order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 order_status ENUM('PENDING','FULFILLED','CANCELLED') NOT NULL DEFAULT 'PENDING'
) ENGINE=InnoDB;
CREATE TABLE order_lines (
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL CHECK(quantity > 0),
 unit_price DECIMAL(12,2) NOT NULL,
 PRIMARY KEY(order_id,product_id),
 FOREIGN KEY(order_id) REFERENCES orders(order_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;
CREATE TABLE follow_ups (
 follow_up_id INT PRIMARY KEY AUTO_INCREMENT,
 order_id INT NOT NULL UNIQUE,
 message VARCHAR(200) NOT NULL,
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;
INSERT INTO products(product_name,supplier,cost_price,selling_price,stock) VALUES
('Laptop','Supplier A',42000,55000,20),('Mouse','Supplier B',300,600,5),
('Keyboard','Supplier B',800,1500,8),('Monitor','Supplier C',7000,10000,15),
('Headphones','Supplier C',900,1800,4);
INSERT INTO orders(customer_name,order_date,order_status) VALUES
('Anitha',NOW()-INTERVAL 5 DAY,'PENDING'),('Karthik',NOW()-INTERVAL 7 DAY,'PENDING'),
('Meena',NOW()-INTERVAL 1 DAY,'PENDING'),('Vijay',NOW()-INTERVAL 8 DAY,'FULFILLED');
INSERT INTO order_lines VALUES (1,1,1,55000),(1,2,2,600),(2,3,1,1500),(3,4,1,10000),(4,5,2,1800);
-- views.sql
CREATE VIEW vw_order_summary AS
SELECT o.order_id,o.customer_name,o.order_date,o.order_status,
 SUM(l.quantity*l.unit_price) AS order_total
FROM orders o JOIN order_lines l ON o.order_id=l.order_id
GROUP BY o.order_id,o.customer_name,o.order_date,o.order_status;
CREATE VIEW vw_low_stock AS
SELECT product_id,product_name,stock,selling_price FROM products
WHERE stock < 10 WITH CASCADED CHECK OPTION;
SELECT * FROM vw_order_summary;
SELECT * FROM vw_low_stock;
UPDATE vw_low_stock SET stock=6 WHERE product_id=2;
SELECT * FROM vw_low_stock;
-- procedures.sql
DELIMITER $$
CREATE PROCEDURE sp_place_order(IN p_customer VARCHAR(100), IN p_product INT,
 IN p_quantity INT, OUT p_order_number INT)
BEGIN
 DECLARE v_stock INT DEFAULT NULL;
 DECLARE v_price DECIMAL(12,2);
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN ROLLBACK; SET p_order_number=NULL; RESIGNAL; END;
 SET p_order_number=NULL;
 START TRANSACTION;
 IF p_customer IS NULL OR TRIM(p_customer)='' OR p_quantity IS NULL OR p_quantity<=0 THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid customer or quantity';
 END IF;
 SELECT stock,selling_price INTO v_stock,v_price FROM products WHERE product_id=p_product FOR UPDATE;
 IF v_stock IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Product not found'; END IF;
 IF v_stock<p_quantity THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock'; END IF;
 INSERT INTO orders(customer_name) VALUES(p_customer);
 SET p_order_number=LAST_INSERT_ID();
 INSERT INTO order_lines VALUES(p_order_number,p_product,p_quantity,v_price);
 UPDATE products SET stock=stock-p_quantity WHERE product_id=p_product;
 COMMIT;
END$$
CREATE FUNCTION fn_order_total_with_tax(p_order_id INT,p_tax_percent DECIMAL(5,2))
RETURNS DECIMAL(14,2) READS SQL DATA
BEGIN
 DECLARE v_total DECIMAL(14,2);
 SELECT COALESCE(SUM(quantity*unit_price),0) INTO v_total FROM order_lines WHERE order_id=p_order_id;
 RETURN ROUND(v_total*(1+p_tax_percent/100),2);
END$$
-- Capture expected errors without stopping full script execution.
CREATE PROCEDURE sp_test_business_error()
BEGIN
 DECLARE v_state CHAR(5);
 DECLARE v_message TEXT;
 DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
 BEGIN GET DIAGNOSTICS CONDITION 1 v_state=RETURNED_SQLSTATE,v_message=MESSAGE_TEXT;
 SELECT v_state AS sqlstate_code,v_message AS caller_error; END;
 CALL sp_place_order('Test customer',1,999,@failed_order);
END$$
CREATE PROCEDURE sp_test_check_option()
BEGIN
 DECLARE v_message TEXT;
 DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
 BEGIN GET DIAGNOSTICS CONDITION 1 v_message=MESSAGE_TEXT; SELECT v_message AS check_option_error; END;
 UPDATE vw_low_stock SET stock=20 WHERE product_id=2;
END$$
DELIMITER ;
CALL sp_test_check_option();
CALL sp_place_order('Arun',1,2,@new_order);
SELECT @new_order AS new_order_number;
SELECT * FROM vw_order_summary WHERE order_id=@new_order;
SELECT product_id,product_name,stock FROM products WHERE product_id=1;
CALL sp_test_business_error();
SELECT @failed_order AS failed_order_number;
SELECT order_id,order_total,fn_order_total_with_tax(order_id,18) AS total_with_tax FROM vw_order_summary;
-- cursor.sql
DELIMITER $$
CREATE PROCEDURE sp_pending_followups(OUT p_inserted INT)
BEGIN
 DECLARE done INT DEFAULT 0;
 DECLARE v_order INT;
 DECLARE pending_cursor CURSOR FOR
 SELECT order_id FROM orders WHERE order_status='PENDING' AND order_date<NOW()-INTERVAL 3 DAY;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
 SET p_inserted=0;
 OPEN pending_cursor;
 read_loop: LOOP
 FETCH pending_cursor INTO v_order;
 IF done=1 THEN LEAVE read_loop; END IF;
 INSERT INTO follow_ups(order_id,message)
 SELECT v_order,'Pending order older than three days'
 WHERE NOT EXISTS(SELECT 1 FROM follow_ups WHERE order_id=v_order);
 SET p_inserted=p_inserted+ROW_COUNT();
 END LOOP;
 CLOSE pending_cursor;
END$$
DELIMITER ;
CALL sp_pending_followups(@cursor_count);
SELECT @cursor_count AS cursor_inserted;
SELECT * FROM follow_ups ORDER BY order_id;
CALL sp_pending_followups(@repeat_count);
SELECT @repeat_count AS cursor_repeat_inserted;
-- Reset only demonstration follow-ups for equivalent set-based test.
DELETE FROM follow_ups WHERE follow_up_id>0;
INSERT INTO follow_ups(order_id,message)
SELECT o.order_id,'Pending order older than three days' FROM orders o
WHERE o.order_status='PENDING' AND o.order_date<NOW()-INTERVAL 3 DAY
AND NOT EXISTS(SELECT 1 FROM follow_ups f WHERE f.order_id=o.order_id);
SELECT ROW_COUNT() AS set_based_inserted;
SELECT * FROM follow_ups ORDER BY order_id;
-- Direct caller error (optional: execute separately for red error evidence):
-- CALL sp_place_order('Test customer',1,999,@failed_order);
-- Direct check option error (optional):
-- UPDATE vw_low_stock SET stock=20 WHERE product_id=2;
