-- Day 9 Set 2: Insurance Premium Processing
-- Run once in a new database. No existing databases are dropped.
CREATE DATABASE IF NOT EXISTS day9_insurance_processing;
USE day9_insurance_processing;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL,
 email VARCHAR(100), national_id VARCHAR(50)
) ENGINE=InnoDB;
CREATE TABLE policies (
 policy_id INT PRIMARY KEY, customer_id INT NOT NULL,
 base_premium DECIMAL(12,2) NOT NULL, premium DECIMAL(12,2) NOT NULL,
 no_claim_years INT NOT NULL DEFAULT 0, due_date DATE NOT NULL,
 status ENUM('ACTIVE','LAPSED','CANCELLED') NOT NULL,
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;
CREATE TABLE claims (
 claim_id INT PRIMARY KEY, policy_id INT NOT NULL,
 status ENUM('PENDING','APPROVED','REJECTED') NOT NULL,
 FOREIGN KEY(policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;
CREATE TABLE policy_audit (
 audit_id INT AUTO_INCREMENT PRIMARY KEY, policy_id INT NOT NULL,
 action_name VARCHAR(30) NOT NULL, old_premium DECIMAL(12,2),
 new_premium DECIMAL(12,2), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;
INSERT INTO customers VALUES (1,'Arun','arun@example.com','DEMO001'),(2,'Meena','meena@example.com','DEMO002'),(3,'Karthik','karthik@example.com','DEMO003'),(4,'Divya','divya@example.com','DEMO004');
INSERT INTO policies VALUES
(1,1,10000,10000,2,CURDATE()+INTERVAL 10 DAY,'ACTIVE'),
(2,2,12000,12000,1,CURDATE()+INTERVAL 20 DAY,'ACTIVE'),
(3,3,8000,8000,0,CURDATE()-INTERVAL 5 DAY,'ACTIVE'),
(4,4,15000,15000,3,CURDATE()-INTERVAL 10 DAY,'ACTIVE'),
(5,1,9000,9000,4,CURDATE()+INTERVAL 60 DAY,'ACTIVE'),
(6,2,7000,7000,0,CURDATE()-INTERVAL 2 DAY,'CANCELLED');
INSERT INTO claims VALUES (1,2,'PENDING'),(2,1,'REJECTED');

CREATE VIEW vw_policy_due AS
SELECT p.policy_id,c.customer_name,c.email,p.premium,p.due_date,p.status
FROM policies p JOIN customers c ON c.customer_id=p.customer_id
WHERE p.status='ACTIVE' AND p.due_date BETWEEN CURDATE() AND CURDATE()+INTERVAL 30 DAY;

DELIMITER $$
-- Demo business rule: 5% discount per claim-free year, capped at 25%.
CREATE FUNCTION fn_premium_with_no_claim_discount(p_base DECIMAL(12,2),p_years INT)
RETURNS DECIMAL(12,2) DETERMINISTIC NO SQL
BEGIN
 RETURN ROUND(p_base*(1-LEAST(GREATEST(p_years,0)*0.05,0.25)),2);
END$$
CREATE PROCEDURE sp_renew_policy(IN p_id INT)
BEGIN
 DECLARE v_status VARCHAR(20) DEFAULT NULL;
 DECLARE v_base,v_old,v_new DECIMAL(12,2);
 DECLARE v_years INT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 SELECT status,base_premium,premium,no_claim_years INTO v_status,v_base,v_old,v_years
 FROM policies WHERE policy_id=p_id FOR UPDATE;
 IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Policy missing or inactive'; END IF;
 IF EXISTS(SELECT 1 FROM claims WHERE policy_id=p_id AND status='PENDING') THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Pending claim prevents renewal'; END IF;
 SET v_new=fn_premium_with_no_claim_discount(v_base,v_years);
 UPDATE policies SET premium=v_new,due_date=GREATEST(due_date,CURDATE())+INTERVAL 1 MONTH WHERE policy_id=p_id;
 INSERT INTO policy_audit(policy_id,action_name,old_premium,new_premium) VALUES(p_id,'RENEWED',v_old,v_new);
 COMMIT;
END$$
CREATE PROCEDURE sp_lapse_cursor(INOUT p_count INT)
BEGIN
 DECLARE v_done BOOLEAN DEFAULT FALSE;
 DECLARE v_id INT;
 DECLARE cur CURSOR FOR SELECT policy_id FROM policies WHERE status='ACTIVE' AND due_date<CURDATE() FOR UPDATE;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=TRUE;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 SET p_count=COALESCE(p_count,0);
 START TRANSACTION;
 OPEN cur;
 read_loop: LOOP
 FETCH cur INTO v_id;
 IF v_done THEN LEAVE read_loop; END IF;
 UPDATE policies SET status='LAPSED' WHERE policy_id=v_id AND status='ACTIVE';
 IF ROW_COUNT()>0 THEN
 INSERT INTO policy_audit(policy_id,action_name) VALUES(v_id,'LAPSED');
 SET p_count=p_count+1;
 END IF;
 END LOOP;
 CLOSE cur;
 COMMIT;
END$$
CREATE PROCEDURE sp_lapse_set_based(INOUT p_count INT)
BEGIN
 DECLARE v_count INT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 -- Capture affected IDs under row locks before changing status.
 INSERT INTO policy_audit(policy_id,action_name)
 SELECT policy_id,'LAPSED' FROM policies WHERE status='ACTIVE' AND due_date<CURDATE() FOR UPDATE;
 SET v_count=ROW_COUNT();
 UPDATE policies SET status='LAPSED' WHERE status='ACTIVE' AND due_date<CURDATE();
 SET p_count=COALESCE(p_count,0)+v_count;
 COMMIT;
END$$
CREATE PROCEDURE sp_test_renewal_error()
BEGIN
 DECLARE v_state CHAR(5); DECLARE v_message TEXT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN GET DIAGNOSTICS CONDITION 1 v_state=RETURNED_SQLSTATE,v_message=MESSAGE_TEXT;
 SELECT v_state AS sqlstate_code,v_message AS caller_error; END;
 CALL sp_renew_policy(2);
END$$
DELIMITER ;

-- Demonstration queries
SELECT * FROM vw_policy_due;
SELECT policy_id,base_premium,no_claim_years,fn_premium_with_no_claim_discount(base_premium,no_claim_years) AS discounted_premium FROM policies;
CALL sp_renew_policy(1);
SELECT * FROM policies WHERE policy_id=1;
CALL sp_test_renewal_error();
SET @cursor_count=0;
CALL sp_lapse_cursor(@cursor_count);
SELECT @cursor_count AS cursor_processed;
SELECT * FROM policy_audit;
-- Reset only the two seeded demonstration policies for a fair comparison.
START TRANSACTION;
DELETE FROM policy_audit WHERE policy_id IN (3,4) AND action_name='LAPSED';
UPDATE policies SET status='ACTIVE' WHERE policy_id IN (3,4);
COMMIT;
SET @set_count=0;
CALL sp_lapse_set_based(@set_count);
SELECT @set_count AS set_based_processed;
SELECT * FROM policies;
SELECT * FROM policy_audit;
