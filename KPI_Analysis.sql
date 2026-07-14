-- ============================================================
-- Objective   : Calculate business KPIs for dashboard reporting.
-- ============================================================

USE customer_retention_db;

-- ============================================================
-- 1. Total Customers
-- ============================================================

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

-- ============================================================
-- 2. Churned Customers
-- ============================================================

SELECT COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes';

-- ============================================================
-- 3. Retained Customers
-- ============================================================

SELECT COUNT(*) AS Retained_Customers
FROM customer_churn
WHERE Churn='No';

-- ============================================================
-- 4. Overall Churn Rate
-- ============================================================

SELECT
ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
*100.0/
COUNT(*),
2
) AS Churn_Rate
FROM customer_churn;

-- ============================================================
-- 5. Total Revenue
-- ============================================================

SELECT
ROUND(SUM(TotalCharges),2) AS Total_Revenue
FROM customer_churn;

-- ============================================================
-- 6. Average Monthly Charges
-- ============================================================

SELECT
ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM customer_churn;

-- ============================================================
-- 7. Average Total Charges
-- ============================================================

SELECT
ROUND(AVG(TotalCharges),2) AS Avg_Total_Charges
FROM customer_churn;

-- ============================================================
-- 8. Average Customer Tenure
-- ============================================================

SELECT
ROUND(AVG(Tenure),2) AS Avg_Tenure
FROM customer_churn;

-- ============================================================
-- 9. Maximum Monthly Charges
-- ============================================================

SELECT
MAX(MonthlyCharges) AS Maximum_Monthly_Charge
FROM customer_churn;

-- ============================================================
-- 10. Minimum Monthly Charges
-- ============================================================

SELECT
MIN(MonthlyCharges) AS Minimum_Monthly_Charge
FROM customer_churn;

-- ============================================================
-- 11. Highest Revenue Customer
-- ============================================================

SELECT
CustomerID,
TotalCharges
FROM customer_churn
ORDER BY TotalCharges DESC
LIMIT 10;

-- ============================================================
-- 12. Customer Lifetime Value Ranking
-- ============================================================

SELECT
CustomerID,
Tenure,
MonthlyCharges,
TotalCharges
FROM customer_churn
ORDER BY TotalCharges DESC
LIMIT 20;

-- ============================================================
-- END OF KPI ANALYSIS
-- ============================================================