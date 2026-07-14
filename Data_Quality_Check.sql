
USE customer_retention_db;

-- Check for missing values
SELECT *
FROM customer_churn
WHERE TotalCharges IS NULL
   OR TotalCharges = '';

-- Count missing values
SELECT COUNT(*) AS Missing_TotalCharges
FROM customer_churn
WHERE TotalCharges IS NULL
   OR TotalCharges = '';

-- Check duplicate Customer IDs
SELECT CustomerID,
       COUNT(*) AS Duplicate_Count
FROM customer_churn
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- Check unique churn values
SELECT DISTINCT Churn
FROM customer_churn;

-- Check contract types
SELECT DISTINCT Contract
FROM customer_churn;

-- Check internet service types
SELECT DISTINCT InternetService
FROM customer_churn;

-- Check payment methods
SELECT DISTINCT PaymentMethod
FROM customer_churn;