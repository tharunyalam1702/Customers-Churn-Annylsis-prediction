-- ============================================================
-- Objective   : Identify key business factors influencing
--               customer churn .
-- ============================================================

USE customer_retention_db;

-- ============================================================
-- 1. Which Contract Type Has the Highest Churn?
-- ============================================================

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Contract
ORDER BY Churn_Rate DESC;

-- ============================================================
-- 2. Which Internet Service Has the Highest Churn?
-- ============================================================

SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY InternetService
ORDER BY Churn_Rate DESC;

-- ============================================================
-- 3. Which Payment Method Has the Highest Churn?
-- ============================================================

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- ============================================================
-- 4. Does Tech Support Reduce Churn?
-- ============================================================

SELECT
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY TechSupport
ORDER BY Churn_Rate DESC;

-- ============================================================
-- 5. Does Online Security Reduce Churn?
-- ============================================================

SELECT
    OnlineSecurity,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY OnlineSecurity
ORDER BY Churn_Rate DESC;

-- ============================================================
-- 6. Churn by Tenure Group
-- ============================================================

SELECT
CASE
WHEN Tenure <=12 THEN '0-12 Months'
WHEN Tenure <=24 THEN '13-24 Months'
WHEN Tenure <=48 THEN '25-48 Months'
ELSE '49+ Months'
END AS Tenure_Group,

COUNT(*) AS Total_Customers,

SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,

ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2
) AS Churn_Rate

FROM customer_churn

GROUP BY Tenure_Group

ORDER BY Churn_Rate DESC;

-- ============================================================
-- 7. Churn by Monthly Charge Category
-- ============================================================

SELECT

CASE

WHEN MonthlyCharges <35 THEN 'Low'

WHEN MonthlyCharges <70 THEN 'Medium'

ELSE 'High'

END AS Charge_Category,

COUNT(*) AS Customers,

SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,

ROUND(

SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),

2

) AS Churn_Rate

FROM customer_churn

GROUP BY Charge_Category

ORDER BY Churn_Rate DESC;

-- ============================================================
-- 8. Which Customer Segment Is Most at Risk?
-- ============================================================

SELECT

Contract,

InternetService,

TechSupport,

COUNT(*) AS Customers,

SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned

FROM customer_churn

WHERE Churn='Yes'

GROUP BY Contract,InternetService,TechSupport

ORDER BY Churned DESC;