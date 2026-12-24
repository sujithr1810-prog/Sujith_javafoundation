CREATE DATABASE IF NOT EXISTS CyberSentinelDB;

USE CyberSentinelDB;

SELECT DATABASE();

USE CyberSentinelDB;

-- =========================================
-- CyberSentinel - Sprint 1
-- Database Schema
-- =========================================


-- 1. Client Table

CREATE TABLE Client (
    ClientID INT AUTO_INCREMENT PRIMARY KEY,
    CompanyName VARCHAR(100)
);


-- 2. LogSource Table

CREATE TABLE LogSource (
    SourceID INT AUTO_INCREMENT PRIMARY KEY,
    ClientID INT,
    SourceName VARCHAR(100),
    SourceType VARCHAR(30),
    Status VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT fk_logsource_client
        FOREIGN KEY (ClientID)
        REFERENCES Client(ClientID)
);


-- 3. Analyst Table

CREATE TABLE Analyst (
    AnalystID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);


-- 4. SecurityEvent Table

CREATE TABLE SecurityEvent (
    EventID BIGINT AUTO_INCREMENT PRIMARY KEY,
    SourceID INT,
    EventType VARCHAR(50),
    Severity VARCHAR(20),
    RawMessage VARCHAR(500),
    OccurredAt DATETIME(6),

    CONSTRAINT fk_event_source
        FOREIGN KEY (SourceID)
        REFERENCES LogSource(SourceID),

    INDEX idx_source_occurred (SourceID, OccurredAt)
);


-- 5. CorrelationRule Table

CREATE TABLE CorrelationRule (
    RuleID INT AUTO_INCREMENT PRIMARY KEY,
    RuleName VARCHAR(100),
    PatternDescription VARCHAR(300),
    WindowSeconds INT,
    Active BOOLEAN DEFAULT TRUE
);


-- 6. Incident Table

CREATE TABLE Incident (
    IncidentID INT AUTO_INCREMENT PRIMARY KEY,
    ClientID INT,
    RuleID INT,
    Severity VARCHAR(20),
    RaisedAt DATETIME(6),
    Status VARCHAR(20) DEFAULT 'Open',
    AssignedAnalystID INT,

    CONSTRAINT fk_incident_client
        FOREIGN KEY (ClientID)
        REFERENCES Client(ClientID),

    CONSTRAINT fk_incident_rule
        FOREIGN KEY (RuleID)
        REFERENCES CorrelationRule(RuleID),

    CONSTRAINT fk_incident_analyst
        FOREIGN KEY (AssignedAnalystID)
        REFERENCES Analyst(AnalystID)
);

SHOW TABLES;

DESC Client;

DESC LogSource;

DESC Analyst;

DESC SecurityEvent;

DESC CorrelationRule;

DESC Incident;

SHOW INDEX FROM SecurityEvent;
