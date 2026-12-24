-- 01_cleaning_audit.sql
WITH non_test AS (
  SELECT * FROM raw_orders WHERE COALESCE(is_test, FALSE) = FALSE
),
dedup AS (
  SELECT *,
         ROW_NUMBER() OVER (
           PARTITION BY order_id
           ORDER BY CASE WHEN source_system = 'app' THEN 0 ELSE 1 END
         ) AS rn
  FROM non_test
)
SELECT
  order_id, customer_id, store_id, rider_id,
  CASE
    WHEN LOWER(TRIM(city)) IN ('bengaluru','bangalore','blr') THEN 'Bengaluru'
    WHEN LOWER(TRIM(city)) IN ('mumbai','bombay') THEN 'Mumbai'
    WHEN LOWER(TRIM(city)) IN ('gurugram','gurgaon') THEN 'Gurugram'
    WHEN LOWER(TRIM(city)) IN ('hyderabad','hyd') THEN 'Hyderabad'
    ELSE INITCAP(TRIM(city))
  END AS city_clean,
  CASE
    WHEN created_at LIKE '%Z' THEN (CAST(created_at AS TIMESTAMP) AT TIME ZONE 'UTC') AT TIME ZONE 'Asia/Kolkata'
    ELSE CAST(created_at AS TIMESTAMP)
  END AS ts_ist,
  status, gmv, discount, delivery_fee, promised_minutes, delivered_minutes
FROM dedup
WHERE rn = 1;
