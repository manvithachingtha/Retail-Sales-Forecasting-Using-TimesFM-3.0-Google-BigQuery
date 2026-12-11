
SELECT
  store_id,
  COUNT(*) AS test_days,

  ROUND(AVG(absolute_percentage_error), 2)
    AS mape_percent,

  ROUND(AVG(absolute_error), 2)
    AS mean_absolute_error,

  ROUND(
    100 - AVG(absolute_percentage_error), 2
  ) AS approximate_accuracy_percent

FROM
  `manvitha-project-512713.retail_dataset.timesfm_backtest_results`

GROUP BY store_id
ORDER BY store_id;
