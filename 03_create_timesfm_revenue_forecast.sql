
CREATE OR REPLACE TABLE
  `manvitha-project-512713.retail_dataset.timesfm_revenue_forecasts`
AS

WITH forecast_output AS (
  SELECT
    store_id,
    sales_date,
    target_revenue.value AS forecast_revenue,
    target_revenue.prediction_interval_lower_bound AS lower_95,
    target_revenue.prediction_interval_upper_bound AS upper_95
  FROM AI.FORECAST(
    (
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
    ),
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
    HORIZON => 30,
    CONFIDENCE_LEVEL => 0.95
  )
),

last_date AS (
  SELECT MAX(sales_date) AS max_date
  FROM
    `manvitha-project-512713.retail_dataset.daily_store_features`
)

SELECT
  f.store_id,
  DATE(f.sales_date) AS sales_date,
  ROUND(f.forecast_revenue, 2) AS forecast_revenue,
  ROUND(f.lower_95, 2) AS lower_95,
  ROUND(f.upper_95, 2) AS upper_95
FROM forecast_output AS f
CROSS JOIN last_date AS d
WHERE DATE(f.sales_date) > d.max_date;



