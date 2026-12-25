CREATE DATABASE bank_funds_transfer;

USE bank_funds_transfer;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    account_status ENUM('ACTIVE', 'INACTIVE', 'BLOCKED')
        NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (balance >= 0)
) ENGINE = InnoDB;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_type ENUM('DEBIT', 'CREDIT', 'FEE') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    balance_before DECIMAL(15,2) NOT NULL,
    balance_after DECIMAL(15,2) NOT NULL,
    description VARCHAR(255),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CHECK (amount > 0)
) ENGINE = InnoDB;

INSERT INTO accounts
(account_holder, balance, account_status)
VALUES
('Arun', 50000.00, 'ACTIVE'),
('Priya', 30000.00, 'ACTIVE'),
('Kumar', 500.00, 'ACTIVE'),
('Divya', 15000.00, 'INACTIVE'),
('Rahul', 20000.00, 'BLOCKED');

SELECT * FROM accounts;

SHOW TABLES;

SHOW TABLE STATUS
WHERE Name IN ('accounts', 'transactions');
SELECT * FROM transactions;
