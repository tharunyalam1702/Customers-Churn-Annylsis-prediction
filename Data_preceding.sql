CREATE DATABASE customer_retention_db;
USE customer_retention_db;
SELECT *
FROM customer_churn
LIMIT 10;


SELECT COUNT(*) AS Total_Customers
FROM customer_churn;


DESCRIBE customer_churn; 


SELECT COUNT(*)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customer_churn';  


SELECT
    CustomerID,
    Gender,
    Tenure,
    Contract,
    MonthlyCharges,
    TotalCharges,
    Churn
FROM customer_churn
LIMIT 10;