SELECT *
FROM
  `manvitha-project-512713.retail_dataset.timesfm_revenue_forecasts`
ORDER BY
  store_id, sales_date;
  SELECT
  sales_date,
  ROUND(SUM(forecast_revenue), 2) AS total_predicted_revenue
FROM
  `manvitha-project-512713.retail_dataset.timesfm_revenue_forecasts`
GROUP BY
  sales_date
ORDER BY
  sales_date;