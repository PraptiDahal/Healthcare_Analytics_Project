# Healthcare Analytics SQL Portfolio

## Overview
This repository contains SQL analyses of synthetic healthcare claims 
and provider data, simulating real-world revenue cycle and provider 
performance analytics work.

## Business Context
Healthcare organizations lose millions annually to claim denials, 
underpayments, and revenue leakage. This project uses SQL to identify 
denial patterns, quantify financial impact, and surface actionable 
insights for revenue cycle teams.

## Dataset
- **providers** table: 15 providers across 5 specialties in 4 states
- **claims** table: 20 claims with diagnosis codes (ICD-10), 
  procedure codes (CPT), payment amounts, and denial reasons
- Tool: PostgreSQL 18 via pgAdmin

## Analyses Included

| Query | Business Question | Key Insight |
|-------|------------------|-------------|
| 1 | Provider directory | 15 providers across TX, CA, NY, FL |
| 2 | High denial rate providers | 5 providers exceed 10% threshold |
| 3 | Provider cost ranking | Oncology leads at $905 avg payment |
| 4 | Denial reason impact | Prior auth failures = $24,200 lost |
| 5 | Geographic cost variation | CA consistently higher than TX |
| 6 | Denied claims detail | Dr. Jones: $25,500 revenue leakage |
| 7 | Specialty financial summary | Primary Care: 26,800 total claims |
| 8 | Provider denial dashboard | Dr. Jones: 100% denial rate flagged |

## Key Findings
- **Orthopedics** has the highest average denial rate at 22% — 
  driven by prior authorization failures on elective procedures
- **Prior auth not obtained** is the costliest denial reason 
  at $24,200 — a preventable workflow problem
- **Oncology** generates the highest revenue per claim at $905 
  despite lower denial rates — insurers rarely deny cancer treatment
- **Primary Care** handles the highest claims volume at 26,800 
  but lowest average payment at $89 per claim

## Skills Demonstrated
- PostgreSQL queries with JOINs, GROUP BY, aggregate functions
- CASE WHEN statements for conditional aggregation
- HAVING clauses for post-aggregation filtering
- Revenue cycle KPI analysis
- Healthcare claims data interpretation
- Business narrative from analytical findings

## Author
**Prapti Dahal**  
MS Business Analytics  
Aspiring Healthcare Data Analyst  
[LinkedIn](https://www.linkedin.com/in/prapti-dahal/)
