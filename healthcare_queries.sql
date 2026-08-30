-- Example portfolio SQL
SELECT clinic,
       SUM(patient_intake) AS intake,
       SUM(conversions) AS conversions,
       ROUND(100.0 * SUM(conversions) / NULLIF(SUM(appointments),0), 2) AS conversion_rate
FROM healthcare_operations
GROUP BY clinic
ORDER BY conversion_rate DESC;

WITH monthly AS (
  SELECT month,
         SUM(patient_intake) intake,
         SUM(conversions) conversions
  FROM healthcare_operations
  GROUP BY month
)
SELECT month, intake, conversions,
       ROUND(100.0 * conversions / NULLIF(intake,0), 2) AS intake_to_conversion_rate
FROM monthly
ORDER BY month;
