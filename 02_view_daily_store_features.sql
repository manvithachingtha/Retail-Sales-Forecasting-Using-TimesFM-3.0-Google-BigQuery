SELECT
  store_id,
  COUNT(*) AS number_of_days,
  MIN(sales_date) AS first_date,
  MAX(sales_date) AS last_date,
  DATE_DIFF(
    MAX(sales_date),
    MIN(sales_date),
    DAY
  ) + 1 AS expected_daily_rows
FROM
  `manvitha-project-512713.retail_dataset.daily_store_features`
GROUP BY store_id
ORDER BY store_id;