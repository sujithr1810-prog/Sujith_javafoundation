-- Day 9 Set 3: Telecom Low-Balance Follow-up
-- Run once in a fresh schema. Existing databases are not dropped.
CREATE DATABASE IF NOT EXISTS day9_telecom_processing;
USE day9_telecom_processing;
SET @old_safe_updates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;
CREATE TABLE plans (
 plan_id INT PRIMARY KEY, plan_name VARCHAR(80) NOT NULL,
 plan_type ENUM('PREPAID','POSTPAID') NOT NULL, validity_days INT NOT NULL
) ENGINE=InnoDB;
CREATE TABLE subscribers (
 subscriber_id INT PRIMARY KEY, subscriber_name VARCHAR(100) NOT NULL,
 phone VARCHAR(20) NOT NULL, identity_number VARCHAR(40),
 plan_id INT NOT NULL, balance DECIMAL(12,2) NOT NULL,
 validity_end DATE NOT NULL,
 FOREIGN KEY(plan_id) REFERENCES plans(plan_id), CHECK(balance >= 0)
) ENGINE=InnoDB;
CREATE TABLE recharge_history (
 recharge_id INT AUTO_INCREMENT PRIMARY KEY, subscriber_id INT NOT NULL,
 amount DECIMAL(12,2) NOT NULL, recharge_date DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;
CREATE TABLE notifications (
 notification_id INT AUTO_INCREMENT PRIMARY KEY, subscriber_id INT NOT NULL,
 message VARCHAR(200) NOT NULL, created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;
INSERT INTO plans VALUES (1,'Prepaid Basic','PREPAID',28),(2,'Prepaid Plus','PREPAID',84),(3,'Postpaid Standard','POSTPAID',30);
INSERT INTO subscribers VALUES
(1,'Arun','9000000001','ID001',1,25,CURDATE()+INTERVAL 10 DAY),
(2,'Meena','9000000002','ID002',2,40,CURDATE()+INTERVAL 20 DAY),
(3,'Ravi','9000000003','ID003',1,120,CURDATE()+INTERVAL 5 DAY),
(4,'Priya','9000000004','ID004',1,10,CURDATE()-INTERVAL 2 DAY),
(5,'Kumar','9000000005','ID005',3,20,CURDATE()+INTERVAL 15 DAY),
(6,'Anitha','9000000006','ID006',2,50,CURDATE()+INTERVAL 30 DAY);
INSERT INTO recharge_history(subscriber_id,amount) VALUES (1,100),(2,200),(3,150);
CREATE VIEW vw_prepaid_subscribers AS
SELECT s.subscriber_id,s.subscriber_name,p.plan_name,s.balance,s.validity_end
FROM subscribers s JOIN plans p ON s.plan_id=p.plan_id WHERE p.plan_type='PREPAID';
CREATE VIEW vw_recharge_summary AS
SELECT s.subscriber_id,s.subscriber_name,COUNT(r.recharge_id) AS recharge_count,
COALESCE(SUM(r.amount),0) AS total_recharged
FROM subscribers s JOIN plans p ON p.plan_id=s.plan_id
LEFT JOIN recharge_history r ON r.subscriber_id=s.subscriber_id
WHERE p.plan_type='PREPAID' GROUP BY s.subscriber_id,s.subscriber_name;
DELIMITER $$
CREATE PROCEDURE sp_recharge(IN p_subscriber_id INT, IN p_amount DECIMAL(12,2), OUT p_new_balance DECIMAL(12,2))
BEGIN
 DECLARE v_type VARCHAR(20) DEFAULT NULL;
 DECLARE v_days INT;
 DECLARE v_balance DECIMAL(12,2);
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; SET p_new_balance=NULL; RESIGNAL; END;
 SET p_new_balance=NULL;
 START TRANSACTION;
 IF p_amount IS NULL OR p_amount<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Recharge amount must be positive'; END IF;
 SELECT p.plan_type,p.validity_days,s.balance INTO v_type,v_days,v_balance
 FROM subscribers s JOIN plans p ON s.plan_id=p.plan_id WHERE s.subscriber_id=p_subscriber_id FOR UPDATE;
 IF v_type IS NULL OR v_type <> 'PREPAID' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Valid prepaid subscriber required'; END IF;
 UPDATE subscribers SET balance=balance+p_amount,validity_end=DATE_ADD(GREATEST(validity_end,CURDATE()),INTERVAL v_days DAY) WHERE subscriber_id=p_subscriber_id;
 INSERT INTO recharge_history(subscriber_id,amount) VALUES(p_subscriber_id,p_amount);
 SET p_new_balance=v_balance+p_amount;
 COMMIT;
END$$
CREATE FUNCTION fn_validity_days_left(p_validity_end DATE) RETURNS INT
NOT DETERMINISTIC NO SQL
RETURN GREATEST(DATEDIFF(p_validity_end,CURDATE()),0)$$
CREATE PROCEDURE sp_low_balance_cursor(OUT p_count INT)
BEGIN
 DECLARE done INT DEFAULT 0;
 DECLARE v_id INT;
 DECLARE cur CURSOR FOR SELECT s.subscriber_id FROM subscribers s JOIN plans p ON s.plan_id=p.plan_id WHERE p.plan_type='PREPAID' AND s.balance<50;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 SET p_count=0;
 START TRANSACTION;
 OPEN cur;
 read_loop: LOOP
 FETCH cur INTO v_id;
 IF done=1 THEN LEAVE read_loop; END IF;
 INSERT INTO notifications(subscriber_id,message) VALUES(v_id,'Low balance: please recharge');
 SET p_count=p_count+1;
 END LOOP;
 CLOSE cur;
 COMMIT;
END$$
CREATE PROCEDURE sp_low_balance_set_based(OUT p_count INT)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 INSERT INTO notifications(subscriber_id,message)
 SELECT s.subscriber_id,'Low balance: please recharge' FROM subscribers s JOIN plans p ON s.plan_id=p.plan_id WHERE p.plan_type='PREPAID' AND s.balance<50;
 SET p_count=ROW_COUNT();
 COMMIT;
END$$
DELIMITER ;
-- Evidence: views and function
SELECT * FROM vw_prepaid_subscribers;
SELECT * FROM vw_recharge_summary;
SELECT subscriber_id,subscriber_name,validity_end,fn_validity_days_left(validity_end) AS days_left FROM vw_prepaid_subscribers;
-- Evidence: successful recharge (subscriber 3 remains above threshold)
CALL sp_recharge(3,100,@new_balance);
SELECT @new_balance AS new_balance;
SELECT * FROM recharge_history WHERE subscriber_id=3;
-- Evidence: timing comparison on identical eligible subscribers
SET @start_time=NOW(6);
CALL sp_low_balance_cursor(@cursor_count);
SET @cursor_us=TIMESTAMPDIFF(MICROSECOND,@start_time,NOW(6));
SELECT * FROM notifications ORDER BY subscriber_id;
-- Clear only the demonstration notifications before the second test.
DELETE FROM notifications;
SET @start_time=NOW(6);
CALL sp_low_balance_set_based(@set_count);
SET @set_us=TIMESTAMPDIFF(MICROSECOND,@start_time,NOW(6));
SELECT * FROM notifications ORDER BY subscriber_id;
SELECT 'Cursor' AS method,@cursor_count AS rows_processed,@cursor_us AS elapsed_microseconds
UNION ALL SELECT 'Set-based',@set_count,@set_us;
SET SQL_SAFE_UPDATES=@old_safe_updates;
-- Run separately for expected business error evidence (SQLSTATE 45000):
-- CALL sp_recharge(1,-100,@new_balance);
-- CALL sp_recharge(5,100,@new_balance);
