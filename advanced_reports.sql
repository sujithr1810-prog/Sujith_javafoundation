-- ============================================================
-- Set 1: Logistics Shipment Analysis  (MySQL 8.0+)
-- ============================================================
DROP DATABASE IF EXISTS logistics_db;
CREATE DATABASE logistics_db;
USE logistics_db;

-- ---------- SCHEMA ----------
CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);
CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(50) NOT NULL
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    hub_id INT NOT NULL,
    supervisor_id INT NULL,
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (supervisor_id) REFERENCES employees(emp_id)
);
CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    dest_hub_id INT NOT NULL,
    ship_date DATE NOT NULL,
    promised_date DATE NOT NULL,
    delivered_date DATE NULL,          -- NULL = not yet delivered
    shipping_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
    FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (dest_hub_id) REFERENCES hubs(hub_id)
);
CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT NOT NULL,
    hub_id INT NOT NULL,
    event_type VARCHAR(20) NOT NULL,
    event_time DATETIME NOT NULL,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

-- ---------- SAMPLE DATA ----------
INSERT INTO hubs VALUES
(1,'South Hub','Chennai'), (2,'West Hub','Mumbai'),
(3,'North Hub','Delhi'),   (4,'East Hub','Kolkata');

INSERT INTO carriers VALUES
(1,'BlueDart'), (2,'Delhivery'), (3,'DTDC'), (4,'Ecom Express');

INSERT INTO customers VALUES
(1,'Arun Traders','Chennai'), (2,'Meera Textiles','Mumbai'),
(3,'Kiran Electronics','Delhi'), (4,'Priya Foods','Chennai'),
(5,'Ravi Stores','Kolkata');

INSERT INTO employees VALUES
(1,'Suresh','Regional Manager',1,NULL),
(2,'Lakshmi','Hub Supervisor',1,1),
(3,'Imran','Hub Supervisor',2,1),
(4,'Divya','Dispatcher',1,2),
(5,'John','Dispatcher',2,3);

INSERT INTO shipments VALUES
(101,1,1,2,1,'2026-11-01','2026-11-04','2026-11-04', 450.00),
(102,1,2,1,2,'2026-11-02','2026-11-05','2026-11-10', 700.00),
(103,1,3,1,3,'2026-11-03','2026-11-07','2026-11-08', 900.00),
(104,1,1,1,4,'2026-11-04','2026-11-08','2026-11-08', 850.00),
(105,2,2,2,1,'2026-11-05','2026-11-08','2026-11-12', 500.00),
(106,2,3,1,2,'2026-11-06','2026-11-09','2026-11-09', 650.00),
(107,2,1,2,3,'2026-11-07','2026-11-10','2026-11-11', 800.00),
(108,2,2,3,4,'2026-11-08','2026-11-12','2026-11-18', 950.00),
(109,3,3,3,1,'2026-11-09','2026-11-13','2026-11-16',1100.00),
(110,3,1,3,2,'2026-11-10','2026-11-13','2026-11-13', 600.00),
(111,4,2,2,4,'2026-11-11','2026-11-15',NULL,         750.00);

INSERT INTO delivery_events VALUES
(1,101,2,'PICKED_UP','2026-11-01 09:00:00'),
(2,101,1,'DELIVERED','2026-11-04 15:00:00'),
(3,102,1,'PICKED_UP','2026-11-02 10:00:00'),
(4,102,2,'DELIVERED','2026-11-10 12:00:00'),
(5,103,1,'PICKED_UP','2026-11-03 08:00:00'),
(6,103,3,'DELIVERED','2026-11-08 17:00:00'),
(7,105,2,'PICKED_UP','2026-11-05 11:00:00'),
(8,105,1,'DELIVERED','2026-11-12 14:00:00'),
(9,108,3,'PICKED_UP','2026-11-08 09:30:00'),
(10,108,4,'DELIVERED','2026-11-18 16:30:00'),
(11,111,2,'PICKED_UP','2026-11-11 10:15:00');

-- ============================================================
-- TASK 1: Ten business questions using joins
-- ============================================================

-- Q1. Shipments delayed by more than 2 days, with carrier names
SELECT s.shipment_id, c.carrier_name, s.promised_date, s.delivered_date,
       DATEDIFF(s.delivered_date, s.promised_date) AS delay_days
FROM shipments s
INNER JOIN carriers c ON c.carrier_id = s.carrier_id
WHERE DATEDIFF(s.delivered_date, s.promised_date) > 2
ORDER BY delay_days DESC, s.shipment_id;

-- Q2. Hubs with no outbound shipments
SELECT h.hub_id, h.hub_name, h.city
FROM hubs h
LEFT JOIN shipments s ON s.origin_hub_id = h.hub_id
WHERE s.shipment_id IS NULL;

-- Q3. Employees with their supervisors
SELECT e.emp_name AS employee, e.job_title,
       m.emp_name AS supervisor
FROM employees e
LEFT JOIN employees m ON m.emp_id = e.supervisor_id
ORDER BY e.emp_id;

-- Q4. Shipment count for every customer, including those with none
SELECT c.customer_name, COUNT(s.shipment_id) AS total_shipments
FROM shipments s
RIGHT JOIN customers c ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_shipments DESC, c.customer_name;

-- Q5. Shipment details with customer, origin hub and destination hub
SELECT s.shipment_id, cu.customer_name,
       o.hub_name AS origin, d.hub_name AS destination, s.shipping_cost
FROM shipments s
INNER JOIN customers cu ON cu.customer_id = s.customer_id
INNER JOIN hubs o ON o.hub_id = s.origin_hub_id
INNER JOIN hubs d ON d.hub_id = s.dest_hub_id
ORDER BY s.shipment_id;

-- Q6. Shipments that have no delivery events recorded
SELECT s.shipment_id, s.ship_date, s.delivered_date
FROM shipments s
LEFT JOIN delivery_events e ON e.shipment_id = s.shipment_id
WHERE e.event_id IS NULL
ORDER BY s.shipment_id;

-- Q7. Revenue for every carrier, including unused carriers
SELECT c.carrier_name, COUNT(s.shipment_id) AS shipments_handled,
       COALESCE(SUM(s.shipping_cost), 0) AS total_cost
FROM shipments s
RIGHT JOIN carriers c ON c.carrier_id = s.carrier_id
GROUP BY c.carrier_id, c.carrier_name
ORDER BY total_cost DESC;

-- Q8. Pairs of customers located in the same city
SELECT a.customer_name AS customer_1, b.customer_name AS customer_2, a.city
FROM customers a
INNER JOIN customers b
        ON a.city = b.city AND a.customer_id < b.customer_id;

-- Q9. Delivery event history with hub names
SELECT e.shipment_id, e.event_type, h.hub_name, e.event_time
FROM delivery_events e
INNER JOIN hubs h ON h.hub_id = e.hub_id
ORDER BY e.shipment_id, e.event_time;

-- Q10. Transit time in hours from pickup to delivery
SELECT p.shipment_id, p.event_time AS picked_up, d.event_time AS delivered,
       TIMESTAMPDIFF(HOUR, p.event_time, d.event_time) AS transit_hours
FROM delivery_events p
INNER JOIN delivery_events d
        ON d.shipment_id = p.shipment_id
WHERE p.event_type = 'PICKED_UP' AND d.event_type = 'DELIVERED'
ORDER BY p.shipment_id;

-- ============================================================
-- TASK 2: IN, EXISTS, ANY, ALL
-- "Delay" = delivered_date - promised_date (0 if on time or early).
-- Undelivered shipments are ignored (AVG skips NULL).
-- ============================================================

-- 2A. Customers who shipped to every hub (NOT EXISTS)
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1 FROM shipments s
        WHERE s.customer_id = c.customer_id
          AND s.dest_hub_id = h.hub_id
    )
);

-- 2B. Same question using IN
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE c.customer_id IN (
    SELECT s.customer_id
    FROM shipments s
    GROUP BY s.customer_id
    HAVING COUNT(DISTINCT s.dest_hub_id) = (SELECT COUNT(*) FROM hubs)
);

-- 2C. Carriers whose average delay is above the overall average (= ANY)
SELECT c.carrier_id, c.carrier_name
FROM carriers c
WHERE c.carrier_id = ANY (
    SELECT s.carrier_id
    FROM shipments s
    WHERE s.delivered_date IS NOT NULL
    GROUP BY s.carrier_id
    HAVING AVG(GREATEST(DATEDIFF(s.delivered_date, s.promised_date), 0)) >
        (SELECT AVG(GREATEST(DATEDIFF(delivered_date, promised_date), 0))
         FROM shipments
         WHERE delivered_date IS NOT NULL)
);

-- 2D. Carrier(s) with the worst average delay (ALL)
SELECT c.carrier_name,
       AVG(GREATEST(DATEDIFF(s.delivered_date, s.promised_date), 0)) AS avg_delay
FROM carriers c
INNER JOIN shipments s ON s.carrier_id = c.carrier_id
WHERE s.delivered_date IS NOT NULL
GROUP BY c.carrier_id, c.carrier_name
HAVING avg_delay >= ALL (
    SELECT AVG(GREATEST(DATEDIFF(delivered_date, promised_date), 0))
    FROM shipments
    WHERE delivered_date IS NOT NULL
    GROUP BY carrier_id
);

-- ============================================================
-- TASK 3: Two subqueries (2B and 2C) rewritten as joins
-- ============================================================

-- 3A. Join form of 2B
SELECT c.customer_id, c.customer_name
FROM customers c
INNER JOIN shipments s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT s.dest_hub_id) = (SELECT COUNT(*) FROM hubs);

-- 3B. Join form of 2C
SELECT c.carrier_id, c.carrier_name
FROM carriers c
INNER JOIN shipments s ON s.carrier_id = c.carrier_id
CROSS JOIN (
    SELECT AVG(GREATEST(DATEDIFF(delivered_date, promised_date), 0)) AS avg_delay
    FROM shipments
    WHERE delivered_date IS NOT NULL
) o
WHERE s.delivered_date IS NOT NULL
GROUP BY c.carrier_id, c.carrier_name, o.avg_delay
HAVING AVG(GREATEST(DATEDIFF(s.delivered_date, s.promised_date), 0)) > o.avg_delay;

-- Readability: the IN form (2B) reads closer to the business question than
-- join form 3A. For carriers, 2C is also clearer than 3B, which needs a
-- CROSS JOIN to bring in the overall average.
-- Speed (customer query, 2B vs 3A, MySQL 8.0, 3 runs): about 1.4-5.7 ms for
-- IN and 1.0-6.9 ms for the join. Neither was consistently faster, because
-- the data set is too small. The carrier pair (2C vs 3B) was not timed.

-- Compare execution plans and actual times
EXPLAIN ANALYZE
SELECT c.customer_id, c.customer_name FROM customers c
WHERE c.customer_id IN (
    SELECT s.customer_id FROM shipments s GROUP BY s.customer_id
    HAVING COUNT(DISTINCT s.dest_hub_id) = (SELECT COUNT(*) FROM hubs));

EXPLAIN ANALYZE
SELECT c.customer_id, c.customer_name FROM customers c
INNER JOIN shipments s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT s.dest_hub_id) = (SELECT COUNT(*) FROM hubs);

-- ============================================================
-- TASK 4: Second-highest shipping cost per origin hub
-- Hubs with fewer than two different costs are not listed.
-- ============================================================
SELECT h.hub_name, s.shipment_id, s.shipping_cost AS second_highest_cost
FROM shipments s
INNER JOIN hubs h ON h.hub_id = s.origin_hub_id
WHERE s.shipping_cost = (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.origin_hub_id = s.origin_hub_id
      AND s2.shipping_cost < (
          SELECT MAX(s3.shipping_cost)
          FROM shipments s3
          WHERE s3.origin_hub_id = s.origin_hub_id
      )
)
ORDER BY h.hub_id;
