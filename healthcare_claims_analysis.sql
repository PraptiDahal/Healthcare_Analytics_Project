-- ================================================
-- HEALTHCARE ANALYTICS SQL PORTFOLIO
-- Author: Prapti Dahal
-- Tool: PostgreSQL 18
-- Dataset: Synthetic Healthcare Claims & Provider Data
-- Description: SQL analysis of provider performance,
--              claim denials, and revenue cycle metrics
-- ================================================

-- ------------------------------------------------
-- QUERY 1: Provider Directory
-- Business Question: Which providers are in our 
--                    network and where are they?
-- Key Insight: 15 providers across 4 specialties
--              in TX, CA, NY, and FL
-- ------------------------------------------------

SELECT provider_name, specialty,state
FROM providers;

-- ------------------------------------------------
-- QUERY 2: High Denial Rate Providers
-- Business Question: Which providers exceed the 
--                    10% denial rate threshold?
-- Key Insight: 5 providers flagged - all in 
--              Orthopedics and Neurology
--              representing revenue leakage risk
-- ------------------------------------------------

SELECT provider_name, specialty, state, denial_rate
FROM providers 
WHERE denial_rate > 10.00
ORDER BY denial_rate DESC; 

-- ------------------------------------------------
-- QUERY 3: Provider Cost Ranking
-- Business Question: Which specialties generate 
--                    the highest average payments?
-- Key Insight: Oncology ($905) leads despite lower
--              denial rates - insurers rarely deny
--              cancer treatment vs elective surgery
-- ------------------------------------------------

SELECT provider_name, specialty, state, avg_payment
FROM providers 
ORDER BY avg_payment DESC;

-- ------------------------------------------------
-- QUERY 4: Denial Reason Financial Impact
-- Business Question: Which denial reasons are 
--                    costing the most revenue?
-- Key Insight: Prior auth not obtained = $24,200
--              lost - the most preventable denial
--              type requiring workflow intervention
-- ------------------------------------------------

SELECT denial_reason, COUNT(*) AS total_denials, SUM(billed_amount)AS total_amount_denied
FROM claims 
WHERE denied = 'true'
GROUP BY denial_reason;

-- ------------------------------------------------
-- QUERY 5: Geographic Cost Variation
-- Business Question: How do payments vary by 
--                    specialty AND state?
-- Key Insight: CA consistently shows higher costs
--              driven by cost of living and payer
--              contract negotiation dynamics
-- ------------------------------------------------


SELECT specialty, state, ROUND(AVG(avg_payment),2) as Average_Payment
FROM providers
GROUP BY specialty, state
ORDER BY average_payment DESC;

-- ------------------------------------------------
-- QUERY 6: Denied Claims Detail Report
-- Business Question: Which specific claims were 
--                    denied and why?
-- Key Insight: Dr. Jones has 3 denied claims 
--              totaling $25,500 - all Orthopedics
--              suggesting systematic auth failure
-- ------------------------------------------------

SELECT p.provider_name,p.specialty,c.diagnosis_code, c.billed_amount, c.denial_reason
FROM claims c
JOIN providers p 
ON c.provider_id = p.provider_id 
WHERE c.denied = 'true'
ORDER BY c.billed_amount DESC ;

-- ------------------------------------------------
-- QUERY 7: Specialty Financial Summary
-- Business Question: What is the financial profile
--                    of each specialty?
-- Key Insight: Primary Care handles highest volume
--              (26,800 claims) but Oncology 
--              generates highest revenue per claim
-- ------------------------------------------------

SELECT specialty,
 COUNT(*) AS provider_count,ROUND(AVG(avg_payment), 2) AS avg_payment_usd,
 SUM(total_claims) AS total_claims_volume
FROM providers
GROUP BY specialty
ORDER BY avg_payment_usd DESC;

-- ------------------------------------------------
-- QUERY 8: Provider Denial Rate Dashboard
-- Business Question: Which providers need urgent
--                    revenue cycle intervention?
-- Key Insight: Dr. Jones - 100% denial rate and
--              $25,500 in revenue leakage requires
--              immediate prior auth audit
-- ------------------------------------------------
SELECT 
    p.provider_name,
    p.specialty,
    COUNT(*) AS total_claims,
    COUNT(*) FILTER (WHERE c.denied = true) AS total_denials,
    ROUND(SUM(CASE WHEN c.denied = true THEN c.billed_amount ELSE 0 END), 2) AS total_amount_denied,
    ROUND(COUNT(*) FILTER (WHERE c.denied = true) * 100.0 / COUNT(*), 1) AS denial_rate_pct
FROM claims c
JOIN providers p ON c.provider_id = p.provider_id
GROUP BY p.provider_name, p.specialty
HAVING COUNT(*) FILTER (WHERE c.denied = true) > 0
ORDER BY total_amount_denied DESC;



