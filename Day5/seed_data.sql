USE bank_branch_db;

INSERT INTO branch (branch_name, city) VALUES
('RS Puram','Coimbatore'), ('Gandhipuram','Coimbatore'), ('Anna Nagar','Chennai');

INSERT INTO relationship_manager (emp_code, rm_name, branch_id) VALUES
('EMP001','Priya Nair',1), ('EMP002','Arun Kumar',2), ('EMP003','Meena Iyer',3);

INSERT INTO customer (customer_name, phone, address) VALUES
('Karthik Raj','9000000001','12 DB Road, Coimbatore'),
('Divya Sharma','9000000002','45 Cross Cut Road, Coimbatore'),
('Suresh Babu','9000000003','8 Second Avenue, Chennai'),
('Anitha Devi','9000000004','23 Sathy Road, Coimbatore'),
('Vignesh Kumar','9000000005','67 West Club Road, Chennai');

INSERT INTO account (account_number, account_type, balance, opened_date, customer_id, rm_id) VALUES
('100000000001','SAVINGS',   85000.00,'2026-07-15',1,1),
('100000000002','CURRENT',  250000.00,'2026-08-02',2,2),
('100000000003','FIXED',    500000.00,'2026-03-20',3,3),
('100000000004','SAVINGS',   12000.00,'2026-09-10',4,2),
('100000000005','RECURRING', 60000.00,'2026-09-28',5,3),
('100000000006','SAVINGS',  145000.00,'2026-11-05',1,1);
