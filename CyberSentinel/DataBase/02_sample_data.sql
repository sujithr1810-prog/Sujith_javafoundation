USE CyberSentinelDB;

-- Insert 10 client companies

INSERT INTO Client (CompanyName)
VALUES
('Apex Technologies'),
('Nova Financial Services'),
('SecureNet Solutions'),
('CloudBridge Systems'),
('Quantum Industries'),
('Vertex Healthcare'),
('BlueShield Networks'),
('Prime Logistics'),
('Nexus Retail'),
('Titan Digital Services');

SELECT * FROM Client;

INSERT INTO Analyst (FirstName, LastName, Email)
VALUES
('Arun', 'Kumar', 'arun@example.com'),
('Priya', 'Sharma', 'priya@example.com'),
('Rahul', 'Verma', 'rahul@example.com'),
('Sneha', 'Reddy', 'sneha@example.com'),
('Vijay', 'Raj', 'vijay@example.com'),
('Divya', 'Menon', 'divya@example.com'),
('Karthik', 'Rajan', 'karthik@example.com'),
('Ananya', 'Singh', 'ananya@example.com'),
('Sanjay', 'Patel', 'sanjay@example.com'),
('Meera', 'Nair', 'meera@example.com');

SELECT * FROM Analyst;

INSERT INTO CorrelationRule
(RuleName, PatternDescription, WindowSeconds, Active)
VALUES
('Brute Force Detection',
 'Multiple failed login attempts within a time window', 60, TRUE),

('Malware Detection',
 'Malicious software detected on an endpoint', 30, TRUE),

('Port Scan Detection',
 'Multiple network port scanning events', 60, TRUE),

('Unauthorized Access',
 'Unauthorized access to a protected resource', 120, TRUE),

('Data Exfiltration',
 'Unusual outbound data transfer activity', 300, TRUE),

('DDoS Detection',
 'Abnormally high network traffic volume', 60, TRUE),

('Privilege Escalation',
 'Suspicious elevation of user privileges', 120, TRUE),

('Suspicious Login',
 'Login from an unusual location', 180, TRUE),

('Silent Source Detection',
 'No security events received from a source', 300, TRUE),

('Policy Violation',
 'Security policy violation detected', 60, FALSE);

SELECT * FROM CorrelationRule;

INSERT INTO LogSource
(ClientID, SourceName, SourceType, Status)
VALUES
(1, 'Apex-Firewall-01', 'Firewall', 'Active'),
(2, 'Nova-Server-01', 'Server', 'Active'),
(3, 'SecureNet-Endpoint-01', 'Endpoint', 'Active'),
(4, 'CloudBridge-Router-01', 'Router', 'Active'),
(5, 'Quantum-Firewall-01', 'Firewall', 'Active'),
(6, 'Vertex-Server-01', 'Server', 'Offline'),
(7, 'BlueShield-IDS-01', 'IDS', 'Active'),
(8, 'Prime-Endpoint-01', 'Endpoint', 'Suppressed'),
(9, 'Nexus-Router-01', 'Router', 'Active'),
(10, 'Titan-Firewall-01', 'Firewall', 'Active');

USE CyberSentinelDB;

SELECT * FROM Client;

SELECT * FROM Analyst;

SELECT * FROM CorrelationRule;

SELECT * FROM LogSource;

SELECT * FROM SecurityEvent;

SELECT * FROM Incident;

SELECT * FROM LogSource;

INSERT INTO SecurityEvent
(SourceID, EventType, Severity, RawMessage, OccurredAt)

WITH RECURSIVE EventNumbers AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM EventNumbers
    WHERE n < 200
)

SELECT
    MOD(n - 1, 10) + 1,

    CASE MOD(n, 10)
        WHEN 0 THEN 'LoginSuccess'
        WHEN 1 THEN 'LoginFailed'
        WHEN 2 THEN 'MalwareDetected'
        WHEN 3 THEN 'PortScan'
        WHEN 4 THEN 'UnauthorizedAccess'
        WHEN 5 THEN 'DataTransfer'
        WHEN 6 THEN 'TrafficAnomaly'
        WHEN 7 THEN 'PrivilegeEscalation'
        WHEN 8 THEN 'ConnectionBlocked'
        WHEN 9 THEN 'PolicyViolation'
    END,

    CASE MOD(n, 4)
        WHEN 0 THEN 'Low'
        WHEN 1 THEN 'Medium'
        WHEN 2 THEN 'High'
        WHEN 3 THEN 'Critical'
    END,

    CONCAT(
        'Simulated security event ',
        n,
        ' from log source ',
        MOD(n - 1, 10) + 1
    ),

    DATE_SUB(NOW(6), INTERVAL (200 - n) SECOND)

FROM EventNumbers;

INSERT INTO CorrelationRule
(RuleName, PatternDescription, WindowSeconds, Active)
VALUES
('Brute Force Detection', 'Multiple failed login attempts', 60, TRUE),
('Malware Detection', 'Malicious software detected', 30, TRUE),
('Port Scan Detection', 'Multiple network port scans', 60, TRUE),
('Unauthorized Access', 'Unauthorized resource access', 120, TRUE),
('Data Exfiltration', 'Unusual outbound data transfer', 300, TRUE),
('DDoS Detection', 'Abnormally high network traffic', 60, TRUE),
('Privilege Escalation', 'Suspicious privilege elevation', 120, TRUE),
('Suspicious Login', 'Login from unusual location', 180, TRUE),
('Silent Source Detection', 'No events received from source', 300, TRUE),
('Policy Violation', 'Security policy violation detected', 60, FALSE);

INSERT INTO Analyst (FirstName, LastName, Email)
VALUES
('Arun', 'Kumar', 'arun@example.com'),
('Priya', 'Sharma', 'priya@example.com'),
('Rahul', 'Verma', 'rahul@example.com'),
('Sneha', 'Reddy', 'sneha@example.com'),
('Vijay', 'Raj', 'vijay@example.com'),
('Divya', 'Menon', 'divya@example.com'),
('Karthik', 'Rajan', 'karthik@example.com'),
('Ananya', 'Singh', 'ananya@example.com'),
('Sanjay', 'Patel', 'sanjay@example.com'),
('Meera', 'Nair', 'meera@example.com');

INSERT INTO CorrelationRule
(RuleName, PatternDescription, WindowSeconds, Active)
VALUES
('Brute Force Detection', 'Multiple failed login attempts', 60, TRUE),
('Malware Detection', 'Malicious software detected', 30, TRUE),
('Port Scan Detection', 'Multiple network port scans', 60, TRUE),
('Unauthorized Access', 'Unauthorized resource access', 120, TRUE),
('Data Exfiltration', 'Unusual outbound data transfer', 300, TRUE),
('DDoS Detection', 'Abnormally high network traffic', 60, TRUE),
('Privilege Escalation', 'Suspicious privilege elevation', 120, TRUE),
('Suspicious Login', 'Login from unusual location', 180, TRUE),
('Silent Source Detection', 'No events received from source', 300, TRUE),
('Policy Violation', 'Security policy violation detected', 60, FALSE);


INSERT INTO LogSource
(ClientID, SourceName, SourceType, Status)
VALUES
(1, 'Apex-Firewall-01', 'Firewall', 'Active'),
(2, 'Nova-Server-01', 'Server', 'Active'),
(3, 'SecureNet-Endpoint-01', 'Endpoint', 'Active'),
(4, 'CloudBridge-Router-01', 'Router', 'Active'),
(5, 'Quantum-Firewall-01', 'Firewall', 'Active'),
(6, 'Vertex-Server-01', 'Server', 'Offline'),
(7, 'BlueShield-IDS-01', 'IDS', 'Active'),
(8, 'Prime-Endpoint-01', 'Endpoint', 'Suppressed'),
(9, 'Nexus-Router-01', 'Router', 'Active'),
(10, 'Titan-Firewall-01', 'Firewall', 'Active');

INSERT INTO SecurityEvent
(SourceID, EventType, Severity, RawMessage, OccurredAt)

WITH RECURSIVE EventNumbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM EventNumbers
    WHERE n < 20
)

SELECT
    ls.SourceID,

    CASE MOD(n + ls.SourceID, 10)
        WHEN 0 THEN 'LoginSuccess'
        WHEN 1 THEN 'LoginFailed'
        WHEN 2 THEN 'MalwareDetected'
        WHEN 3 THEN 'PortScan'
        WHEN 4 THEN 'UnauthorizedAccess'
        WHEN 5 THEN 'DataTransfer'
        WHEN 6 THEN 'TrafficAnomaly'
        WHEN 7 THEN 'PrivilegeEscalation'
        WHEN 8 THEN 'ConnectionBlocked'
        WHEN 9 THEN 'PolicyViolation'
    END,

    CASE MOD(n, 4)
        WHEN 0 THEN 'Low'
        WHEN 1 THEN 'Medium'
        WHEN 2 THEN 'High'
        WHEN 3 THEN 'Critical'
    END,

    CONCAT('Security event ', n,
           ' from ', ls.SourceName),

    DATE_SUB(NOW(6), INTERVAL n MINUTE)

FROM LogSource ls
CROSS JOIN EventNumbers;

SELECT COUNT(*) AS TotalEvents


FROM SecurityEvent;

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, Status, AssignedAnalystID)
VALUES
(1, 1, 'High', NOW(6), 'Open', 1),
(2, 2, 'Critical', NOW(6), 'Open', 2),
(3, 3, 'Medium', NOW(6), 'Closed', 3),
(4, 4, 'High', NOW(6), 'Open', 4),
(5, 5, 'Critical', NOW(6), 'Open', 5),
(6, 9, 'Low', NOW(6), 'Open', 6),
(7, 6, 'High', NOW(6), 'Closed', 7),
(8, 7, 'Critical', NOW(6), 'Closed', 8),
(9, 8, 'Medium', NOW(6), 'Open', 9),
(10, 1, 'High', NOW(6), 'Open', 10);

SELECT * FROM Incident;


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

SELECT RuleName, COUNT(*) AS Total
FROM CorrelationRule
GROUP BY RuleName
HAVING COUNT(*) > 1;

SELECT RuleID, RuleName, WindowSeconds, Active
FROM CorrelationRule
ORDER BY RuleID;

SELECT DISTINCT r1.*
FROM CorrelationRule r1
JOIN CorrelationRule r2
    ON r1.RuleName = r2.RuleName
    AND r1.RuleID > r2.RuleID
LEFT JOIN Incident i
    ON r1.RuleID = i.RuleID
WHERE i.IncidentID IS NULL;

SET SQL_SAFE_UPDATES = 0;

ROLLBACK;

START TRANSACTION;

DELETE r1
FROM CorrelationRule r1
JOIN CorrelationRule r2
    ON r1.RuleName = r2.RuleName
    AND r1.RuleID > r2.RuleID
LEFT JOIN Incident i
    ON r1.RuleID = i.RuleID
WHERE i.IncidentID IS NULL;

SELECT COUNT(*) AS TotalRules
FROM CorrelationRule;

SELECT RuleName, COUNT(*) AS Total
FROM CorrelationRule
GROUP BY RuleName
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS TotalIncidents
FROM Incident;

COMMIT;

SET SQL_SAFE_UPDATES = 1;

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
