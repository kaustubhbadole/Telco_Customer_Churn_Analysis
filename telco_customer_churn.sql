USE telco_customer_db;
SELECT * FROM Telco_Customer_Churn; 
------------------------------------------
-- Creating the view to handle data types and null values
CREATE VIEW View_Telco_Churn_Cleaned AS
SELECT 
    customerID,
    gender,
    -- Requirement: Customer Profiling (Converting 0/1 to Text)
    CASE WHEN SeniorCitizen = 1 THEN 'Yes' ELSE 'No' END AS Senior_Citizen,
    Partner,
    Dependents,
    CAST(tenure AS INT) AS tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    CAST(MonthlyCharges AS DECIMAL(10,2)) AS Monthly_Charges,
    -- Requirement: Data Integrity (Handling Nulls in TotalCharges)
    CAST(NULLIF(TotalCharges, ' ') AS DECIMAL(10,2)) AS Total_Charges,
    Churn
FROM Telco_Customer_Churn;
-------------------------------------------------------------------------
SELECT * FROM View_Telco_Churn_Cleaned;

-------------------------------------------------------------------------
--KPI's
--1. Executive Summary (Total Base & Churn Rate)
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100, 2) AS Churn_Rate_Percent
FROM View_Telco_Churn_Cleaned;

--2. Financial Impact (Revenue Lost)
SELECT 
    SUM(Total_Charges) AS Total_Potential_Revenue,
    SUM(CASE WHEN Churn = 'Yes' THEN Total_Charges ELSE 0 END) AS Revenue_Lost,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN Total_Charges ELSE 0 END) / SUM(Total_Charges) * 100, 2) AS Revenue_Loss_Percent
FROM View_Telco_Churn_Cleaned;

--3. Churn by Contract Type (Strategic Insight)
SELECT 
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churn_Count,
    ROUND(CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100, 2) AS Churn_Rate
FROM View_Telco_Churn_Cleaned
GROUP BY Contract
ORDER BY Churn_Rate DESC;

--4. Churn by Internet Service (Product Insight)
SELECT 
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100, 2) AS Churn_Rate
FROM View_Telco_Churn_Cleaned
GROUP BY InternetService
ORDER BY Churn_Rate DESC;
-------------------------------------------------------------------------------

--1. Identifying "Red Flag" Services
--which specific technical service has the highest failure rate (Churn).
-- Which service leads to the most churn?
SELECT 
    'OnlineSecurity' AS Service, OnlineSecurity AS Status, COUNT(*) AS Total, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churn_Count
FROM View_Telco_Churn_Cleaned GROUP BY OnlineSecurity
UNION
SELECT 'TechSupport', TechSupport, COUNT(*), SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
FROM View_Telco_Churn_Cleaned GROUP BY TechSupport
UNION
SELECT 'DeviceProtection', DeviceProtection, COUNT(*), SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
FROM View_Telco_Churn_Cleaned GROUP BY DeviceProtection;

--2. Churn by Billing & Demographics (The "Senior Citizen" Factor)
--Is it the price or the age group? This query profiles the average bill for churners vs. non-churners.

SELECT 
    Senior_Citizen, 
    Churn, 
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Monthly_Charges), 2) AS Avg_Monthly_Bill
FROM View_Telco_Churn_Cleaned
GROUP BY Senior_Citizen, Churn
ORDER BY Senior_Citizen, Churn;

--3. Tenure Distribution (Pre-Grouping for Power BI)
--how many customers fall into the "Danger Zone" (the first 6 months).

SELECT 
    CASE 
        WHEN tenure <= 6 THEN '0-6 Months'
        WHEN tenure <= 12 THEN '6-12 Months'
        WHEN tenure <= 24 THEN '1-2 Years'
        ELSE 'Over 2 Years'
    END AS Tenure_Range,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churn_Count
FROM View_Telco_Churn_Cleaned
GROUP BY 
    CASE 
        WHEN tenure <= 6 THEN '0-6 Months'
        WHEN tenure <= 12 THEN '6-12 Months'
        WHEN tenure <= 24 THEN '1-2 Years'
        ELSE 'Over 2 Years'
    END
ORDER BY Churn_Count DESC;
