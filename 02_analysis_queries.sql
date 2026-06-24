-- 02_analysis_queries.sql
-- Core analysis queries behind the dashboard KPIs.

-- 1) Claim volume by month
SELECT
    FORMAT(claim_date, 'yyyy-MM') AS claim_month,   -- use TO_CHAR(claim_date,'YYYY-MM') in Postgres
    COUNT(*) AS claim_volume
FROM claims
GROUP BY FORMAT(claim_date, 'yyyy-MM')
ORDER BY claim_month;

-- 2) Overall denial rate
SELECT
    CAST(SUM(CASE WHEN claim_status = 'Denied' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) AS denial_rate
FROM claims;

-- 3) Denial rate by service type (find where denials concentrate)
SELECT
    service_type,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN claim_status = 'Denied' THEN 1 ELSE 0 END) AS denied_claims,
    CAST(SUM(CASE WHEN claim_status = 'Denied' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) AS denial_rate
FROM claims
GROUP BY service_type
ORDER BY denial_rate DESC;

-- 4) Top denial reasons
SELECT
    denial_reason,
    COUNT(*) AS occurrences
FROM claims
WHERE claim_status = 'Denied'
GROUP BY denial_reason
ORDER BY occurrences DESC;

-- 5) Average turnaround time (days_to_process) for resolved claims
SELECT
    AVG(CAST(days_to_process AS FLOAT)) AS avg_turnaround_days
FROM claims
WHERE claim_status IN ('Paid', 'Denied');

-- 6) Turnaround time by department (spot the slowest department)
SELECT
    department,
    AVG(CAST(days_to_process AS FLOAT)) AS avg_turnaround_days,
    COUNT(*) AS claim_count
FROM claims
WHERE claim_status IN ('Paid', 'Denied')
GROUP BY department
ORDER BY avg_turnaround_days DESC;

-- 7) Billed vs. paid amount (revenue leakage check)
SELECT
    SUM(billed_amount) AS total_billed,
    SUM(paid_amount) AS total_paid,
    SUM(billed_amount) - SUM(paid_amount) AS gap
FROM claims;
