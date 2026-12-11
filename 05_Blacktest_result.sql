SELECT
  sales_date,
  store_id,
  actual_revenue,
  predicted_revenue
FROM
  `manvitha-project-512713.retail_dataset.timesfm_backtest_results`
ORDER BY sales_date, store_id;