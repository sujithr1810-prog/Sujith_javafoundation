-- Set 3: Telecom Usage and Billing
-- Database: MySQL 8.0
-- This script creates the database, tables, sample records, and all required reports.
-- Assumed schema because the task sheet does not provide table definitions.

CREATE DATABASE IF NOT EXISTS telecom_billing;
USE telecom_billing;

-- 1. TABLE CREATION
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS call_records;
DROP TABLE IF EXISTS subscribers;
DROP TABLE IF EXISTS plans;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL,
    data_limit_mb DECIMAL(12,2) NOT NULL
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    circle VARCHAR(50) NOT NULL,
    plan_id INT NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    call_date DATETIME NOT NULL,
    duration_minutes DECIMAL(8,2) NOT NULL DEFAULT 0,
    data_used_mb DECIMAL(12,2) NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    invoice_number VARCHAR(30) NOT NULL UNIQUE,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paid_date DATE NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

-- 2. SAMPLE DATA
INSERT INTO plans (plan_id, plan_name, monthly_fee, data_limit_mb) VALUES
(1, 'Basic', 199.00, 5120),
(2, 'Standard', 399.00, 15360),
(3, 'Premium', 699.00, 51200);

INSERT INTO subscribers (subscriber_id, subscriber_name, phone_number, circle, plan_id) VALUES
(101, 'Arun',   '9000000001', 'Chennai',    1),
(102, 'Bala',   '9000000002', 'Coimbatore', 2),
(103, 'Charan', '9000000003', 'Chennai',    3),
(104, 'Divya',  '9000000004', 'Madurai',    2),
(105, 'Ezhil',  '9000000005', 'Coimbatore', 1),
(106, 'Farah',  '9000000006', 'Madurai',    3);

INSERT INTO call_records
(call_id, subscriber_id, call_date, duration_minutes, data_used_mb) VALUES
(1, 101, '2026-11-03 10:00:00', 12, 1200),
(2, 101, '2026-11-18 15:30:00', 18, 1800),
(3, 102, '2026-11-05 09:00:00', 25, 5000),
(4, 102, '2026-12-02 11:00:00', 30, 7000),
(5, 103, '2026-11-10 12:00:00', 40, 30000),
(6, 103, '2026-12-10 14:00:00', 35, 25000),
(7, 104, '2026-11-12 16:00:00', 20, 8000),
(8, 105, '2026-11-20 08:00:00', 10, 900),
(9, 105, '2026-12-15 18:00:00', 15, NULL);
-- Subscriber 106 intentionally has no call_records row.
-- Subscriber 105 has a usage row whose data_used_mb value is NULL.

INSERT INTO invoices
(invoice_id, subscriber_id, invoice_number, invoice_date, due_date, amount, paid_date) VALUES
(1, 101, 'TEL-202611-00001', '2026-11-01', '2026-11-15', 199.00, '2026-11-12'),
(2, 102, 'TEL-202611-00002', '2026-11-01', '2026-11-15', 399.00, NULL),
(3, 103, 'TEL-202611-00003', '2026-11-01', '2026-11-15', 699.00, '2026-11-14'),
(4, 104, 'TEL-202612-00004', '2026-12-01', '2026-12-15', 399.00, NULL),
(5, 105, 'TEL-202612-00005', '2026-12-01', '2026-12-15', 199.00, '2026-12-10'),
(6, 106, 'TEL-202612-00006', '2026-12-01', '2026-12-15', 699.00, NULL);

-- 3. TASK 1: EIGHT REQUIRED REPORT QUERIES

-- Query 1: Total call minutes per plan.
SELECT p.plan_name,
       SUM(cr.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY p.plan_id;

-- Query 2: Subscribers whose total data usage exceeds their plan limit.
SELECT s.subscriber_id, s.subscriber_name, p.plan_name,
       p.data_limit_mb,
       SUM(COALESCE(cr.data_used_mb, 0)) AS total_data_used_mb
FROM subscribers s
JOIN plans p ON p.plan_id = s.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_mb
HAVING SUM(COALESCE(cr.data_used_mb, 0)) > p.data_limit_mb;

-- Query 3: Month-wise invoice revenue.
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS billing_month,
       SUM(amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY billing_month;

-- Query 4: Unpaid invoices overdue by more than 15 days.
SELECT invoice_id, invoice_number, subscriber_id, due_date, amount,
       DATEDIFF(CURDATE(), due_date) AS days_overdue
FROM invoices
WHERE paid_date IS NULL
  AND DATEDIFF(CURDATE(), due_date) > 15
ORDER BY due_date;

-- Query 5: Subscribers with no usage records.
SELECT s.subscriber_id, s.subscriber_name, s.phone_number
FROM subscribers s
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
WHERE cr.call_id IS NULL;

-- Query 6: ARPU (average revenue per user) by circle.
-- Revenue is the sum of invoice amounts; subscriber count includes all subscribers in the circle.
SELECT s.circle,
       SUM(i.amount) / COUNT(DISTINCT s.subscriber_id) AS arpu
FROM subscribers s
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY s.circle;

-- Query 7: Plan popularity (number of subscribers per plan).
SELECT p.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC;

-- Query 8: Top 10 data consumers.
SELECT s.subscriber_id, s.subscriber_name,
       SUM(COALESCE(cr.data_used_mb, 0)) AS total_data_used_mb
FROM subscribers s
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used_mb DESC
LIMIT 10;

-- 4. TASK 2: STRING AND DATE FUNCTIONS

-- Format invoice numbers consistently using date and padded invoice ID.
SELECT invoice_id,
       CONCAT('INV-', DATE_FORMAT(invoice_date, '%Y%m'), '-',
              LPAD(invoice_id, 5, '0')) AS formatted_invoice_number
FROM invoices
ORDER BY invoice_id;

-- Calculate due-date status for each invoice.
SELECT invoice_id, invoice_number, due_date, paid_date,
       CASE
           WHEN paid_date IS NOT NULL THEN 'PAID'
           WHEN CURDATE() > due_date THEN 'OVERDUE'
           ELSE 'NOT YET DUE'
       END AS due_date_status,
       CASE
           WHEN paid_date IS NULL AND CURDATE() > due_date
               THEN DATEDIFF(CURDATE(), due_date)
           ELSE 0
       END AS days_overdue
FROM invoices
ORDER BY invoice_id;

-- 5. TASK 3: EFFECT OF NULL ON SUM AND AVG

-- SUM and AVG ignore NULL values. The COALESCE/IFNULL expressions
-- replace NULL data values with zero before calculating the average.
SELECT s.subscriber_id, s.subscriber_name,
       COUNT(cr.call_id) AS usage_record_count,
       SUM(cr.data_used_mb) AS sum_ignoring_null,
       AVG(cr.data_used_mb) AS avg_ignoring_null,
       IFNULL(SUM(cr.data_used_mb), 0) AS sum_with_ifnull,
       AVG(COALESCE(cr.data_used_mb, 0)) AS avg_with_coalesce
FROM subscribers s
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY s.subscriber_id;

-- 6. TASK 4: REVENUE PER PLAN AND CIRCLE USING JOIN, GROUP BY, AGGREGATE
SELECT p.plan_name, s.circle,
       SUM(i.amount) AS total_revenue,
       COUNT(i.invoice_id) AS invoice_count
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, s.circle;

-- End of Set 3 script.
