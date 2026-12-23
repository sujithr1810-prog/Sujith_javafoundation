-- Set 2: Bank Branch Accounts (MySQL 8.0.19+)
-- Warning: this recreates bank_branch_db from scratch
DROP DATABASE IF EXISTS bank_branch_db;
CREATE DATABASE bank_branch_db;
USE bank_branch_db;

CREATE TABLE branch (
    branch_id   INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(60) NOT NULL,
    city        VARCHAR(40) NOT NULL,
    CONSTRAINT uq_branch UNIQUE (branch_name, city)        -- composite candidate key
);

CREATE TABLE relationship_manager (
    rm_id     INT AUTO_INCREMENT PRIMARY KEY,
    emp_code  VARCHAR(10) NOT NULL,
    rm_name   VARCHAR(60) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT uq_rm_emp_code UNIQUE (emp_code),
    CONSTRAINT fk_rm_branch FOREIGN KEY (branch_id) REFERENCES branch(branch_id)
);

CREATE TABLE customer (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(60)  NOT NULL,
    phone         CHAR(10)     NOT NULL,
    address       VARCHAR(150) NOT NULL,
    CONSTRAINT uq_customer_phone UNIQUE (phone)
);

-- Branch is not stored here: account -> rm -> branch (avoids a transitive dependency)
CREATE TABLE account (
    account_id     INT AUTO_INCREMENT PRIMARY KEY,
    account_number CHAR(12)      NOT NULL,
    account_type   VARCHAR(10)   NOT NULL,
    balance        DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    opened_date    DATE          NOT NULL,
    customer_id    INT NOT NULL,
    rm_id          INT NOT NULL,
    CONSTRAINT uq_account_number UNIQUE (account_number),
    CONSTRAINT chk_balance CHECK (balance >= 0),
    CONSTRAINT chk_account_type CHECK (account_type IN ('SAVINGS','CURRENT','FIXED','RECURRING')),
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT fk_account_rm FOREIGN KEY (rm_id) REFERENCES relationship_manager(rm_id)
);
