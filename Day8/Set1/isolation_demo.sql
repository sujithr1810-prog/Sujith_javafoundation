USE bank_funds_transfer;

CREATE TABLE isolation_demo (
    account_id INT PRIMARY KEY,
    balance DECIMAL(15,2) NOT NULL
) ENGINE = InnoDB;

INSERT INTO isolation_demo
VALUES (1, 10000.00);

SELECT * FROM isolation_demo;

SET autocommit = 1;

SELECT @@autocommit AS autocommit_status;

UPDATE isolation_demo
SET balance = balance + 1000
WHERE account_id = 1;

ROLLBACK;

SELECT * FROM isolation_demo;


SET autocommit = 0;

SELECT @@autocommit AS autocommit_status;

UPDATE isolation_demo
SET balance = balance + 1000
WHERE account_id = 1;

SELECT * FROM isolation_demo;

ROLLBACK;

SELECT * FROM isolation_demo;

UPDATE isolation_demo
SET balance = balance + 1000
WHERE account_id = 1;

COMMIT;

SELECT * FROM isolation_demo;

SET autocommit = 1;

USE bank_funds_transfer;

SELECT CONNECTION_ID() AS session_id;

SET autocommit = 1;

UPDATE isolation_demo
SET balance = 10000
WHERE account_id = 1;

SET SESSION TRANSACTION ISOLATION LEVEL
READ COMMITTED;

START TRANSACTION;

SELECT balance AS first_read
FROM isolation_demo
WHERE account_id = 1;

SELECT balance AS second_read
FROM isolation_demo
WHERE account_id = 1;

COMMIT;

UPDATE isolation_demo
SET balance = 10000
WHERE account_id = 1;

SET SESSION TRANSACTION ISOLATION LEVEL
REPEATABLE READ;

START TRANSACTION;

SELECT balance AS first_read
FROM isolation_demo
WHERE account_id = 1;

SELECT balance AS second_read
FROM isolation_demo
WHERE account_id = 1;

COMMIT;

SELECT balance AS after_commit
FROM isolation_demo
WHERE account_id = 1;
