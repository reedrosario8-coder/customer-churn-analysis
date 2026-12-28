-- Customer Churn Analysis | Google BigQuery
-- Replace this table path if your BigQuery table is located elsewhere.

-- 1. Overall churn
SELECT
  COUNT(*) AS TotalCustomers,
  COUNTIF(Churn = TRUE) AS ChurnedCustomers,
  ROUND(SAFE_DIVIDE(COUNTIF(Churn = TRUE), COUNT(*)) * 100, 2) AS ChurnRate
FROM `netflix-movies-504507.customer_churn.churn_data`;

-- 2. Churn by contract type
SELECT
  Contract,
  COUNT(*) AS TotalCustomers,
  COUNTIF(Churn = TRUE) AS ChurnedCustomers,
  ROUND(SAFE_DIVIDE(COUNTIF(Churn = TRUE), COUNT(*)) * 100, 2) AS ChurnRate
FROM `netflix-movies-504507.customer_churn.churn_data`
GROUP BY Contract
ORDER BY ChurnRate DESC;

-- 3. Churn by payment method
SELECT
  PaymentMethod,
  COUNT(*) AS TotalCustomers,
  COUNTIF(Churn = TRUE) AS ChurnedCustomers,
  ROUND(SAFE_DIVIDE(COUNTIF(Churn = TRUE), COUNT(*)) * 100, 2) AS ChurnRate
FROM `netflix-movies-504507.customer_churn.churn_data`
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

-- 4. Churn by tenure group
WITH TenureAnalysis AS (
  SELECT
    CASE
      WHEN Tenure <= 12 THEN 'New (0-12 months)'
      WHEN Tenure <= 24 THEN 'Relatively new (13-24 months)'
      WHEN Tenure <= 48 THEN 'Established (25-48 months)'
      ELSE 'Long-term (49-72 months)'
    END AS TenureGroup,
    Tenure,
    Churn
  FROM `netflix-movies-504507.customer_churn.churn_data`
)
SELECT
  TenureGroup,
  COUNT(*) AS TotalCustomers,
  COUNTIF(Churn = TRUE) AS ChurnedCustomers,
  ROUND(SAFE_DIVIDE(COUNTIF(Churn = TRUE), COUNT(*)) * 100, 2) AS ChurnRate
FROM TenureAnalysis
GROUP BY TenureGroup
ORDER BY MIN(Tenure);

-- 5. Churn by internet service
SELECT
  InternetService,
  COUNT(*) AS TotalCustomers,
  COUNTIF(Churn = TRUE) AS ChurnedCustomers,
  ROUND(SAFE_DIVIDE(COUNTIF(Churn = TRUE), COUNT(*)) * 100, 2) AS ChurnRate
FROM `netflix-movies-504507.customer_churn.churn_data`
GROUP BY InternetService
ORDER BY ChurnRate DESC;
