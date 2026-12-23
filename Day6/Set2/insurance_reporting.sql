CREATE DATABASE IF NOT EXISTS insurance_reporting;
USE insurance_reporting;

-- Fixed report date so results are repeatable. For live use: SET @as_of = CURDATE();
SET @as_of = DATE('2026-12-24');

-- ===== Schema =====
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    dob DATE
);

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(30)
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_no VARCHAR(20) UNIQUE,
    customer_id INT,
    product_id INT,
    agent_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE premiums (
    premium_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT,
    paid_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    status VARCHAR(10),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

-- ===== Sample data =====
INSERT INTO customers VALUES
(1,'Arun','Kumar','2002-03-15'),
(2,'Divya','Raman','1995-07-20'),
(3,'Karthik','Selvam','1988-11-02'),
(4,'Meena','Iyer','1979-01-25'),
(5,'Suresh','Babu','1965-05-10'),
(6,'Priya','Nair','1958-09-30');

INSERT INTO agents VALUES
(1,'Anitha'),(2,'Bala'),(3,'Charan'),
(4,'Deepa'),(5,'Ezhil'),(6,'Farook');

INSERT INTO products VALUES
(1,'Motor'),(2,'Health'),(3,'Life'),(4,'Home'),(5,'Travel');

INSERT INTO policies VALUES
(1,'POL2026000101',1,1,1,'2026-01-10','2027-01-09','ACTIVE'),
(2,'POL2026000102',2,2,2,'2026-01-18','2027-01-17','ACTIVE'),
(3,'POL2026000103',2,1,1,'2026-03-05','2027-03-04','ACTIVE'),
(4,'POL2026000104',3,3,3,'2026-04-12','2046-04-11','ACTIVE'),
(5,'POL2026000105',3,2,4,'2026-06-01','2027-05-31','ACTIVE'),
(6,'POL2026000106',4,4,5,'2026-07-15','2027-07-14','ACTIVE'),
(7,'POL2026000107',5,2,6,'2026-09-20','2027-09-19','ACTIVE'),
(8,'POL2026000108',6,3,2,'2026-10-03','2036-10-02','ACTIVE'),
(9,'POL2026000109',4,1,3,'2026-01-22','2027-01-21','ACTIVE'),
(10,'POL2025000110',5,1,4,'2025-11-01','2026-10-31','EXPIRED');

INSERT INTO premiums (policy_id,paid_date,amount) VALUES
(1,'2026-01-10',8000),
(2,'2026-01-18',15000),
(3,'2026-03-05',12000),
(4,'2026-04-12',25000),
(5,'2026-06-01',18000),
(6,'2026-07-15',6000),
(7,'2026-09-20',30000),
(8,'2026-10-03',40000),
(9,'2026-01-22',10000),
(10,'2025-11-01',9000);

INSERT INTO claims (policy_id,claim_date,claim_amount,status) VALUES
(1,'2026-05-02',20000,'APPROVED'),
(3,'2026-08-11',9000,'APPROVED'),
(2,'2026-06-09',22000,'APPROVED'),
(5,'2026-10-15',25000,'APPROVED'),
(6,'2026-11-01',2000,'APPROVED'),
(7,'2026-11-20',50000,'REJECTED');

-- ===== Q1. Policies expiring in the next 30 days (masked policy number) =====
-- INNER JOIN: every policy has a customer and a product.
SELECT CONCAT(SUBSTRING(p.policy_no,1,3),'-XXXXXX-',SUBSTRING(p.policy_no,-4)) AS masked_policy_no,
       CONCAT(c.first_name,' ',c.last_name) AS customer,
       pr.product_name,
       p.end_date,
       DATEDIFF(p.end_date,@as_of) AS days_left
FROM policies p
INNER JOIN customers c ON c.customer_id = p.customer_id
INNER JOIN products pr ON pr.product_id = p.product_id
WHERE p.status='ACTIVE'
  AND p.end_date BETWEEN @as_of AND DATE_ADD(@as_of, INTERVAL 30 DAY)
ORDER BY p.end_date;

-- ===== Q2. Premium per product =====
-- LEFT JOIN: keep products that have sold nothing.
SELECT pr.product_name,
       COUNT(DISTINCT p.policy_id) AS policies,
       COALESCE(SUM(pm.amount),0) AS total_premium
FROM products pr
LEFT JOIN policies p ON p.product_id = pr.product_id
LEFT JOIN premiums pm ON pm.policy_id = p.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;

-- ===== Q3. Customers with more than one active policy =====
-- INNER JOIN: only customers who hold policies can qualify.
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS customer,
       COUNT(*) AS active_policies
FROM customers c
INNER JOIN policies p ON p.customer_id = c.customer_id
WHERE p.status='ACTIVE'
  AND p.end_date >= @as_of
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(*) > 1
ORDER BY c.customer_id;

-- ===== Q4a. Claim ratio per product (approved claims / premium) =====
-- Premiums and claims are totalled per policy first, so joining cannot double-count.
-- LEFT JOIN: keep products and policies with no premium or claim.
SELECT pr.product_name,
       COALESCE(SUM(pm.paid),0) AS premium,
       COALESCE(SUM(cl.claimed),0) AS claims,
       ROUND(100*COALESCE(SUM(cl.claimed),0)/NULLIF(SUM(pm.paid),0),2) AS claim_ratio_pct
FROM products pr
LEFT JOIN policies p ON p.product_id = pr.product_id
LEFT JOIN (
    SELECT policy_id, SUM(amount) AS paid
    FROM premiums
    GROUP BY policy_id
) pm ON pm.policy_id = p.policy_id
LEFT JOIN (
    SELECT policy_id, SUM(claim_amount) AS claimed
    FROM claims
    WHERE status='APPROVED'
    GROUP BY policy_id
) cl ON cl.policy_id = p.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY pr.product_id;

-- ===== Q4b. Products with claim ratio above 60% (GROUP BY + HAVING) =====
-- INNER JOIN: a product needs premium to have a ratio. LEFT JOIN: claims are optional.
SELECT pr.product_name,
       ROUND(100*COALESCE(SUM(cl.claimed),0)/SUM(pm.paid),2) AS claim_ratio_pct
FROM products pr
INNER JOIN policies p ON p.product_id = pr.product_id
INNER JOIN (
    SELECT policy_id, SUM(amount) AS paid
    FROM premiums
    GROUP BY policy_id
) pm ON pm.policy_id = p.policy_id
LEFT JOIN (
    SELECT policy_id, SUM(claim_amount) AS claimed
    FROM claims
    WHERE status='APPROVED'
    GROUP BY policy_id
) cl ON cl.policy_id = p.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING SUM(COALESCE(cl.claimed,0)) / SUM(pm.paid) > 0.60
ORDER BY claim_ratio_pct DESC;

-- ===== Q5. Policies without claims (any claim status) =====
-- LEFT JOIN + IS NULL: anti-join that keeps only unmatched policies.
SELECT CONCAT(SUBSTRING(p.policy_no,1,3),'-XXXXXX-',SUBSTRING(p.policy_no,-4)) AS masked_policy_no,
       p.status
FROM policies p
LEFT JOIN claims cl ON cl.policy_id = p.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;

-- ===== Q6. Average premium per policy by age band =====
-- LEFT JOIN from a fixed band list so empty bands still show; INNER JOINs total each policy.
SELECT b.age_band,
       COUNT(x.policy_id) AS policies,
       ROUND(AVG(x.paid),2) AS avg_premium
FROM (
    SELECT 1 AS n, '18-30' AS age_band
    UNION ALL SELECT 2,'31-45'
    UNION ALL SELECT 3,'46-60'
    UNION ALL SELECT 4,'61+'
) b
LEFT JOIN (
    SELECT p.policy_id,
           SUM(pm.amount) AS paid,
           CASE
               WHEN FLOOR(DATEDIFF(@as_of,c.dob)/365.25) <= 30 THEN '18-30'
               WHEN FLOOR(DATEDIFF(@as_of,c.dob)/365.25) <= 45 THEN '31-45'
               WHEN FLOOR(DATEDIFF(@as_of,c.dob)/365.25) <= 60 THEN '46-60'
               ELSE '61+'
           END AS age_band
    FROM policies p
    INNER JOIN customers c ON c.customer_id = p.customer_id
    INNER JOIN premiums pm ON pm.policy_id = p.policy_id
    GROUP BY p.policy_id, c.dob
) x ON x.age_band = b.age_band
GROUP BY b.n, b.age_band
ORDER BY b.n;

-- ===== Q7. Monthly new policies, 2026 =====
-- CROSS JOIN of quarters and months generates a 12-month calendar; LEFT JOIN keeps months with zero.
SELECT CONCAT('2026-', LPAD(q.q*3 + m.m, 2, '0')) AS month,
       COUNT(p.policy_id) AS new_policies
FROM (
    SELECT 0 AS q UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
) q
CROSS JOIN (
    SELECT 1 AS m UNION ALL SELECT 2 UNION ALL SELECT 3
) m
LEFT JOIN policies p
    ON YEAR(p.start_date)=2026
   AND MONTH(p.start_date)=q.q*3+m.m
GROUP BY q.q, m.m
ORDER BY q.q*3+m.m;

-- ===== Q8. Top 5 agents by premium =====
-- INNER JOIN: an agent with no premium cannot rank.
SELECT a.agent_name,
       SUM(pm.amount) AS total_premium
FROM agents a
INNER JOIN policies p ON p.agent_id = a.agent_id
INNER JOIN premiums pm ON pm.policy_id = p.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC, a.agent_name
LIMIT 5;
