-- Set 3: Hospital Patient Records (Microsoft SQL Server). Run this first.

/* Part A: drop and recreate demonstration on a scratch database */
USE master;
GO
CREATE DATABASE HospitalScratch;
GO
SELECT name, physical_name FROM sys.master_files WHERE database_id = DB_ID('HospitalScratch');
GO
DROP DATABASE HospitalScratch;      -- .mdf and .ldf are deleted
GO
CREATE DATABASE HospitalScratch;    -- new, empty files
GO
SELECT name, physical_name FROM sys.master_files WHERE database_id = DB_ID('HospitalScratch');
GO
DROP DATABASE HospitalScratch;      -- clean up
GO

/* Part B: user-defined database */
CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO

CREATE TABLE Department (
    dept_id    INT          NOT NULL PRIMARY KEY,
    dept_name  VARCHAR(50)  NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    doctor_id    INT          NOT NULL PRIMARY KEY,
    doctor_name  VARCHAR(80)  NOT NULL,
    dept_id      INT          NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Patient (
    patient_id    INT          NOT NULL PRIMARY KEY,
    patient_name  VARCHAR(80)  NOT NULL,
    street        VARCHAR(100) NOT NULL,
    city          VARCHAR(50)  NOT NULL,
    pincode       CHAR(6)      NOT NULL
        CONSTRAINT CK_Patient_Pincode CHECK (pincode LIKE '[0-9][0-9][0-9][0-9][0-9][0-9]')
);

CREATE TABLE Visit (
    visit_id    INT          NOT NULL PRIMARY KEY,
    patient_id  INT          NOT NULL REFERENCES Patient(patient_id),
    doctor_id   INT          NOT NULL REFERENCES Doctor(doctor_id),
    visit_date  DATE         NOT NULL
        CONSTRAINT CK_Visit_Date CHECK (visit_date >= '20000101' AND visit_date <= CAST(GETDATE() AS DATE)),
    diagnosis   VARCHAR(200) NULL,
    status      VARCHAR(10)  NOT NULL
        CONSTRAINT DF_Visit_Status DEFAULT 'OPEN'
        CONSTRAINT CK_Visit_Status CHECK (status IN ('OPEN', 'CLOSED', 'CANCELLED'))
);

CREATE TABLE Prescription (
    visit_id  INT          NOT NULL REFERENCES Visit(visit_id) ON DELETE CASCADE,
    line_no   INT          NOT NULL,
    medicine  VARCHAR(100) NOT NULL,
    dosage    VARCHAR(50)  NOT NULL,
    PRIMARY KEY (visit_id, line_no)
);

CREATE TABLE Bill (
    bill_id      INT           NOT NULL PRIMARY KEY,
    visit_id     INT           NOT NULL UNIQUE REFERENCES Visit(visit_id) ON DELETE CASCADE,
    bill_amount  DECIMAL(10,2) NOT NULL
        CONSTRAINT CK_Bill_Amount CHECK (bill_amount >= 0)
);
GO

/* Part C: rename a table (metadata only, files unchanged) */
EXEC sp_rename 'dbo.Bill', 'Billing';
GO
SELECT name FROM sys.tables ORDER BY name;
GO
