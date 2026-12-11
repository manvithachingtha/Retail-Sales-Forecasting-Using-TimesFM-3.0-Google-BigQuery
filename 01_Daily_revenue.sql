
SELECT table_name
FROM `manvitha-project-512713.retail_dataset.INFORMATION_SCHEMA.TABLES`
WHERE table_type = 'BASE TABLE';

CREATE OR REPLACE TABLE
  `manvitha-project-512713.retail_dataset.daily_store_features`
AS

SELECT
  `Date` AS sales_date,
  `Store ID` AS store_id,

  -- TARGET: daily net revenue
  CAST(
    SUM(
      `Units Sold` * `Price` *
      (1 - COALESCE(`Discount`, 0) / 100.0)
    ) AS FLOAT64
  ) AS target_revenue,

  -- PAST COVARIATE 1: bad-weather share
  CAST(
    AVG(
      IF(
        `Weather Condition` IN ('Rainy', 'Snowy'),
        1.0, 0.0
      )
    ) AS FLOAT64
  ) AS bad_weather_share,

  -- PAST COVARIATE 2: competitor pricing
  CAST(AVG(`Competitor Pricing`) AS FLOAT64)
    AS competitor_price,

  -- PAST COVARIATE 3: total inventory
  CAST(SUM(`Inventory Level`) AS FLOAT64)
    AS inventory_level,

  -- PAST COVARIATE 4: units ordered
  CAST(SUM(`Units Ordered`) AS FLOAT64)
    AS units_ordered,

  -- PAST COVARIATE 5: demand forecast
  CAST(SUM(`Demand Forecast`) AS FLOAT64)
    AS demand_forecast

FROM
  `manvitha-project-512713.retail_dataset.raw_retail_storinventory`

GROUP BY
  `Date`,
  `Store ID`;
