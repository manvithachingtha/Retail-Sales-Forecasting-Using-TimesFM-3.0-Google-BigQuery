
-- ============================================================
-- TIMESFM 3.0 BACKTEST: 30 DAYS
-- Compare predicted revenue with actual revenue
-- Uses five historical covariates
-- ============================================================

CREATE OR REPLACE TABLE
  `manvitha-project-512713.retail_dataset.timesfm_backtest_results`
AS

WITH training_data AS (
  SELECT
    sales_date,
    store_id,
    target_revenue,
    bad_weather_share,
    competitor_price,
    inventory_level,
    units_ordered,
    demand_forecast
  FROM
    `manvitha-project-512713.retail_dataset.daily_store_features`
  WHERE sales_date <= DATE '2023-12-02'
),

predictions AS (
  SELECT
    store_id,
    DATE(sales_date) AS sales_date,
    target_revenue.value AS predicted_revenue
  FROM AI.FORECAST(
    TABLE training_data,
    MODEL => 'TimesFM 3.0',
    TARGET_COLS => ['target_revenue'],
    PAST_COVARIATE_COLS => [
      'bad_weather_share',
      'competitor_price',
      'inventory_level',
      'units_ordered',
      'demand_forecast'
    ],
    TIMESTAMP_COL => 'sales_date',
    ID_COLS => ['store_id'],
    HORIZON => 30
  )
),

actuals AS (
  SELECT
    sales_date,
    store_id,
    target_revenue AS actual_revenue
  FROM
    `manvitha-project-512713.retail_dataset.daily_store_features`
  WHERE sales_date BETWEEN DATE '2023-12-03'
                       AND DATE '2024-01-01'
)

SELECT
  p.store_id,
  p.sales_date,
  a.actual_revenue,
  p.predicted_revenue,

  ROUND(
    ABS(a.actual_revenue - p.predicted_revenue), 2
  ) AS absolute_error,

  ROUND(
    SAFE_DIVIDE(
      ABS(a.actual_revenue - p.predicted_revenue),
      NULLIF(ABS(a.actual_revenue), 0)
    ) * 100, 2
  ) AS absolute_percentage_error

FROM predictions p
JOIN actuals a
  ON p.store_id = a.store_id
 AND p.sales_date = a.sales_date;
