# Retail Sales Forecasting Using TimesFM 3.0 & Google BigQuery

## Project Overview

This project explores AI-powered retail sales forecasting using **Google BigQuery and Google's TimesFM 3.0**, a pretrained time-series foundation model.

The objective is to analyze historical retail sales data, engineer daily store-level features, and generate future sales forecasts using BigQuery's built-in `AI.FORECAST` function.

The project demonstrates how foundation models can be integrated into cloud-based analytics workflows to support data-driven retail planning and decision-making.

## Tech Stack

- **Cloud Platform:** Google Cloud Platform (GCP)
- **Data Warehouse:** Google BigQuery
- **Query Language:** SQL
- **Forecasting Model:** Google TimesFM 3.0
- **Forecasting Function:** BigQuery `AI.FORECAST`
- **Evaluation Metric:** Mean Absolute Percentage Error (MAPE)

## Dataset

The project uses a retail dataset stored in Google BigQuery.

- **GCP Project:** `manvitha-project-512713`
- **Dataset:** `Kaggle_data`
- **Source Table:** `retail_dataset`
- **Feature View:** `daily_store_features`

The data is transformed into a daily store-level structure to support time-series forecasting.

## Project Workflow

### 1. Data Preparation
- Loaded retail sales data into Google BigQuery.
- Explored and prepared historical retail records using SQL.
- Transformed the data into a daily store-level structure.

### 2. Feature Engineering
- Created a daily store-level feature view.
- Prepared historical time-series data for forecasting.
- Organized relevant features and covariates for model input.

### 3. Time-Series Forecasting Using TimesFM 3.0
- Integrated Google's TimesFM 3.0 through BigQuery's `AI.FORECAST` function.
- Generated forecasts for a 30-day prediction horizon.
- Configured a 95% confidence level for forecast intervals.

### 4. Model Evaluation
- Evaluated forecasting performance using Mean Absolute Percentage Error (MAPE).
- Obtained an approximately **19.87% MAPE** in the initial evaluation.

## Key Results

| Parameter | Result |
|---|---|
| Forecasting Model | TimesFM 3.0 |
| Forecast Horizon | 30 Days |
| Confidence Level | 95% |
| Evaluation Metric | MAPE |
| Initial MAPE | ~19.87% |

## Key Learnings

- Working with cloud-based data warehouses using Google BigQuery.
- Writing SQL queries for data preparation and feature engineering.
- Applying pretrained time-series foundation models.
- Generating multi-step forecasts using `AI.FORECAST`.
- Evaluating forecasting performance using MAPE.
- Integrating AI capabilities into cloud analytics workflows.

## Future Improvements

- Compare TimesFM forecasts with traditional statistical forecasting models.
- Explore additional covariates and feature engineering techniques.
- Improve forecasting accuracy through systematic evaluation.
- Develop an interactive dashboard for forecast visualization.
- Explore automated forecasting pipelines.

## Author

**Manvitha Chintha**

B.Tech – Information Technology  
National Institute of Technology, Srinagar

GitHub: [manvitha-chintha](https://github.com/manvitha-chintha)
