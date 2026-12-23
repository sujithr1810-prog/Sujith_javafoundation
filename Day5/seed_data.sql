-- Run after schema.sql
USE HospitalDB;
GO

/* INSERT */
INSERT INTO Department VALUES (1,'Cardiology'), (2,'Orthopaedics'), (3,'General Medicine'), (4,'Neurology');

INSERT INTO Doctor VALUES
(1,'Dr. Anitha Raman',1), (2,'Dr. Karthik Iyer',2),
(3,'Dr. Meena Sundaram',3), (4,'Dr. Farhan Ali',3);

INSERT INTO Patient VALUES
(1,'Arun Kumar','12 Gandhi Street','Coimbatore','641001'),
(2,'Priya Nair','45 Lake View Road','Coimbatore','641018'),
(3,'Ravi Shankar','7 Temple Road','Erode','638001'),
(4,'Divya Menon','23 Park Avenue','Tiruppur','641601');

-- status is omitted, so it defaults to 'OPEN'
INSERT INTO Visit (visit_id, patient_id, doctor_id, visit_date, diagnosis) VALUES
(1,1,1,'20261105','Hypertension'),
(2,2,3,'20261112','Viral fever'),
(3,3,2,'20261120','Ligament sprain'),
(4,1,3,'20261202','Gastritis'),
(5,4,4,'20261210','Migraine');

INSERT INTO Prescription VALUES
(1,1,'Amlodipine 5 mg','Once daily'),
(2,1,'Paracetamol 500 mg','Thrice daily'),
(2,2,'Cetirizine 10 mg','At night'),
(3,1,'Ibuprofen 400 mg','Twice daily'),
(4,1,'Pantoprazole 40 mg','Before breakfast'),
(5,1,'Naproxen 250 mg','When needed');

INSERT INTO Billing VALUES (1,1,850.00), (2,2,500.00), (3,3,1200.00), (4,4,650.00), (5,5,700.00);
GO

/* UPDATE */
UPDATE Visit SET status = 'CLOSED' WHERE visit_id IN (1,2,3);
UPDATE Patient SET street = '18 Race Course Road' WHERE patient_id = 2;
UPDATE Billing SET bill_amount = 900.00 WHERE visit_id = 1;

/* DELETE: its prescription and bill are removed by ON DELETE CASCADE */
DELETE FROM Visit WHERE visit_id = 5;
GO

/* QUERY 1: patients who visited in a given month */
DECLARE @year INT = 2026, @month INT = 11;
DECLARE @from DATE = DATEFROMPARTS(@year, @month, 1);

SELECT p.patient_id, p.patient_name, v.visit_date, v.diagnosis
FROM Patient p
JOIN Visit v ON v.patient_id = p.patient_id
WHERE v.visit_date >= @from AND v.visit_date < DATEADD(MONTH, 1, @from)
ORDER BY v.visit_date;

/* QUERY 2: doctors by department (includes departments with no doctor) */
SELECT d.dept_name, doc.doctor_name
FROM Department d
LEFT JOIN Doctor doc ON doc.dept_id = d.dept_id
ORDER BY d.dept_name, doc.doctor_name;
GO

/* Constraint test: uncomment to see it rejected
INSERT INTO Billing VALUES (6, 1, -100);
*/
