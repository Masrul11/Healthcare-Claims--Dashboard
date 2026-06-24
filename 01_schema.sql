-- 01_schema.sql
-- Creates the claims table. Works in SQL Server, PostgreSQL, or SQLite (minor type tweaks may be needed).

CREATE TABLE claims (
    claim_id          VARCHAR(20) PRIMARY KEY,
    patient_id        VARCHAR(20) NOT NULL,
    provider_id       VARCHAR(20) NOT NULL,
    department        VARCHAR(50),
    service_type      VARCHAR(50),
    claim_date        DATE,
    billed_amount     DECIMAL(10,2),
    paid_amount       DECIMAL(10,2),
    claim_status      VARCHAR(20),   -- Paid / Denied / Pending
    denial_reason     VARCHAR(100),
    days_to_process   INT NULL
);

-- Load data (SQL Server example - adjust path/method per your environment)
-- BULK INSERT claims FROM 'C:\path\to\synthetic_claims.csv'
-- WITH (FORMAT='CSV', FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='\n');

-- For Postgres:
-- \copy claims FROM 'synthetic_claims.csv' WITH (FORMAT csv, HEADER true);
