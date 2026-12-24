-- advanced_reports.sql : Bank Loan Portfolio (MySQL 8)
-- Uses its own database, rebuilt on every run; your other databases are not touched.
DROP DATABASE IF EXISTS set2_loan_reports;
CREATE DATABASE set2_loan_reports;
USE set2_loan_reports;

CREATE TABLE branches  (branch_id INT PRIMARY KEY, branch_name VARCHAR(50));
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50));
CREATE TABLE loans (
  loan_id INT PRIMARY KEY, customer_id INT, branch_id INT,
  amount DECIMAL(12,2), status VARCHAR(10),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id));
-- one row per instalment; paid_date is NULL while unpaid
CREATE TABLE repayments (
  repayment_id INT PRIMARY KEY, loan_id INT, due_date DATE, paid_date DATE, amount DECIMAL(12,2),
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id));
CREATE TABLE guarantors (
  loan_id INT, customer_id INT, PRIMARY KEY (loan_id, customer_id),
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id));

INSERT INTO branches VALUES (1,'Adyar'),(2,'T Nagar'),(3,'Velachery'),(4,'Porur');
INSERT INTO customers VALUES (1,'Asha'),(2,'Bala'),(3,'Charan'),(4,'Divya'),(5,'Ezhil');
INSERT INTO loans VALUES
 (101,1,1,500000,'Active'),(102,1,2,300000,'Active'),(103,2,1,200000,'Active'),
 (104,3,2,900000,'Active'),(105,4,3,150000,'Active');
INSERT INTO repayments VALUES
 (1,101,'2026-11-05','2026-11-04',20000),(2,101,'2026-12-05','2026-12-05',20000),
 (3,103,'2026-07-05',NULL,10000),(4,103,'2026-08-05',NULL,10000),
 (5,103,'2026-09-05',NULL,10000),(6,103,'2026-10-05',NULL,10000),
 (7,104,'2026-08-10','2026-08-10',40000),(8,105,'2026-12-10','2026-12-09',8000);
INSERT INTO guarantors VALUES (101,2),(103,5),(104,1),(105,3);

-- Q1. Loans overdue by more than three instalments
SELECT l.loan_id, c.customer_name, COUNT(*) AS overdue_instalments, SUM(r.amount) AS overdue_amount
FROM loans l
JOIN customers c ON c.customer_id = l.customer_id
JOIN repayments r ON r.loan_id = l.loan_id
WHERE r.paid_date IS NULL AND r.due_date < CURRENT_DATE
GROUP BY l.loan_id, c.customer_name
HAVING COUNT(*) > 3;

-- Q2. Customers with loans in more than one branch
SELECT c.customer_id, c.customer_name, COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
JOIN loans l ON l.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

-- Q3. Guarantors who are also borrowers (self join on loans)
SELECT DISTINCT c.customer_name AS guarantor, own.loan_id AS own_loan, gl.loan_id AS guaranteed_loan
FROM guarantors g
JOIN loans gl  ON gl.loan_id = g.loan_id
JOIN loans own ON own.customer_id = g.customer_id AND own.loan_id <> gl.loan_id
JOIN customers c ON c.customer_id = g.customer_id;

-- Q4. Branches with no loans
SELECT b.branch_id, b.branch_name
FROM branches b
LEFT JOIN loans l ON l.branch_id = b.branch_id
WHERE l.loan_id IS NULL;

-- Q5. Exposure above the branch average (correlated subquery)
-- Exposure = a customer's total loan amount within one branch
SELECT e.branch_id, e.customer_id, e.exposure
FROM (SELECT branch_id, customer_id, SUM(amount) AS exposure
      FROM loans GROUP BY branch_id, customer_id) e
WHERE e.exposure > (SELECT AVG(x.total)
                    FROM (SELECT branch_id, customer_id, SUM(amount) AS total
                          FROM loans GROUP BY branch_id, customer_id) x
                    WHERE x.branch_id = e.branch_id);

-- Q6. The same result using an uncorrelated subquery
SELECT e.branch_id, e.customer_id, e.exposure
FROM (SELECT branch_id, customer_id, SUM(amount) AS exposure
      FROM loans GROUP BY branch_id, customer_id) e
JOIN (SELECT branch_id, AVG(total) AS avg_exposure
      FROM (SELECT branch_id, customer_id, SUM(amount) AS total
            FROM loans GROUP BY branch_id, customer_id) t
      GROUP BY branch_id) a ON a.branch_id = e.branch_id
WHERE e.exposure > a.avg_exposure;

-- Q7. Customers with a loan but no repayment in the last 60 days
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id)
  AND NOT EXISTS (SELECT 1 FROM loans l
                  JOIN repayments r ON r.loan_id = l.loan_id
                  WHERE l.customer_id = c.customer_id
                    AND r.paid_date >= CURRENT_DATE - INTERVAL 60 DAY);

-- Q8. Branches whose highest loan beats the average of all branch maximums
SELECT branch_id, MAX(amount) AS highest_loan
FROM loans
GROUP BY branch_id
HAVING MAX(amount) > (SELECT AVG(branch_max)
                      FROM (SELECT MAX(amount) AS branch_max
                            FROM loans GROUP BY branch_id) m);

-- Q9. Portfolio summary for every branch, including empty ones
SELECT b.branch_name, COUNT(l.loan_id) AS loan_count, COALESCE(SUM(l.amount),0) AS total_lent
FROM branches b
LEFT JOIN loans l ON l.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_lent DESC;

-- Q10. Active loans with no guarantor
SELECT l.loan_id, l.customer_id, l.amount
FROM loans l
WHERE l.status = 'Active'
  AND NOT EXISTS (SELECT 1 FROM guarantors g WHERE g.loan_id = l.loan_id);
