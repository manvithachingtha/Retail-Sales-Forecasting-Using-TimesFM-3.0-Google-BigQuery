
SELECT
  store_id,
  COUNT(*) AS test_days,
  ROUND(AVG(absolute_percentage_error), 2)
    AS mape_percent,
  ROUND(AVG(absolute_error), 2)
    AS mean_absolute_error
FROM
  `manvitha-project-512713.retail_dataset.timesfm_no_covariates_results`
GROUP BY store_id
ORDER BY store_id;
