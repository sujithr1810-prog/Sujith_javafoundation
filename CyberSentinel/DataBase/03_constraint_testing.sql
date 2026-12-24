USE CyberSentinelDB;

-- Intentionally insert a duplicate primary key

INSERT INTO Client (ClientID, CompanyName)
VALUES (1, 'Duplicate Company');

-- Intentionally insert a duplicate email

INSERT INTO Analyst (FirstName, LastName, Email)
VALUES ('Test', 'Analyst', 'arun@example.com');

INSERT INTO LogSource
(ClientID, SourceName, SourceType)
VALUES (99999, 'Invalid Source', 'Firewall');

INSERT INTO SecurityEvent
(SourceID, EventType, Severity, RawMessage, OccurredAt)
VALUES
(99999, 'LoginFailed', 'High', 'Invalid source', NOW(6));

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (99999, 1, 'High', NOW(6), 1);

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 99999, 'High', NOW(6), 1);

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 1, 'High', NOW(6), 99999);

START TRANSACTION;

INSERT INTO Client (CompanyName)
VALUES ('Test Company');

SELECT * FROM Client
WHERE ClientID = LAST_INSERT_ID();

ROLLBACK;

START TRANSACTION;

INSERT INTO Analyst (FirstName, LastName, Email)
VALUES ('Test', 'Analyst', 'testanalyst@example.com');

SELECT * FROM Analyst
WHERE AnalystID = LAST_INSERT_ID();

ROLLBACK;

START TRANSACTION;

INSERT INTO LogSource
(ClientID, SourceName, SourceType)
VALUES (1, 'Test Firewall', 'Firewall');

SELECT * FROM LogSource
WHERE SourceID = LAST_INSERT_ID();

ROLLBACK;

START TRANSACTION;

INSERT INTO CorrelationRule
(RuleName, PatternDescription, WindowSeconds)
VALUES ('Test Rule', 'Testing default value', 60);

SELECT * FROM CorrelationRule
WHERE RuleID = LAST_INSERT_ID();

ROLLBACK;

START TRANSACTION;

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, AssignedAnalystID)
VALUES (1, 1, 'High', NOW(6), 1);

SELECT * FROM Incident
WHERE IncidentID = LAST_INSERT_ID();

ROLLBACK;

START TRANSACTION;

INSERT INTO SecurityEvent
(SourceID, EventType, Severity, RawMessage, OccurredAt)
SELECT SourceID, 'LoginFailed', 'High',
       'Valid event test', NOW(6)
FROM LogSource
ORDER BY SourceID
LIMIT 1;

SELECT * FROM SecurityEvent
WHERE EventID = LAST_INSERT_ID();

ROLLBACK;

SELECT
    TABLE_NAME AS ChildTable,
    COLUMN_NAME AS ForeignKey,
    REFERENCED_TABLE_NAME AS ParentTable,
    REFERENCED_COLUMN_NAME AS ParentColumn
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;

SHOW INDEX FROM SecurityEvent;

USE CyberSentinelDB;

SELECT 'Client' AS TableName, COUNT(*) AS TotalRecords
FROM Client
UNION ALL
SELECT 'Analyst', COUNT(*) FROM Analyst
UNION ALL
SELECT 'CorrelationRule', COUNT(*) FROM CorrelationRule
UNION ALL
SELECT 'LogSource', COUNT(*) FROM LogSource
UNION ALL
SELECT 'SecurityEvent', COUNT(*) FROM SecurityEvent
UNION ALL
SELECT 'Incident', COUNT(*) FROM Incident;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT
    @@SQL_SAFE_UPDATES AS SafeUpdateMode,
    @@FOREIGN_KEY_CHECKS AS ForeignKeyChecks;
    
SET SQL_SAFE_UPDATES = 1;
SET FOREIGN_KEY_CHECKS = 1;
