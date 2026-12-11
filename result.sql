
SELECT
  COUNT(*) AS total_predictions,
  COUNT(DISTINCT store_id) AS total_stores,
  ROUND(AVG(absolute_error), 2) AS mae,
  ROUND(AVG(absolute_percentage_error), 2) AS mape_percent
FROM
  `manvitha-project-512713.retail_dataset.timesfm_no_covariates_results`;
  SELECT
  COUNT(*) AS matching_predictions
FROM
  `manvitha-project-512713.retail_dataset.timesfm_no_covariates_results` a
JOIN
  `manvitha-project-512713.retail_dataset.timesfm_backtest_results` b
USING (store_id, sales_date)
WHERE
  a.predicted_revenue != b.predicted_revenue;

WITH model_a AS (
  SELECT
    AVG(absolute_error) AS mae,
    AVG(absolute_percentage_error) AS mape
  FROM
    `manvitha-project-512713.retail_dataset.timesfm_no_covariates_results`
),

model_b AS (
  SELECT
    AVG(absolute_error) AS mae,
    AVG(absolute_percentage_error) AS mape
  FROM
    `manvitha-project-512713.retail_dataset.timesfm_backtest_results`
)

SELECT
  ROUND(model_a.mae, 6) AS model_a_mae,
  ROUND(model_b.mae, 6) AS model_b_mae,

  ROUND(model_a.mape, 6) AS model_a_mape,
  ROUND(model_b.mape, 6) AS model_b_mape,

  ROUND(model_b.mae - model_a.mae, 6) AS mae_difference,

  ROUND(model_b.mape - model_a.mape, 6) AS mape_difference

FROM model_a
CROSS JOIN model_b;
