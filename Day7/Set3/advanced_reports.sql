/* =====================================================================
   advanced_reports.sql
   Set 3 - Retail Returns and Refunds
   For MySQL 8 / MariaDB. Safe to re-run: it rebuilds only its own
   database, set3_retail_returns.
   ===================================================================== */

DROP DATABASE IF EXISTS set3_retail_returns;
CREATE DATABASE set3_retail_returns;
USE set3_retail_returns;

/* ---------- SCHEMA ---------- */
CREATE TABLE stores (
    store_id   INT PRIMARY KEY,
    store_name VARCHAR(40) NOT NULL,
    region     VARCHAR(20) NOT NULL
);
CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(40) NOT NULL,
    job_title  VARCHAR(30) NOT NULL,
    store_id   INT,
    manager_id INT,
    FOREIGN KEY (store_id)   REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(40) NOT NULL
);
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(40) NOT NULL,
    category     VARCHAR(20) NOT NULL
);
CREATE TABLE sales (
    sale_id     INT PRIMARY KEY,
    sale_date   DATE NOT NULL,
    store_id    INT NOT NULL,
    customer_id INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (store_id)    REFERENCES stores(store_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);
CREATE TABLE product_returns (
    return_id   INT PRIMARY KEY,
    sale_id     INT NOT NULL,
    return_date DATE NOT NULL,
    quantity    INT NOT NULL CHECK (quantity > 0),
    reason      VARCHAR(30) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id)
);
CREATE TABLE refunds (
    refund_id   INT PRIMARY KEY,
    return_id   INT NULL,          -- NULL = goodwill refund, no return
    refund_date DATE NOT NULL,
    amount      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES product_returns(return_id)
);

/* ---------- SAMPLE DATA ---------- */
INSERT INTO stores VALUES
 (1,'Chennai','South'),(2,'Bengaluru','South'),(3,'Coimbatore','South'),
 (4,'Mumbai','West'),(5,'Pune','West'),(6,'Delhi','North');

INSERT INTO employees VALUES
 (1,'Anita','Retail Head',NULL,NULL),
 (2,'Ravi','Store Manager',1,1),
 (3,'Meena','Store Manager',2,1),
 (4,'John','Store Manager',4,1),
 (5,'Divya','Sales Associate',1,2),
 (6,'Karthik','Sales Associate',2,3),
 (7,'Sara','Sales Associate',4,4);

INSERT INTO customers VALUES
 (1,'Arun'),(2,'Bhavna'),(3,'Charles'),(4,'Deepa'),
 (5,'Elango'),(6,'Farah'),(7,'Gopal'),(8,'Hema');

INSERT INTO products VALUES
 (1,'Laptop','Electronics'),(2,'Headphones','Electronics'),
 (3,'Jeans','Apparel'),(4,'T-Shirt','Apparel'),
 (5,'Mixer','Home'),(6,'Cookware Set','Home'),
 (7,'Table Lamp','Home');

INSERT INTO sales VALUES
 (1,'2026-01-05',1,1,1,2,50000),(2,'2026-01-08',1,2,2,10,2000),
 (3,'2026-01-12',2,3,3,8,1500),(4,'2026-01-20',2,4,4,20,500),
 (5,'2026-02-02',3,5,5,5,3000),(6,'2026-02-10',4,6,1,4,50000),
 (7,'2026-02-15',4,7,2,10,2000),(8,'2026-02-22',5,8,3,6,1500),
 (9,'2026-03-03',5,1,4,30,500),(10,'2026-03-09',6,2,6,10,4000),
 (11,'2026-03-15',1,3,5,10,3000),(12,'2026-03-21',2,4,1,6,50000),
 (13,'2026-04-01',3,5,3,10,1500),(14,'2026-04-11',4,6,6,5,4000),
 (15,'2026-04-19',6,7,4,25,500),(16,'2026-05-05',1,8,2,10,2000),
 (17,'2026-05-09',5,3,7,4,1000);

INSERT INTO product_returns VALUES
 (1,1,'2026-01-15',1,'Defective'),
 (2,2,'2026-01-18',2,'Defective'),
 (3,3,'2026-01-25',2,'Wrong size'),
 (4,4,'2026-01-28',1,'Wrong size'),
 (5,5,'2026-02-12',1,'Damaged'),
 (6,6,'2026-02-18',1,'Defective'),
 (7,7,'2026-02-25',1,'Changed mind'),
 (8,8,'2026-03-02',1,'Wrong size'),
 (9,10,'2026-03-18',1,'Damaged'),
 (10,12,'2026-03-30',1,'Changed mind'),
 (11,13,'2026-04-09',1,'Wrong size'),
 (12,16,'2026-05-12',2,'Defective');

-- Returns 4, 8, 11 and 12 have no refund.
INSERT INTO refunds VALUES
 (1,1,'2026-01-17',50000),(2,2,'2026-01-20',4000),
 (3,3,'2026-01-27',3000),(4,5,'2026-02-14',3000),
 (5,6,'2026-02-20',50000),(6,7,'2026-02-27',2000),
 (7,9,'2026-03-20',4000),(8,10,'2026-04-02',50000),
 (9,NULL,'2026-04-15',500);

/* ---------- HELPER VIEW: refund total per store (0 if none) ----------
   Goodwill refunds have no return, so they belong to no store.        */
CREATE VIEW v_store_refunds AS
SELECT st.store_id, st.store_name, st.region,
       COALESCE(SUM(rf.amount), 0) AS refund_total
FROM stores st
LEFT JOIN sales s            ON s.store_id  = st.store_id
LEFT JOIN product_returns pr ON pr.sale_id  = s.sale_id
LEFT JOIN refunds rf         ON rf.return_id = pr.return_id
GROUP BY st.store_id, st.store_name, st.region;

/* =====================================================================
   TASK 1: TEN BUSINESS QUESTIONS
   ===================================================================== */

-- Q1. Products with a return rate above 10% (returned units / sold units)
WITH sold AS (
    SELECT product_id, SUM(quantity) AS units_sold
    FROM sales GROUP BY product_id
), returned AS (
    SELECT s.product_id, SUM(pr.quantity) AS units_returned
    FROM product_returns pr
    JOIN sales s ON s.sale_id = pr.sale_id
    GROUP BY s.product_id
)
SELECT p.product_name, so.units_sold, r.units_returned,
       ROUND(100.0 * r.units_returned / so.units_sold, 2) AS return_rate_pct
FROM products p
JOIN sold so    ON so.product_id = p.product_id
JOIN returned r ON r.product_id  = p.product_id
WHERE 100.0 * r.units_returned / so.units_sold > 10
ORDER BY return_rate_pct DESC, p.product_name;

-- Q2. Customers with at least one return that has no refund
SELECT c.customer_id, c.customer_name, COUNT(*) AS unrefunded_returns
FROM customers c
JOIN sales s            ON s.customer_id = c.customer_id
JOIN product_returns pr ON pr.sale_id    = s.sale_id
WHERE NOT EXISTS (SELECT 1 FROM refunds rf WHERE rf.return_id = pr.return_id)
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

-- Q3. Top 3 stores by refund value (ties share a rank)
SELECT store_name, region, refund_total, refund_rank
FROM (
    SELECT v.*, DENSE_RANK() OVER (ORDER BY refund_total DESC) AS refund_rank
    FROM v_store_refunds v
) ranked
WHERE refund_rank <= 3
ORDER BY refund_rank, store_name;

-- Q4. Employees and their managers (self join)
SELECT e.emp_name AS employee, e.job_title,
       COALESCE(m.emp_name, '(no manager)') AS manager
FROM employees e
LEFT JOIN employees m ON m.emp_id = e.manager_id
ORDER BY e.emp_id;

-- Q5. Monthly refund value with a running total
SELECT EXTRACT(YEAR FROM refund_date)  AS yr,
       EXTRACT(MONTH FROM refund_date) AS mth,
       SUM(amount) AS month_refund,
       SUM(SUM(amount)) OVER (ORDER BY EXTRACT(YEAR FROM refund_date),
                                       EXTRACT(MONTH FROM refund_date)) AS running_total
FROM refunds
GROUP BY EXTRACT(YEAR FROM refund_date), EXTRACT(MONTH FROM refund_date)
ORDER BY yr, mth;

-- Q6. Most returned product in each category
WITH product_units AS (
    SELECT p.category, p.product_name, SUM(pr.quantity) AS units_returned
    FROM product_returns pr
    JOIN sales s    ON s.sale_id    = pr.sale_id
    JOIN products p ON p.product_id = s.product_id
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, units_returned
FROM (
    SELECT pu.*, RANK() OVER (PARTITION BY category
                              ORDER BY units_returned DESC) AS rnk
    FROM product_units pu
) x
WHERE rnk = 1
ORDER BY category, product_name;

-- Q7. Return reasons and their share of all returned units
SELECT reason, SUM(quantity) AS units,
       ROUND(100.0 * SUM(quantity) / SUM(SUM(quantity)) OVER (), 2) AS share_pct
FROM product_returns
GROUP BY reason
ORDER BY units DESC, reason;

-- Q8. Customers whose refund total is above the average refunded customer
WITH customer_refunds AS (
    SELECT s.customer_id, SUM(rf.amount) AS total_refund
    FROM refunds rf
    JOIN product_returns pr ON pr.return_id = rf.return_id
    JOIN sales s            ON s.sale_id    = pr.sale_id
    GROUP BY s.customer_id
)
SELECT c.customer_name, cr.total_refund
FROM customer_refunds cr
JOIN customers c ON c.customer_id = cr.customer_id
WHERE cr.total_refund > (SELECT AVG(total_refund) FROM customer_refunds)
ORDER BY cr.total_refund DESC, c.customer_name;

-- Q9. Products that were sold but never returned
SELECT p.product_id, p.product_name
FROM products p
WHERE EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.product_id)
  AND NOT EXISTS (SELECT 1 FROM sales s
                  JOIN product_returns pr ON pr.sale_id = s.sale_id
                  WHERE s.product_id = p.product_id)
ORDER BY p.product_id;

-- Q10. Each store's return rate compared with the company rate
WITH returned_per_sale AS (
    SELECT sale_id, SUM(quantity) AS qty
    FROM product_returns GROUP BY sale_id
), store_rate AS (
    SELECT s.store_id,
           100.0 * SUM(COALESCE(r.qty, 0)) / SUM(s.quantity) AS rate
    FROM sales s
    LEFT JOIN returned_per_sale r ON r.sale_id = s.sale_id
    GROUP BY s.store_id
), company AS (
    SELECT 100.0 * SUM(COALESCE(r.qty, 0)) / SUM(s.quantity) AS rate
    FROM sales s
    LEFT JOIN returned_per_sale r ON r.sale_id = s.sale_id
)
SELECT st.store_name,
       ROUND(sr.rate, 2) AS store_rate_pct,
       ROUND(c.rate, 2)  AS company_rate_pct,
       CASE WHEN sr.rate > c.rate THEN 'Above' ELSE 'Not above' END AS position_vs_company
FROM store_rate sr
JOIN stores st ON st.store_id = sr.store_id
CROSS JOIN company c
ORDER BY sr.rate DESC, st.store_name;

/* =====================================================================
   TASK 2: NULL PITFALL WITH NOT IN
   Goal: list returns that have no refund (expected: 4, 8, 11, 12)
   ===================================================================== */

-- 2a. WRONG: returns ZERO rows, because refunds.return_id contains a NULL.
--     x NOT IN (1, 2, NULL) means x<>1 AND x<>2 AND x<>NULL.
--     x<>NULL is UNKNOWN, so the condition can never be TRUE.
SELECT return_id FROM product_returns
WHERE return_id NOT IN (SELECT return_id FROM refunds)
ORDER BY return_id;

-- 2b. CORRECT: NOT EXISTS is not affected by the NULL
SELECT pr.return_id FROM product_returns pr
WHERE NOT EXISTS (SELECT 1 FROM refunds rf WHERE rf.return_id = pr.return_id)
ORDER BY pr.return_id;

/* =====================================================================
   TASK 3: ANY AND ALL, each store against OTHER stores in its region
   For a region with one store the subquery is empty:
   > ANY is FALSE and > ALL is TRUE.
   ===================================================================== */
SELECT a.region, a.store_name, a.refund_total,
       CASE WHEN a.refund_total > ANY (
                SELECT b.refund_total FROM v_store_refunds b
                WHERE b.region = a.region AND b.store_id <> a.store_id)
            THEN 'Yes' ELSE 'No' END AS higher_than_any,
       CASE WHEN a.refund_total > ALL (
                SELECT b.refund_total FROM v_store_refunds b
                WHERE b.region = a.region AND b.store_id <> a.store_id)
            THEN 'Yes' ELSE 'No' END AS higher_than_all,
       (SELECT COUNT(*) FROM v_store_refunds b
        WHERE b.region = a.region AND b.store_id <> a.store_id) AS other_stores
FROM v_store_refunds a
ORDER BY a.region, a.refund_total DESC, a.store_name;

/* =====================================================================
   TASK 4: TWO NESTED SUBQUERIES
   ===================================================================== */

-- 4a. Customers who bought a product that someone returned as 'Defective'
SELECT customer_name FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM sales
    WHERE product_id IN (
        SELECT product_id FROM sales
        WHERE sale_id IN (
            SELECT sale_id FROM product_returns WHERE reason = 'Defective')))
ORDER BY customer_name;
/* Result (6 rows): Arun, Bhavna, Deepa, Farah, Gopal, Hema */

-- 4b. Stores whose refund total is above the average store refund total
SELECT store_name, refund_total
FROM v_store_refunds
WHERE refund_total > (
    SELECT AVG(t.refund_total)
    FROM (SELECT refund_total FROM v_store_refunds) t)
ORDER BY refund_total DESC, store_name;
/* Result (3 rows): Chennai 54000.00, Bengaluru 53000.00, Mumbai 52000.00 */
