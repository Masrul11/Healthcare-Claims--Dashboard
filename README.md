# Healthcare Claims Analysis Dashboard

A portfolio project demonstrating SQL analysis and BI dashboarding on healthcare claims data, built to mirror real Business Analyst work: defining the business question, cleaning and modeling the data, writing the analysis queries, and presenting findings in a way non-technical stakeholders can act on.

> **Note on data:** This project uses a synthetic (randomly generated) claims dataset, not real patient or provider data. It's structured the way a real healthcare claims dataset would be, so the queries and dashboard generalize directly to real data.

## Business problem

A healthcare organization wants to understand where claims are getting denied and why, and how long claims take to resolve, so billing and operations teams can prioritize fixes.

Three questions drive the analysis:
1. What's our overall claim denial rate, and which service types are driving it?
2. What are claims actually getting denied for?
3. How long does claim resolution take, and does it vary by department?

## Approach

1. **Generated a synthetic claims dataset** (`scripts/generate_data.py`) — 2,500 claims across 8 service types and 5 departments, with realistic status distribution (paid/denied/pending) and turnaround times.
2. **Modeled the data in SQL** (`sql/01_schema.sql`) — a single claims table with the fields needed to answer the business questions.
3. **Wrote the analysis queries** (`sql/02_analysis_queries.sql`) — claim volume by month, denial rate overall and by service type, top denial reasons, turnaround time by department, and a billed-vs-paid revenue gap check.
4. **Built a dashboard** (`dashboard/dashboard.html`) summarizing the KPIs visually. This is a lightweight HTML/Chart.js version that runs in any browser with no setup — see below for the Power BI version.

## Key findings

- **Overall denial rate: 12.9%** (323 of 2,500 claims).
- **Durable Medical Equipment and Physical Therapy claims deny most often** (16.3% and 15.4%), versus Emergency Visits, which deny least (10.0%) — worth investigating whether DME/PT claims need stricter pre-submission checks.
- **"Service not covered" and "Missing prior authorization" account for over a third of all denials combined** — both are preventable at the front end with an eligibility/authorization check before a claim is submitted.
- **Average turnaround time is 18.1 days**, fairly consistent across departments (17.4–18.8 days) — no single department is a major outlier, which suggests the delay is process-wide rather than team-specific.
- **$1.62M of $4.03M billed (40%) was not collected** — partly explained by the standard payer discount on paid claims, but the denial rate compounds that gap.

## How to view it

**Quick view (no install):** open `dashboard/dashboard.html` in any browser.

**Run the SQL yourself:** load `data/synthetic_claims.csv` into SQL Server, Postgres, or SQLite using `sql/01_schema.sql`, then run the queries in `sql/02_analysis_queries.sql`.

**Build it in Power BI:**
1. Open Power BI Desktop → Get Data → Text/CSV → select `data/synthetic_claims.csv`.
2. Create these measures (Modeling → New Measure):
   - `Denial Rate = DIVIDE(CALCULATE(COUNTROWS(claims), claims[claim_status]="Denied"), COUNTROWS(claims))`
   - `Avg Turnaround = AVERAGE(claims[days_to_process])`
   - `Total Billed = SUM(claims[billed_amount])`
   - `Total Paid = SUM(claims[paid_amount])`
3. Build a card visual for each measure, a line chart of claim volume by month, a bar chart of denial rate by service type, and a table of denial reasons. Use the same layout as `dashboard/dashboard.html` as a reference.

## Project structure

```
healthcare-claims-dashboard/
├── README.md
├── data/
│   └── synthetic_claims.csv
├── scripts/
│   └── generate_data.py
├── sql/
│   ├── 01_schema.sql
│   └── 02_analysis_queries.sql
└── dashboard/
    └── dashboard.html
```

## Tools used

SQL · Python (data generation) · Power BI · Chart.js (HTML dashboard preview)
