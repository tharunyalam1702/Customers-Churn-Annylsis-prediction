-- ============================================================
-- Objective   : Explore customer behavior and identify
--               churn patterns using SQL.
-- ============================================================

USE customer_retention_db;

-- ============================================================
-- 1. Total Number of Customers
-- ============================================================

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

-- ============================================================
-- 2. Churn Distribution
-- ============================================================

SELECT
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Churn;

-- ============================================================
-- 3. Overall Churn Rate
-- ============================================================

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn;

-- ============================================================
-- 4. Customer Distribution by Gender
-- ============================================================

SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Gender;

-- ============================================================
-- 5. Churn by Gender
-- ============================================================

SELECT
    Gender,
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Gender, Churn
ORDER BY Gender;

-- ============================================================
-- 6. Customer Distribution by Senior Citizen
-- ============================================================

SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY SeniorCitizen;

-- ============================================================
-- 7. Churn by Senior Citizen
-- ============================================================

SELECT
    SeniorCitizen,
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen;

-- ============================================================
-- 8. Customer Distribution by Partner Status
-- ============================================================

SELECT
    Partner,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Partner;

-- ============================================================
-- 9. Customer Distribution by Dependents
-- ============================================================

SELECT
    Dependents,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Dependents;

-- ============================================================
-- 10. Customer Distribution by Contract Type
-- ============================================================

SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Contract;

-- ============================================================
-- 11. Churn by Contract Type
-- ============================================================

SELECT
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Contract, Churn
ORDER BY Contract;

-- ============================================================
-- 12. Customer Distribution by Internet Service
-- ============================================================

SELECT
    InternetService,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY InternetService;

-- ============================================================
-- 13. Churn by Internet Service
-- ============================================================

SELECT
    InternetService,
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY InternetService, Churn
ORDER BY InternetService;

-- ============================================================
-- 14. Payment Method Distribution
-- ============================================================

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY PaymentMethod;

-- ============================================================
-- 15. Churn by Payment Method
-- ============================================================

SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod;

-- ============================================================
-- 16. Average Monthly Charges
-- ============================================================

SELECT
    ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM customer_churn;

-- ============================================================
-- 17. Average Total Charges
-- ============================================================

SELECT
    ROUND(AVG(TotalCharges),2) AS Avg_Total_Charges
FROM customer_churn;

-- ============================================================
-- 18. Average Customer Tenure
-- ============================================================

SELECT
    ROUND(AVG(Tenure),2) AS Avg_Tenure
FROM customer_churn;

-- ============================================================
-- END OF EXPLORATORY DATA ANALYSIS
-- ============================================================